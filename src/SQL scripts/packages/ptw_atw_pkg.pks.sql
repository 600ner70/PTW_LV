
  CREATE OR REPLACE EDITIONABLE PACKAGE "PTW_PRO"."PTW_ATW_PKG" AS
-- =====================================================================
-- Authority to Work (ATW)
--
-- Lifecycle
--   DRAFT ----(issue_atw)----> ISSUED --(check_in)--> ON_SITE
--   REQUESTED -(issue_atw)-/      ^                     |
--      (phase 2: contractor       |----(check_in)-------|  (same day only)
--       pre-fill)                 |                     v
--                                 +---------------- CHECKED_OUT
--   ISSUED / ON_SITE / CHECKED_OUT --(revoke_atw)--> REVOKED
--   ISSUED / ON_SITE / CHECKED_OUT --(expire_atws, next day)--> EXPIRED
--   DRAFT / REQUESTED --(cancel_atw or expire_atws)--> CANCELLED
--
-- All DML goes through this package. Pages never update PTW_LV_ATW
-- directly, so the rules live in one place.
--
-- Error codes: -20200 .. -20239
-- =====================================================================

    -- Site-local time zone. All ATW dates/times are stored as site-local
    -- DATEs (ADB SYSDATE is UTC by default - see feature spec, section 8).
    c_tz              CONSTANT VARCHAR2(40) := 'Europe/London';

    -- Role lists live in the body (is_issuer / can_verify / is_contractor):
    --   issue / revoke / act on behalf : ADMIN, AUTHORISER, ATW_ISSUER
    --   scan and verify                : the above + SECURITY
    -- APEX authorization schemes should call these functions rather than
    -- repeat the role lists.
    FUNCTION local_now   RETURN DATE;
    FUNCTION local_today RETURN DATE;

    FUNCTION is_issuer     (p_username IN VARCHAR2) RETURN VARCHAR2;  -- Y/N
    FUNCTION is_contractor (p_username IN VARCHAR2) RETURN VARCHAR2;  -- Y/N
    FUNCTION can_verify    (p_username IN VARCHAR2) RETURN VARCHAR2;  -- Y/N

    -- Status the pass should SHOW right now. Same as status, except a
    -- live ATW from a previous day reads EXPIRED even before the nightly
    -- automation has run.
    FUNCTION effective_status (
        p_status     IN ptw_pro.ptw_lv_atw.status%TYPE,
        p_valid_date IN ptw_pro.ptw_lv_atw.valid_date%TYPE
    ) RETURN VARCHAR2;

    ---------------------------------------------------------------------
    -- Issuer (BGIS staff) actions
    ---------------------------------------------------------------------
    -- Create (p_atw_id NULL) or update a DRAFT/REQUESTED ATW.
    PROCEDURE save_draft (
        p_atw_id            IN OUT ptw_pro.ptw_lv_atw.atw_id%TYPE,
        p_site_id           IN     ptw_pro.ptw_lv_atw.site_id%TYPE,
        p_holder_user_id    IN     ptw_pro.ptw_lv_atw.holder_user_id%TYPE,
        p_work_description  IN     ptw_pro.ptw_lv_atw.work_description%TYPE,
        p_rams_reference    IN     ptw_pro.ptw_lv_atw.rams_reference%TYPE,
        p_induction_ok      IN     ptw_pro.ptw_lv_atw.induction_ok%TYPE,
        p_ssow_ok           IN     ptw_pro.ptw_lv_atw.ssow_ok%TYPE,
        p_competence_ok     IN     ptw_pro.ptw_lv_atw.competence_ok%TYPE,
        p_equipment_ppe_ok  IN     ptw_pro.ptw_lv_atw.equipment_ppe_ok%TYPE,
        p_issuer_notes      IN     ptw_pro.ptw_lv_atw.issuer_notes%TYPE
    );

    -- Issue (sign off) a DRAFT or REQUESTED ATW for today.
    -- p_check_in_now = 'Y' also checks the holder in (issued at the gate).
    PROCEDURE issue_atw (
        p_atw_id          IN ptw_pro.ptw_lv_atw.atw_id%TYPE,
        p_issuer_sig_b64  IN CLOB,
        p_latitude        IN NUMBER   DEFAULT NULL,
        p_longitude       IN NUMBER   DEFAULT NULL,
        p_check_in_now    IN VARCHAR2 DEFAULT 'N'
    );

    PROCEDURE revoke_atw (
        p_atw_id  IN ptw_pro.ptw_lv_atw.atw_id%TYPE,
        p_reason  IN ptw_pro.ptw_lv_atw.revoke_reason%TYPE
    );

    PROCEDURE cancel_atw (
        p_atw_id  IN ptw_pro.ptw_lv_atw.atw_id%TYPE,
        p_reason  IN VARCHAR2 DEFAULT NULL
    );

    ---------------------------------------------------------------------
    -- Holder (contractor) or issuer-on-behalf actions
    ---------------------------------------------------------------------
    PROCEDURE check_in (
        p_atw_id     IN ptw_pro.ptw_lv_atw.atw_id%TYPE,
        p_latitude   IN NUMBER DEFAULT NULL,
        p_longitude  IN NUMBER DEFAULT NULL
    );

    PROCEDURE check_out (
        p_atw_id     IN ptw_pro.ptw_lv_atw.atw_id%TYPE,
        p_latitude   IN NUMBER DEFAULT NULL,
        p_longitude  IN NUMBER DEFAULT NULL
    );

    ---------------------------------------------------------------------
    -- Phase 2 (built now so the data model is ready): contractor
    -- pre-fills today's request; issuer then completes checks + issues.
    ---------------------------------------------------------------------
    PROCEDURE save_request (
        p_atw_id            IN OUT ptw_pro.ptw_lv_atw.atw_id%TYPE,
        p_site_id           IN     ptw_pro.ptw_lv_atw.site_id%TYPE,
        p_work_description  IN     ptw_pro.ptw_lv_atw.work_description%TYPE,
        p_rams_reference    IN     ptw_pro.ptw_lv_atw.rams_reference%TYPE
    );

    ---------------------------------------------------------------------
    -- Pass / verify
    ---------------------------------------------------------------------
    -- Today's ATW for a user (any status except CANCELLED/REVOKED), else NULL.
    FUNCTION get_today_atw_id (p_username IN VARCHAR2) RETURN NUMBER;

    -- Absolute URL encoded in the QR code. Works with the in-app scanner
    -- AND a phone's native camera (opens the verify page, login if needed).
    FUNCTION verify_url (p_token IN VARCHAR2) RETURN VARCHAR2;

    -- Wallet-style pass HTML for the pass page (dynamic content region).
    FUNCTION render_pass (p_atw_id IN ptw_pro.ptw_lv_atw.atw_id%TYPE) RETURN CLOB;

    -- Resolve a scanned token (or a full verify URL) to an atw_id and log
    -- the scan. Returns NULL if not found / other company (VPD).
    -- Raises if the caller is not allowed to verify.
    FUNCTION verify_scan (p_token_or_url IN VARCHAR2) RETURN NUMBER;

    ---------------------------------------------------------------------
    -- PTW integration  (agreed 17-OCT-2026)
    --
    -- The ATW never looks at permits. The PERMIT validates against ATWs
    -- when its people are entered (Page 2) and at acceptance (Page 5):
    --   * Person in Charge  = a contractor ON_SITE with an ATW at the
    --                         permit's site today
    --   * Company responsible = that person's employer (from the ATW)
    --   * Number of other persons <= other contractors from the same
    --                         employer ON_SITE at that site today
    --   * Skipped when the Person in Charge is BGIS staff (pic_is_bgis = 'Y')
    --
    -- c_ptw_enforce = 'N' switches all permit validation off (soft launch
    -- or emergency) without a page change.
    ---------------------------------------------------------------------
    c_ptw_enforce     CONSTANT VARCHAR2(1) := 'Y';

    -- Page-level check (Page 2 "Next Step", before anything is saved).
    -- Returns NULL if OK, otherwise the error text. Use as an APEX
    -- validation of type "Function Body (returning Error Text)".
    FUNCTION validate_permit_people (
        p_site_id             IN ptw_pro.ptw_lv_permits.site_id%TYPE,
        p_pic_is_bgis         IN VARCHAR2,
        p_atw_id              IN ptw_pro.ptw_lv_atw.atw_id%TYPE,
        p_supervising_company IN ptw_pro.ptw_lv_permits.supervising_company%TYPE,
        p_other_persons_count IN ptw_pro.ptw_lv_permits.other_persons_count%TYPE
    ) RETURN VARCHAR2;

    -- Same check against what is saved on the permit (Page 5 acceptance:
    -- the contractor may have checked out since Page 2 was filled in).
    FUNCTION permit_atw_problem (
        p_permit_id IN ptw_pro.ptw_lv_permits.permit_id%TYPE
    ) RETURN VARCHAR2;

    -- Raises -20230 with permit_atw_problem's text. For use inside PL/SQL
    -- (e.g. top of ptw_auth_workflow_pkg.submit_for_authorisation) so the
    -- rule holds even if a page validation is missed.
    PROCEDURE assert_permit_atw (
        p_permit_id IN ptw_pro.ptw_lv_permits.permit_id%TYPE
    );

    -- Page 2, after ptw_permit_save_pkg.save_permit_header (DRAFT only).
    -- Stores atw_id / pic_is_bgis and, for contractors, overwrites
    -- person_in_charge_name and supervising_company from the ATW so the
    -- permit always names exactly the person on the pass.
    PROCEDURE set_permit_pic (
        p_permit_id   IN ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_pic_is_bgis IN VARCHAR2,
        p_atw_id      IN ptw_pro.ptw_lv_atw.atw_id%TYPE
    );

    -- Comma list of live permits where this ATW's holder is Person in
    -- Charge. Display only (shown on the pass for whoever checks it).
    FUNCTION live_permit_numbers (
        p_atw_id IN ptw_pro.ptw_lv_atw.atw_id%TYPE
    ) RETURN VARCHAR2;

    ---------------------------------------------------------------------
    -- Automation (nightly, shortly after local midnight)
    ---------------------------------------------------------------------
    PROCEDURE expire_atws (p_expired OUT NUMBER, p_cancelled OUT NUMBER);

    ---------------------------------------------------------------------
    -- VPD: second policy on PTW_LV_ATW / PTW_LV_ATW_EVENTS (AND-ed with
    -- PTW_COMPANY_POLICY). A user whose ONLY role is CONTRACTOR sees only
    -- their own ATWs. Company-level VPD alone would let one contractor
    -- see every other contractor's passes, because contractors are
    -- users under the BGIS company.
    ---------------------------------------------------------------------
    FUNCTION holder_policy (
        p_schema IN VARCHAR2,
        p_object IN VARCHAR2
    ) RETURN VARCHAR2;

END ptw_atw_pkg;
/
