
  CREATE OR REPLACE EDITIONABLE PACKAGE "PTW_PRO"."PTW_UI_PKG" AS

    -- Workflow step bar HTML.
    --   p_permit_id    - existing permit; if supplied, ptw_type and the
    --                    furthest-progress current_step are read from the DB
    --                    and take priority over p_ptw_type for type lookup.
    --   p_ptw_type     - fallback type for new/unsaved permits (no permit_id yet).
    --   p_current_step - the step the CALLING PAGE represents (e.g. Page 2
    --                    always passes 'SITE_WORK_DETAILS', Page 4 always
    --                    passes 'EQUIP_ISOLATION'). Drives which step is
    --                    shown active (blue). Every page should pass its
    --                    own P{n}_CURRENT_STEP item here — do not omit it.
    FUNCTION get_workflow_steps_html(
        p_permit_id    IN ptw_pro.ptw_lv_permits.permit_id%TYPE    DEFAULT NULL,
        p_ptw_type     IN ptw_pro.ptw_lv_permits.ptw_type%TYPE     DEFAULT NULL,
        p_current_step IN ptw_pro.ptw_lv_permits.current_step%TYPE DEFAULT NULL
    ) RETURN CLOB;

    -- Small badge showing the permit type's description (e.g. "General
    -- Permit to Work"). Sits directly below the step bar on every page.
    FUNCTION get_permit_type_badge_html(
        p_permit_id IN ptw_pro.ptw_lv_permits.permit_id%TYPE DEFAULT NULL,
        p_ptw_type  IN ptw_pro.ptw_lv_permits.ptw_type%TYPE  DEFAULT NULL
    ) RETURN CLOB;

END ptw_ui_pkg;
/
