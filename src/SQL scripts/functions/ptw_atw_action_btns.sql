CREATE OR REPLACE EDITIONABLE FUNCTION "PTW_PRO"."PTW_ATW_ACTION_BTNS" (
    p_atw_id IN NUMBER,
    p_labels IN VARCHAR2 DEFAULT 'N'   -- 'Y' = text buttons (map info box), 'N' = icon buttons (list)
) RETURN VARCHAR2
IS
    l_html VARCHAR2(4000);

    -- js-popup: page 52 opens these in a pop-up dialog
    PROCEDURE add_btn (p_url       IN VARCHAR2,
                       p_title     IN VARCHAR2,
                       p_label     IN VARCHAR2,
                       p_btn_class IN VARCHAR2) IS
        l_btn VARCHAR2(1000);
    BEGIN
        IF p_labels = 'Y' THEN
            -- Same style as the info box's View ATW button
            l_btn := '<a href="' || apex_escape.html_attribute(p_url) || '"'
                  || ' class="t-Button t-Button--small js-popup"'
                  || ' data-title="' || apex_escape.html_attribute(p_title) || '"'
                  || ' title="'      || apex_escape.html_attribute(p_title) || '">'
                  || apex_escape.html(p_label) || '</a>';
        ELSE
            l_btn := '<a href="' || apex_escape.html_attribute(p_url) || '"'
                  || ' class="t-Button t-Button--noLabel t-Button--icon ' || p_btn_class || ' ptw-action-btn js-popup"'
                  || ' data-title="' || apex_escape.html_attribute(p_title) || '"'
                  || ' title="'      || apex_escape.html_attribute(p_title) || '"'
                  || ' aria-label="' || apex_escape.html_attribute(p_title) || '">'
                  || '<span class="t-Icon fa fa-file-pdf-o" aria-hidden="true"></span></a>';
        END IF;

        IF NVL(LENGTH(l_html), 0) + LENGTH(l_btn) < 3900 THEN
            l_html := l_html || l_btn;
        END IF;
    END add_btn;
BEGIN
    -- Permit PDFs: Person in Charge + linked permits
    FOR r IN (SELECT DISTINCT k.to_id AS permit_id, k.to_ref AS permit_number
              FROM   ptw_pro.ptw_doc_links_v k
              WHERE  k.from_type = 'ATW'
              AND    k.from_id   = p_atw_id
              AND    k.to_type   = 'PERMIT'
              ORDER  BY k.to_ref)
    LOOP
        add_btn(apex_page.get_url(p_page        => 300,
                                  p_clear_cache => '300',
                                  p_items       => 'P300_PERMIT_ID',
                                  p_values      => r.permit_id),
                'Permit ' || r.permit_number,
                'View Permit',
                't-Button--normal');
    END LOOP;

    -- DRA PDFs: DRAs linked to this ATW
    FOR r IN (SELECT k.to_id AS dra_id, k.to_ref AS dra_label
              FROM   ptw_pro.ptw_doc_links_v k
              WHERE  k.from_type = 'ATW'
              AND    k.from_id   = p_atw_id
              AND    k.to_type   = 'DRA'
              ORDER  BY k.to_id)
    LOOP
        add_btn(apex_page.get_url(p_page        => 301,
                                  p_clear_cache => '301',
                                  p_items       => 'P301_DRA_ID',
                                  p_values      => r.dra_id),
                'DRA ' || r.dra_label,
                'View DRA',
                't-Button--warning');
    END LOOP;

    RETURN CASE WHEN l_html IS NOT NULL
                THEN '<div class="ptw-action-btns">' || l_html || '</div>'
           END;
END ptw_atw_action_btns;
/