
  CREATE OR REPLACE EDITIONABLE FUNCTION "PTW_PRO"."PTW_ATW_LINKS_HTML" (
    p_atw_id      IN NUMBER,
    p_link_type   IN VARCHAR2,          -- 'PERMIT' or 'DRA'
    p_return_page IN NUMBER
) RETURN VARCHAR2
IS
    l_html VARCHAR2(4000);

    PROCEDURE add_link (p_url IN VARCHAR2, p_text IN VARCHAR2) IS
        l_link VARCHAR2(1000);
    BEGIN
        l_link := '<a href="' || apex_escape.html_attribute(p_url) || '">'
               || apex_escape.html(p_text) || '</a>';
        IF NVL(LENGTH(l_html), 0) + LENGTH(l_link) < 3900 THEN
            l_html := l_html || CASE WHEN l_html IS NOT NULL THEN '<br>' END || l_link;
        END IF;
    END add_link;
BEGIN
    IF p_link_type = 'PERMIT' THEN
        FOR r IN (SELECT p.permit_id,
                         p.permit_number,
                         CASE p.workflow_status
                             WHEN 'STARTED'       THEN 'Live'
                             WHEN 'AWAITING_AUTH' THEN 'Awaiting auth'
                             ELSE INITCAP(p.workflow_status)
                         END AS status_label
                  FROM   ptw_pro.ptw_lv_permits p
                  WHERE  p.atw_id = p_atw_id
                  ORDER  BY p.permit_number)
        LOOP
            add_link(
                apex_page.get_url(
                    p_page        => 300,
                    p_clear_cache => '300',          -- open fresh: no history left over
                    p_items  => 'P300_PERMIT_ID,P300_RETURN_PAGE',
                    p_values => r.permit_id || ',' || p_return_page),
                r.permit_number || ' (' || r.status_label || ')');
        END LOOP;
    ELSIF p_link_type = 'DRA' THEN
        FOR r IN (SELECT d.dra_id,
                         NVL(d.dra_number, 'DRA ' || d.dra_id) AS dra_label,
                         INITCAP(d.workflow_status)              AS status_label
                  FROM   ptw_pro.ptw_lv_dra_assessments d
                  JOIN   ptw_pro.ptw_lv_permits         p ON p.permit_id = d.permit_id
                  WHERE  p.atw_id = p_atw_id
                  ORDER  BY d.dra_id)
        LOOP
            add_link(
                apex_page.get_url(
                    p_page        => 301,
                    p_clear_cache => '301',
                    p_items  => 'P301_DRA_ID',
                    p_values => r.dra_id),
                r.dra_label || ' (' || r.status_label || ')');
        END LOOP;
    END IF;

    RETURN l_html;
END ptw_atw_links_html;
/
