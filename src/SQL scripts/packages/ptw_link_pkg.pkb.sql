
  CREATE OR REPLACE EDITIONABLE PACKAGE BODY "PTW_PRO"."PTW_LINK_PKG" AS

    c_no_end CONSTANT DATE := DATE '9999-12-31';

    -- What we need to know about one item to decide whether it can be linked.
    TYPE t_item IS RECORD (
        found      BOOLEAN := FALSE,
        company_id NUMBER,
        site_id    NUMBER,
        site_name  VARCHAR2(200),
        day_from   DATE,          -- first day the item is valid
        day_to     DATE,          -- last day the item is valid
        is_live    VARCHAR2(1),   -- 'N' = closed, cancelled or revoked
        is_ready   VARCHAR2(1),   -- DRA only: 'Y' = completed and work can proceed
        label      VARCHAR2(100)
    );

    FUNCTION get_item (p_type IN VARCHAR2, p_id IN NUMBER) RETURN t_item IS
        l_item t_item;
    BEGIN
        IF p_type = c_permit THEN
            SELECT p.company_id, p.site_id, s.site_name,
                   TRUNC(NVL(p.started_datetime, SYSDATE)),
                   CASE WHEN p.started_datetime IS NULL THEN c_no_end
                        ELSE TRUNC(NVL(p.ended_datetime, p.started_datetime)) END,
                   CASE WHEN p.workflow_status IN ('COMPLETED', 'CANCELLED', 'LAPSED') THEN 'N' ELSE 'Y' END,
                   'Y',
                   'Permit ' || p.permit_number
            INTO   l_item.company_id, l_item.site_id, l_item.site_name,
                   l_item.day_from, l_item.day_to, l_item.is_live, l_item.is_ready, l_item.label
            FROM   ptw_pro.ptw_lv_permits p
            LEFT JOIN ptw_pro.ptw_lv_sites s ON s.site_id = p.site_id
            WHERE  p.permit_id = p_id;

        ELSIF p_type = c_atw THEN
            SELECT a.company_id, a.site_id, s.site_name,
                   a.valid_date, a.valid_date,
                   CASE WHEN a.status IN ('REVOKED', 'CANCELLED', 'EXPIRED') THEN 'N' ELSE 'Y' END,
                   'Y',
                   'ATW ' || NVL(a.atw_number, '(not issued)')
            INTO   l_item.company_id, l_item.site_id, l_item.site_name,
                   l_item.day_from, l_item.day_to, l_item.is_live, l_item.is_ready, l_item.label
            FROM   ptw_pro.ptw_lv_atw a
            LEFT JOIN ptw_pro.ptw_lv_sites s ON s.site_id = a.site_id
            WHERE  a.atw_id = p_id;

        ELSIF p_type = c_dra THEN
            SELECT d.company_id, d.site_id, s.site_name,
                   TRUNC(d.assessment_date), TRUNC(d.assessment_date),
                   CASE WHEN d.workflow_status = 'CANCELLED' THEN 'N' ELSE 'Y' END,
                   CASE WHEN d.workflow_status = 'COMPLETED' AND d.stage3_can_proceed = 'YES'
                        THEN 'Y' ELSE 'N' END,
                   'DRA ' || NVL(d.dra_number, TO_CHAR(d.dra_id))
            INTO   l_item.company_id, l_item.site_id, l_item.site_name,
                   l_item.day_from, l_item.day_to, l_item.is_live, l_item.is_ready, l_item.label
            FROM   ptw_pro.ptw_lv_dra_assessments d
            LEFT JOIN ptw_pro.ptw_lv_sites s ON s.site_id = d.site_id
            WHERE  d.dra_id = p_id;

        ELSE
            RETURN l_item;
        END IF;

        l_item.found := TRUE;
        RETURN l_item;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN l_item;   -- found = FALSE. VPD also hides other companies' items here.
    END get_item;

    FUNCTION fmt_days (p_item IN t_item) RETURN VARCHAR2 IS
    BEGIN
        IF p_item.day_to = c_no_end THEN
            RETURN 'not started yet';
        ELSIF p_item.day_from = p_item.day_to THEN
            RETURN TO_CHAR(p_item.day_from, 'DD-MON-YYYY');
        END IF;
        RETURN TO_CHAR(p_item.day_from, 'DD-MON-YYYY') || ' to ' || TO_CHAR(p_item.day_to, 'DD-MON-YYYY');
    END fmt_days;

    -- Why a link on this item must be kept (closed or out of date), or NULL.
    FUNCTION closed_problem (p_item IN t_item) RETURN VARCHAR2 IS
    BEGIN
        IF NOT p_item.found THEN
            RETURN 'Item not found.';
        ELSIF p_item.is_live = 'N' OR p_item.day_to < TRUNC(SYSDATE) THEN
            RETURN p_item.label || ' is closed or out of date, so this link is kept as part of the record.';
        END IF;
        RETURN NULL;
    END closed_problem;

    FUNCTION is_linked (
        p_type_1 IN VARCHAR2, p_id_1 IN NUMBER,
        p_type_2 IN VARCHAR2, p_id_2 IN NUMBER
    ) RETURN VARCHAR2 IS
        l_count NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO   l_count
        FROM   ptw_pro.ptw_doc_links_v k
        WHERE  k.from_type = p_type_1
        AND    k.from_id   = p_id_1
        AND    k.to_type   = p_type_2
        AND    k.to_id     = p_id_2;
        RETURN CASE WHEN l_count > 0 THEN 'Y' ELSE 'N' END;
    END is_linked;

    FUNCTION link_problem (
        p_type_1 IN VARCHAR2, p_id_1 IN NUMBER,
        p_type_2 IN VARCHAR2, p_id_2 IN NUMBER
    ) RETURN VARCHAR2 IS
        l_1 t_item;
        l_2 t_item;
    BEGIN
        IF p_id_1 IS NULL OR p_id_2 IS NULL OR p_type_1 IS NULL OR p_type_2 IS NULL THEN
            RETURN 'Choose an item to link.';
        END IF;
        IF p_type_1 = p_type_2 THEN
            RETURN 'A permit, an ATW and a DRA can only be linked to each other, not to the same kind.';
        END IF;

        l_1 := get_item(p_type_1, p_id_1);
        l_2 := get_item(p_type_2, p_id_2);

        IF NOT l_1.found OR NOT l_2.found OR l_1.company_id <> l_2.company_id THEN
            RETURN 'Item not found.';
        END IF;
        IF is_linked(p_type_1, p_id_1, p_type_2, p_id_2) = 'Y' THEN
            RETURN l_1.label || ' and ' || l_2.label || ' are already linked.';
        END IF;
        IF l_1.is_live = 'N' THEN
            RETURN l_1.label || ' is closed, cancelled or revoked.';
        END IF;
        IF l_2.is_live = 'N' THEN
            RETURN l_2.label || ' is closed, cancelled or revoked.';
        END IF;
        -- HSG250: hazards must be assessed before work is permitted
        IF p_type_1 = c_dra AND p_type_2 = c_permit AND l_1.is_ready = 'N' THEN
            RETURN l_1.label || ' must be completed, and say work can proceed, before it can be linked to a permit.';
        END IF;
        IF p_type_2 = c_dra AND p_type_1 = c_permit AND l_2.is_ready = 'N' THEN
            RETURN l_2.label || ' must be completed, and say work can proceed, before it can be linked to a permit.';
        END IF;
        IF l_1.site_id IS NULL OR l_2.site_id IS NULL OR l_1.site_id <> l_2.site_id THEN
            RETURN l_1.label || ' and ' || l_2.label || ' are not at the same site.';
        END IF;
        IF l_1.day_to < TRUNC(SYSDATE) THEN
            RETURN l_1.label || ' is out of date (' || fmt_days(l_1) || ').';
        END IF;
        IF l_2.day_to < TRUNC(SYSDATE) THEN
            RETURN l_2.label || ' is out of date (' || fmt_days(l_2) || ').';
        END IF;
        IF GREATEST(l_1.day_from, l_2.day_from) > LEAST(l_1.day_to, l_2.day_to) THEN
            RETURN 'The dates don''t match: ' || l_1.label || ' is ' || fmt_days(l_1)
                || ', ' || l_2.label || ' is ' || fmt_days(l_2) || '.';
        END IF;
        RETURN NULL;
    END link_problem;

    FUNCTION can_link (
        p_type_1 IN VARCHAR2, p_id_1 IN NUMBER,
        p_type_2 IN VARCHAR2, p_id_2 IN NUMBER
    ) RETURN VARCHAR2 IS
    BEGIN
        RETURN CASE WHEN link_problem(p_type_1, p_id_1, p_type_2, p_id_2) IS NULL THEN 'Y' ELSE 'N' END;
    END can_link;

    PROCEDURE add_link (
        p_type_1 IN VARCHAR2, p_id_1 IN NUMBER,
        p_type_2 IN VARCHAR2, p_id_2 IN NUMBER
    ) IS
        l_problem VARCHAR2(500) := link_problem(p_type_1, p_id_1, p_type_2, p_id_2);
        l_item    t_item;
    BEGIN
        IF l_problem IS NOT NULL THEN
            RAISE_APPLICATION_ERROR(-20301, l_problem);
        END IF;

        l_item := get_item(p_type_1, p_id_1);

        INSERT INTO ptw_pro.ptw_doc_links (company_id, permit_id, atw_id, dra_id, created_by)
        VALUES (
            l_item.company_id,
            CASE WHEN p_type_1 = c_permit THEN p_id_1 WHEN p_type_2 = c_permit THEN p_id_2 END,
            CASE WHEN p_type_1 = c_atw    THEN p_id_1 WHEN p_type_2 = c_atw    THEN p_id_2 END,
            CASE WHEN p_type_1 = c_dra    THEN p_id_1 WHEN p_type_2 = c_dra    THEN p_id_2 END,
            NVL(V('APP_USER'), USER)
        );
    END add_link;

    FUNCTION removal_problem (
        p_link_id IN ptw_pro.ptw_doc_links.link_id%TYPE,
        p_type    IN VARCHAR2,
        p_id      IN NUMBER
    ) RETURN VARCHAR2 IS
        l_link ptw_pro.ptw_doc_links%ROWTYPE;
    BEGIN
        BEGIN
            -- The link must be active and belong to the item on the page
            SELECT *
            INTO   l_link
            FROM   ptw_pro.ptw_doc_links
            WHERE  link_id      = p_link_id
            AND    removed_date IS NULL
            AND    p_id = CASE p_type WHEN c_permit THEN permit_id
                                      WHEN c_atw    THEN atw_id
                                      WHEN c_dra    THEN dra_id END;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RETURN 'That link could not be found. It may already have been removed.';
        END;

        -- Both linked items must still be open and in date
        RETURN COALESCE(
            CASE WHEN l_link.permit_id IS NOT NULL THEN closed_problem(get_item(c_permit, l_link.permit_id)) END,
            CASE WHEN l_link.atw_id    IS NOT NULL THEN closed_problem(get_item(c_atw,    l_link.atw_id))    END,
            CASE WHEN l_link.dra_id    IS NOT NULL THEN closed_problem(get_item(c_dra,    l_link.dra_id))    END);
    END removal_problem;

    FUNCTION can_remove (
        p_link_id IN ptw_pro.ptw_doc_links.link_id%TYPE,
        p_type    IN VARCHAR2,
        p_id      IN NUMBER
    ) RETURN VARCHAR2 IS
    BEGIN
        RETURN CASE WHEN removal_problem(p_link_id, p_type, p_id) IS NULL THEN 'Y' ELSE 'N' END;
    END can_remove;

    PROCEDURE remove_link (
        p_link_id IN ptw_pro.ptw_doc_links.link_id%TYPE,
        p_type    IN VARCHAR2,
        p_id      IN NUMBER
    ) IS
        l_problem VARCHAR2(500) := removal_problem(p_link_id, p_type, p_id);
    BEGIN
        IF l_problem IS NOT NULL THEN
            RAISE_APPLICATION_ERROR(-20302, l_problem);
        END IF;

        UPDATE ptw_pro.ptw_doc_links
        SET    removed_by   = NVL(V('APP_USER'), USER),
               removed_date = CURRENT_TIMESTAMP
        WHERE  link_id      = p_link_id
        AND    removed_date IS NULL;
    END remove_link;

    FUNCTION link_count (p_type IN VARCHAR2, p_id IN NUMBER) RETURN NUMBER IS
        l_count NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO   l_count
        FROM   ptw_pro.ptw_doc_links_v k
        WHERE  k.from_type = p_type
        AND    k.from_id   = p_id;
        RETURN l_count;
    END link_count;

    PROCEDURE get_item_header (
        p_type    IN  VARCHAR2,
        p_id      IN  NUMBER,
        p_site_id OUT NUMBER,
        p_title   OUT VARCHAR2
    ) IS
        l_item t_item := get_item(p_type, p_id);
    BEGIN
        IF NOT l_item.found THEN
            RAISE_APPLICATION_ERROR(-20303, 'Item not found or not accessible.');
        END IF;
        p_site_id := l_item.site_id;
        p_title   := l_item.label || ' - ' || NVL(l_item.site_name, 'no site set')
                  || ' - ' || fmt_days(l_item);
    END get_item_header;

    FUNCTION links_button (p_type IN VARCHAR2, p_id IN NUMBER) RETURN VARCHAR2 IS
        l_count NUMBER;
        l_title VARCHAR2(100);
    BEGIN
        IF NOT apex_authorization.is_authorized('Can Issue ATW') THEN
            RETURN NULL;
        END IF;

        l_count := link_count(p_type, p_id);
        l_title := CASE WHEN l_count > 0 THEN 'Linked items (' || l_count || ')' ELSE 'Link items' END;

        RETURN '<a href="' || apex_escape.html_attribute(
                                  apex_page.get_url(p_page        => 53,
                                                    p_clear_cache => '53',
                                                    p_items       => 'P53_DOC_TYPE,P53_DOC_ID',
                                                    p_values      => p_type || ',' || p_id,
                                                    p_triggering_element => 'body')) || '"'
            || ' class="t-Button t-Button--noLabel t-Button--icon '
            || CASE WHEN l_count > 0 THEN 't-Button--success' ELSE 't-Button--normal' END
            || ' ptw-action-btn"'
            || ' title="' || l_title || '" aria-label="' || l_title || '">'
            || '<span class="t-Icon fa fa-paperclip" aria-hidden="true"></span></a>';
    END links_button;

END ptw_link_pkg;
/
