
  CREATE OR REPLACE FORCE EDITIONABLE VIEW "PTW_PRO"."PTW_DOC_LINKS_V" ("LINK_ID", "LINK_ROLE", "FROM_TYPE", "FROM_ID", "TO_TYPE", "TO_ID", "TO_TYPE_LABEL", "TO_REF", "TO_DETAIL", "TO_DATES", "TO_STATUS", "CREATED_BY", "CREATED_DATE") AS
  WITH pairs AS (
    -- Active links added on page 53 (removed links are kept in the table but not shown)
    SELECT link_id, 'Linked' AS link_role, permit_id, atw_id, dra_id, created_by, created_date
    FROM   ptw_pro.ptw_doc_links
    WHERE  removed_date IS NULL
    UNION ALL
    -- Person in Charge ATW, set on the permit itself (page 2). Shown here, not removable on page 53.
    SELECT NULL, 'Person in Charge', permit_id, atw_id, NULL, NULL, NULL
    FROM   ptw_pro.ptw_lv_permits
    WHERE  atw_id IS NOT NULL
), dirs AS (
    SELECT link_id, link_role, created_by, created_date,
           'PERMIT' AS from_type, permit_id AS from_id, 'ATW' AS to_type, atw_id AS to_id
    FROM   pairs WHERE permit_id IS NOT NULL AND atw_id IS NOT NULL
    UNION ALL
    SELECT link_id, link_role, created_by, created_date, 'ATW', atw_id, 'PERMIT', permit_id
    FROM   pairs WHERE permit_id IS NOT NULL AND atw_id IS NOT NULL
    UNION ALL
    SELECT link_id, link_role, created_by, created_date, 'PERMIT', permit_id, 'DRA', dra_id
    FROM   pairs WHERE permit_id IS NOT NULL AND dra_id IS NOT NULL
    UNION ALL
    SELECT link_id, link_role, created_by, created_date, 'DRA', dra_id, 'PERMIT', permit_id
    FROM   pairs WHERE permit_id IS NOT NULL AND dra_id IS NOT NULL
    UNION ALL
    SELECT link_id, link_role, created_by, created_date, 'ATW', atw_id, 'DRA', dra_id
    FROM   pairs WHERE atw_id IS NOT NULL AND dra_id IS NOT NULL
    UNION ALL
    SELECT link_id, link_role, created_by, created_date, 'DRA', dra_id, 'ATW', atw_id
    FROM   pairs WHERE atw_id IS NOT NULL AND dra_id IS NOT NULL
)
SELECT d.link_id,
       d.link_role,
       d.from_type,
       d.from_id,
       d.to_type,
       d.to_id,
       CASE d.to_type WHEN 'PERMIT' THEN 'Permit' WHEN 'ATW' THEN 'ATW' ELSE 'DRA' END AS to_type_label,
       CASE d.to_type
           WHEN 'PERMIT' THEN p.permit_number
           WHEN 'ATW'    THEN NVL(a.atw_number, 'Not issued')
           ELSE               NVL(r.dra_number, TO_CHAR(r.dra_id))
       END AS to_ref,
       CASE d.to_type
           WHEN 'PERMIT' THEN SUBSTR(p.work_description, 1, 200)
           WHEN 'ATW'    THEN a.holder_name || ' (' || a.holder_employer || ')'
           ELSE               r.engineer_name
       END AS to_detail,
       CASE d.to_type
           WHEN 'PERMIT' THEN CASE WHEN p.started_datetime IS NULL THEN 'Not started'
                                   ELSE TO_CHAR(p.started_datetime, 'DD-MON-YYYY HH24:MI') || ' to '
                                     || TO_CHAR(p.ended_datetime,   'DD-MON-YYYY HH24:MI') END
           WHEN 'ATW'    THEN TO_CHAR(a.valid_date, 'DD-MON-YYYY')
           ELSE               TO_CHAR(r.assessment_date, 'DD-MON-YYYY')
       END AS to_dates,
       CASE d.to_type
           WHEN 'PERMIT' THEN p.workflow_status
           WHEN 'ATW'    THEN ptw_pro.ptw_atw_pkg.effective_status(a.status, a.valid_date)
           ELSE               r.workflow_status
       END AS to_status,
       d.created_by,
       d.created_date
FROM   dirs d
LEFT JOIN ptw_pro.ptw_lv_permits         p ON d.to_type = 'PERMIT' AND p.permit_id = d.to_id
LEFT JOIN ptw_pro.ptw_lv_atw             a ON d.to_type = 'ATW'    AND a.atw_id    = d.to_id
LEFT JOIN ptw_pro.ptw_lv_dra_assessments r ON d.to_type = 'DRA'    AND r.dra_id    = d.to_id;
