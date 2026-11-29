
  CREATE OR REPLACE EDITIONABLE PACKAGE "PTW_PRO"."PTW_DRA_PKG" AS

    PROCEDURE save_dra_header(
        p_dra_id              IN OUT ptw_pro.ptw_lv_dra_assessments.dra_id%TYPE,
        p_dra_type            IN     ptw_pro.ptw_lv_dra_assessments.dra_type%TYPE,
        p_workflow_status     IN     ptw_pro.ptw_lv_dra_assessments.workflow_status%TYPE, -- ignored, kept for compatibility
        p_site_id             IN     ptw_pro.ptw_lv_dra_assessments.site_id%TYPE,
        p_site_details        IN     ptw_pro.ptw_lv_dra_assessments.site_details%TYPE,
        p_job_number          IN     ptw_pro.ptw_lv_dra_assessments.job_number%TYPE,
        p_engineer_name       IN     ptw_pro.ptw_lv_dra_assessments.engineer_name%TYPE,
        p_supervising_company IN     ptw_pro.ptw_lv_dra_assessments.supervising_company%TYPE,
        p_permit_id           IN     ptw_pro.ptw_lv_dra_assessments.permit_id%TYPE,
        p_latitude            IN     NUMBER,
        p_longitude           IN     NUMBER,
        p_dra_number          OUT    ptw_pro.ptw_lv_dra_assessments.dra_number%TYPE,
        p_saved               OUT    BOOLEAN,
        p_message             OUT    VARCHAR2
    );

    FUNCTION get_dra_json(p_dra_id IN ptw_pro.ptw_lv_dra_assessments.dra_id%TYPE)
        RETURN CLOB;

    PROCEDURE save_dra_responses(
        p_dra_id    IN ptw_pro.ptw_lv_dra_assessments.dra_id%TYPE,
        p_json      IN CLOB
    );

    PROCEDURE save_dra_details(
        p_dra_id          IN ptw_pro.ptw_lv_dra_assessments.dra_id%TYPE,
        p_hazard_details  IN ptw_pro.ptw_lv_dra_assessments.hazard_details%TYPE,
        p_control_details IN ptw_pro.ptw_lv_dra_assessments.control_details%TYPE
    );

    PROCEDURE complete_dra(
        p_dra_id            IN ptw_pro.ptw_lv_dra_assessments.dra_id%TYPE,
        p_can_proceed       IN ptw_pro.ptw_lv_dra_assessments.stage3_can_proceed%TYPE,
        p_no_reason         IN ptw_pro.ptw_lv_dra_assessments.stage3_no_reason%TYPE DEFAULT NULL,
        p_signature_name    IN ptw_pro.ptw_lv_dra_assessments.signature_person_name%TYPE,
        p_signature_b64     IN CLOB,
        p_latitude          IN NUMBER DEFAULT NULL,
        p_longitude         IN NUMBER DEFAULT NULL
    );

    PROCEDURE cancel_dra(
        p_dra_id    IN ptw_pro.ptw_lv_dra_assessments.dra_id%TYPE,
        p_reason    IN ptw_pro.ptw_lv_dra_assessments.cancel_reason%TYPE
    );

    -- 'Y' if the DRA is COMPLETED, said work CAN proceed, and is either
    -- unlinked or already linked to p_permit_id.
    FUNCTION can_use_for_permit(
        p_dra_id    IN ptw_pro.ptw_lv_dra_assessments.dra_id%TYPE,
        p_permit_id IN ptw_pro.ptw_lv_permits.permit_id%TYPE
    ) RETURN VARCHAR2;

    PROCEDURE link_to_permit(
        p_dra_id    IN ptw_pro.ptw_lv_dra_assessments.dra_id%TYPE,
        p_permit_id IN ptw_pro.ptw_lv_permits.permit_id%TYPE
    );

END ptw_dra_pkg;
/
