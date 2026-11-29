
  CREATE OR REPLACE EDITIONABLE PACKAGE "PTW_PRO"."PTW_PERMIT_SAVE_PKG" AS

    -- Saves (inserts or updates) a permit's Page 2 header
    -- fields. Called identically from Page 2's online
    -- "Save Permit Data" process and its "SYNC_OFFLINE_DATA"
    -- Ajax Callback - same logic, same guards, same site
    -- resolution, regardless of which context calls it.
    --
    -- p_permit_id: IN NULL means INSERT a new permit (OUT
    --   returns the new permit_id). IN NOT NULL means UPDATE
    --   that permit (OUT returns the same value unchanged).
    -- p_ptw_type: on INSERT, defaults to 'LV ISOLATION' if
    --   NULL. On UPDATE, a NULL leaves the permit's existing
    --   type untouched (never silently resets an existing
    --   permit's type).
    -- p_site_id / p_site_new_name: pass exactly one. If
    --   p_site_id is provided, it's used directly (an
    --   existing site was selected). If only
    --   p_site_new_name is provided, the procedure resolves
    --   or creates the site itself (same find-or-create +
    --   race-handling logic in both callers, not duplicated).
    -- p_workflow_status: pass the permit's CURRENT
    --   workflow_status (read by the caller before calling
    --   this procedure). If it is not 'DRAFT', the procedure
    --   does nothing and returns p_saved = FALSE,
    --   p_message = 'Permit is no longer in draft - no
    --   changes saved.' - this is the guard that was
    --   previously online-only.
    -- p_insurance_necessary: FIRE SYSTEMS ISOLATION only - Y/N,
    --   is it necessary to inform the insurance company of this
    --   activity. Paired with p_insurer_informed_datetime.
    --
    -- OUT parameters let each caller build its own response:
    --   online sets page items directly from them; offline
    --   builds its JSON {success, message} response from them.
    PROCEDURE save_permit_header(
        p_permit_id                    IN OUT ptw_pro.ptw_lv_permits.permit_id%TYPE,
        p_ptw_type                     IN     ptw_pro.ptw_lv_permits.ptw_type%TYPE,
        p_workflow_status              IN     ptw_pro.ptw_lv_permits.workflow_status%TYPE,
        p_safety_programme_ref_no      IN     ptw_pro.ptw_lv_permits.safety_programme_ref_no%TYPE,
        p_isolation_diagram_serial_no  IN     ptw_pro.ptw_lv_permits.isolation_diagram_serial_no%TYPE,
        p_site_id                      IN     ptw_pro.ptw_lv_permits.site_id%TYPE,
        p_site_new_name                IN     ptw_pro.ptw_lv_sites.site_name%TYPE,
        p_area_of_works                IN     ptw_pro.ptw_lv_permits.area_of_works%TYPE,
        p_work_description             IN     ptw_pro.ptw_lv_permits.work_description%TYPE,
        p_person_in_charge_name        IN     ptw_pro.ptw_lv_permits.person_in_charge_name%TYPE,
        p_supervising_company          IN     ptw_pro.ptw_lv_permits.supervising_company%TYPE,
        p_other_persons_count          IN     ptw_pro.ptw_lv_permits.other_persons_count%TYPE,
        p_client_permission_granted    IN     ptw_pro.ptw_lv_permits.client_permission_granted%TYPE,
        p_affects_it_systems           IN     ptw_pro.ptw_lv_permits.affects_it_systems%TYPE,
        p_it_permission_granted        IN     ptw_pro.ptw_lv_permits.it_permission_granted%TYPE,
        p_specialist_equipment_details IN     ptw_pro.ptw_lv_permits.specialist_equipment_details%TYPE,
        p_fire_systems_affected        IN     ptw_pro.ptw_lv_permits.fire_systems_affected%TYPE       DEFAULT NULL,
        p_fire_systems_isolated        IN     ptw_pro.ptw_lv_permits.fire_systems_isolated%TYPE       DEFAULT NULL,
        p_insurer_informed_datetime    IN     ptw_pro.ptw_lv_permits.insurer_informed_datetime%TYPE   DEFAULT NULL,
        p_isolation_comments           IN     ptw_pro.ptw_lv_permits.isolation_comments%TYPE          DEFAULT NULL,
        p_fire_precautions_details     IN     ptw_pro.ptw_lv_permits.fire_precautions_details%TYPE    DEFAULT NULL,
        p_fire_alarm_arrangements      IN     ptw_pro.ptw_lv_permits.fire_alarm_arrangements%TYPE     DEFAULT NULL,
        p_insurance_necessary          IN     ptw_pro.ptw_lv_permits.insurance_necessary%TYPE         DEFAULT NULL,
        p_latitude                     IN     ptw_pro.ptw_lv_permits.site_work_latitude%TYPE,
        p_longitude                    IN     ptw_pro.ptw_lv_permits.site_work_longitude%TYPE,
        p_resolved_site_id             OUT    ptw_pro.ptw_lv_sites.site_id%TYPE,
        p_permit_number                OUT    ptw_pro.ptw_lv_permits.permit_number%TYPE,
        p_saved                        OUT    BOOLEAN,
        p_message                      OUT    VARCHAR2
    );

END ptw_permit_save_pkg;
/
