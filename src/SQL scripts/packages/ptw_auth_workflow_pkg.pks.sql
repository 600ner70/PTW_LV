
  CREATE OR REPLACE EDITIONABLE PACKAGE "PTW_PRO"."PTW_AUTH_WORKFLOW_PKG" AS

    c_awaiting_auth CONSTANT VARCHAR2(20) := 'AWAITING_AUTH';

    -- 'Y' if p_username may authorise/reject p_permit_id right now.
    FUNCTION can_authorise (
        p_permit_id IN ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_username  IN VARCHAR2
    ) RETURN VARCHAR2;

    -- 'Y' if p_username is an active AUTHORISER/ADMIN (any permit).
    FUNCTION is_authoriser (p_username IN VARCHAR2) RETURN VARCHAR2;

    PROCEDURE submit_for_authorisation (
        p_permit_id       IN ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_requested_auth  IN VARCHAR2,
        p_accept_name     IN ptw_pro.ptw_signatures.person_name%TYPE,
        p_accept_mobile   IN ptw_pro.ptw_signatures.mobile_no%TYPE,
        p_accept_company  IN ptw_pro.ptw_signatures.company_name%TYPE,
        p_accept_sig_b64  IN CLOB,
        p_latitude        IN NUMBER,
        p_longitude       IN NUMBER
    );

    PROCEDURE authorise (
        p_permit_id     IN ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_auth_sig_b64  IN CLOB,
        p_latitude      IN NUMBER,
        p_longitude     IN NUMBER
    );

    PROCEDURE reject (
        p_permit_id IN ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_reason    IN VARCHAR2
    );

END ptw_auth_workflow_pkg;
/
