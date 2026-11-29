
  CREATE OR REPLACE EDITIONABLE PACKAGE "PTW_PRO"."PTW_CHECKLIST_PKG" AS
    --------------------------------------------------------------------------
    -- Loads the checklist for a permit: every active checklist item for the
    -- permit's PTW_TYPE, left-joined to any existing response. Type is
    -- derived from the permit itself, not passed in, so a permit_id the
    -- caller's VPD context can't see returns NO_DATA_FOUND rather than
    -- letting the caller pick an arbitrary type_id.
    --
    -- Returns a JSON array, e.g.:
    -- [{"checklist_item_id":101,"item_code":"CM_01_SITE_INDUCTION",
    --   "section":"CONTROL_MEASURES","seq":10,"question":"...",
    --   "help":"...","response_type":"TRISTATE","response":"Y"}, ...]
    --------------------------------------------------------------------------
    FUNCTION get_checklist_json(p_permit_id IN ptw_pro.ptw_lv_permits.permit_id%TYPE)
        RETURN CLOB;

    --------------------------------------------------------------------------
    -- Saves responses from a JSON array in the same shape:
    -- [{"checklist_item_id":101,"response":"Y"}, ...]
    -- (extra keys are ignored, so the same payload from get_checklist_json
    -- can be round-tripped straight back in)
    --
    -- company_id is derived from the permit, never taken from the payload.
    --
    -- p_latitude/p_longitude are new, optional (default NULL so any other
    -- existing caller doesn't break). A CONTROL_MEASURES entry is logged to
    -- PTW_STAGE_LOCATIONS from here directly when this save actually
    -- changes something - ptw_lv_control_measures_stage_loc_trg, which used
    -- to own this, fires on the old fixed-column ptw_lv_control_measures
    -- table that nothing writes to anymore since this checklist refactor,
    -- so it's been permanently dormant and Control Measures has never
    -- appeared in permit history since.
    --------------------------------------------------------------------------
    PROCEDURE save_checklist_responses(
        p_permit_id IN ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_json      IN CLOB,
        p_latitude  IN NUMBER DEFAULT NULL,
        p_longitude IN NUMBER DEFAULT NULL
    );

END ptw_checklist_pkg;
/
