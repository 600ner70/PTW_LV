
  CREATE OR REPLACE EDITIONABLE PACKAGE "PTW_PRO"."PTW_SIGNATURE_PKG" AS
    --------------------------------------------------------------------------
    -- p_stage must be one of 'AUTH','ACCEPT','CLEAR','CANCEL','CLOSE'.
    -- p_auth_to_datetime is only ever populated for stage = 'AUTH'; pass
    -- NULL (the default) for every other stage.
    --------------------------------------------------------------------------
    PROCEDURE save_signature(
        p_permit_id        IN ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_stage            IN ptw_pro.ptw_signatures.stage%TYPE,
        p_person_name      IN ptw_pro.ptw_signatures.person_name%TYPE,
        p_signature_blob   IN ptw_pro.ptw_signatures.signature_blob%TYPE,
        p_mobile_no        IN ptw_pro.ptw_signatures.mobile_no%TYPE      DEFAULT NULL,
        p_company_name     IN ptw_pro.ptw_signatures.company_name%TYPE   DEFAULT NULL,
        p_event_datetime   IN ptw_pro.ptw_signatures.event_datetime%TYPE DEFAULT SYSDATE,
        p_latitude         IN ptw_pro.ptw_signatures.latitude%TYPE       DEFAULT NULL,
        p_longitude        IN ptw_pro.ptw_signatures.longitude%TYPE      DEFAULT NULL,
        p_auth_to_datetime IN ptw_pro.ptw_signatures.auth_to_datetime%TYPE DEFAULT NULL
    );

    PROCEDURE get_signature(
        p_permit_id        IN  ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_stage            IN  ptw_pro.ptw_signatures.stage%TYPE,
        p_person_name      OUT ptw_pro.ptw_signatures.person_name%TYPE,
        p_signature_blob   OUT ptw_pro.ptw_signatures.signature_blob%TYPE,
        p_mobile_no        OUT ptw_pro.ptw_signatures.mobile_no%TYPE,
        p_company_name     OUT ptw_pro.ptw_signatures.company_name%TYPE,
        p_event_datetime   OUT ptw_pro.ptw_signatures.event_datetime%TYPE,
        p_latitude         OUT ptw_pro.ptw_signatures.latitude%TYPE,
        p_longitude        OUT ptw_pro.ptw_signatures.longitude%TYPE,
        p_auth_to_datetime OUT ptw_pro.ptw_signatures.auth_to_datetime%TYPE
    );

END ptw_signature_pkg;
/
