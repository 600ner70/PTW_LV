
  CREATE OR REPLACE FORCE EDITIONABLE VIEW "PTW_PRO"."PTW_LV_ATW_LOCATIONS_V" ("ATW_ID", "ATW_NUMBER", "COMPANY_ID", "SITE_ID", "SITE_NAME", "HOLDER_NAME", "HOLDER_EMPLOYER", "HOLDER_MOBILE", "VALID_DATE", "WORK_DESCRIPTION", "STATUS", "ISSUER_NAME", "CHECK_IN_DATETIME", "CHECK_OUT_DATETIME", "LOCATION_STATUS", "LOCATION_STATUS_LABEL", "BADGE_CLASS", "LATITUDE", "LONGITUDE", "LOCATION_SOURCE", "HAS_LOCATION", "PERMIT_NUMBERS") AS
  WITH last_in AS (
    SELECT e.atw_id,
           MAX(e.latitude)  KEEP (DENSE_RANK LAST ORDER BY e.event_datetime, e.event_id) AS in_lat,
           MAX(e.longitude) KEEP (DENSE_RANK LAST ORDER BY e.event_datetime, e.event_id) AS in_lng
    FROM   ptw_pro.ptw_lv_atw_events e
    WHERE  e.event_type = 'CHECK_IN'
    AND    e.latitude  IS NOT NULL
    AND    e.longitude IS NOT NULL
    GROUP  BY e.atw_id
),
last_out AS (
    SELECT e.atw_id,
           MAX(e.latitude)  KEEP (DENSE_RANK LAST ORDER BY e.event_datetime, e.event_id) AS out_lat,
           MAX(e.longitude) KEEP (DENSE_RANK LAST ORDER BY e.event_datetime, e.event_id) AS out_lng
    FROM   ptw_pro.ptw_lv_atw_events e
    WHERE  e.event_type = 'CHECK_OUT'
    AND    e.latitude  IS NOT NULL
    AND    e.longitude IS NOT NULL
    GROUP  BY e.atw_id
),
base AS (
    SELECT a.atw_id,
           a.atw_number,
           a.company_id,
           a.site_id,
           s.site_name,
           a.holder_name,
           a.holder_employer,
           a.holder_mobile,
           a.valid_date,
           a.work_description,
           a.status,
           a.issuer_name,
           a.check_in_datetime,
           a.check_out_datetime,
           a.issue_latitude,
           a.issue_longitude,
           li.in_lat,
           li.in_lng,
           lo.out_lat,
           lo.out_lng,
           CASE
               -- Check-in always clears CHECK_OUT_DATETIME, so a value here means
               -- they checked out (the nightly job later changes STATUS to EXPIRED)
               WHEN a.check_out_datetime IS NOT NULL THEN 'CHECKED_OUT'
               WHEN a.status = 'ON_SITE'
                AND ptw_pro.ptw_atw_pkg.effective_status(a.status, a.valid_date) = 'ON_SITE'
                                                     THEN 'ON_SITE'
               -- Checked in, never checked out: expired, revoked on site, or valid date passed
               ELSE                                       'NOT_CHECKED_OUT'
           END AS location_status
    FROM   ptw_pro.ptw_lv_atw   a
    JOIN   ptw_pro.ptw_lv_sites s  ON s.site_id = a.site_id
    LEFT   JOIN last_in         li ON li.atw_id = a.atw_id
    LEFT   JOIN last_out        lo ON lo.atw_id = a.atw_id
    WHERE  a.check_in_datetime IS NOT NULL
),
located AS (
    SELECT b.*,
           CASE
               WHEN b.location_status = 'CHECKED_OUT' AND b.out_lat IS NOT NULL THEN 'CHECK_OUT'
               WHEN b.in_lat IS NOT NULL                                       THEN 'CHECK_IN'
               WHEN b.issue_latitude IS NOT NULL
                AND b.issue_longitude IS NOT NULL                              THEN 'ISSUE'
           END AS loc_src
    FROM   base b
    WHERE  b.location_status IS NOT NULL
)
SELECT l.atw_id,
       l.atw_number,
       l.company_id,
       l.site_id,
       l.site_name,
       l.holder_name,
       l.holder_employer,
       l.holder_mobile,
       l.valid_date,
       l.work_description,
       l.status,
       l.issuer_name,
       l.check_in_datetime,
       l.check_out_datetime,
       l.location_status,
       CASE l.location_status
           WHEN 'ON_SITE'     THEN 'On site now'
           WHEN 'CHECKED_OUT' THEN 'Checked out'
           ELSE                    'Did not check out'
       END AS location_status_label,
       CASE l.location_status
           WHEN 'ON_SITE'     THEN 'ptw-badge--onsite'
           WHEN 'CHECKED_OUT' THEN 'ptw-badge--checkedout'
           ELSE                    'ptw-badge--notout'
       END AS badge_class,
       CASE l.loc_src
           WHEN 'CHECK_OUT' THEN l.out_lat
           WHEN 'CHECK_IN'  THEN l.in_lat
           WHEN 'ISSUE'     THEN l.issue_latitude
       END AS latitude,
       CASE l.loc_src
           WHEN 'CHECK_OUT' THEN l.out_lng
           WHEN 'CHECK_IN'  THEN l.in_lng
           WHEN 'ISSUE'     THEN l.issue_longitude
       END AS longitude,
       CASE l.loc_src
           WHEN 'CHECK_OUT' THEN 'where they checked out'
           WHEN 'CHECK_IN'  THEN 'where they checked in'
           WHEN 'ISSUE'     THEN 'where the ATW was issued'
           ELSE                  'no location recorded'
       END AS location_source,
       CASE WHEN l.loc_src IS NULL THEN 'No' ELSE 'Yes' END AS has_location,
       (SELECT LISTAGG(k.to_ref, ', ') WITHIN GROUP (ORDER BY k.to_ref)
        FROM   ptw_pro.ptw_doc_links_v k
        WHERE  k.from_type = 'ATW'
        AND    k.from_id   = l.atw_id
        AND    k.to_type   = 'PERMIT') AS permit_numbers
FROM   located l;
/

