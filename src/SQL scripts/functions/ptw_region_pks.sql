
  CREATE OR REPLACE EDITIONABLE FUNCTION "PTW_PRO"."PTW_REGION_PKS" (
    p_region_dom_id  IN VARCHAR2,      -- the region's Advanced > HTML DOM ID
    p_pk_column_name IN VARCHAR2
) RETURN apex_t_number
  PIPELINED
IS
    l_page_id   CONSTANT NUMBER := v('APP_PAGE_ID');
    l_region_id NUMBER;
    l_context   apex_exec.t_context;
BEGIN
    -- Find the region by HTML DOM ID. Raise a real error if it is missing:
    -- NO_DATA_FOUND inside a pipelined function would otherwise look like "no rows".
    BEGIN
        l_region_id := apex_region.get_id(p_page_id       => l_page_id,
                                          p_dom_static_id => p_region_dom_id);
    EXCEPTION
        WHEN NO_DATA_FOUND THEN NULL;
    END;
    IF l_region_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'ptw_region_pks: no region with HTML DOM ID "'
                                        || p_region_dom_id || '" on page ' || l_page_id);
    END IF;

    l_context := apex_region.open_query_context(
                     p_page_id   => l_page_id,
                     p_region_id => l_region_id,
                     p_outer_sql => 'select '
                                    || sys.dbms_assert.simple_sql_name(p_pk_column_name)
                                    || ' from #APEX$SOURCE_DATA#');
    WHILE apex_exec.next_row(l_context) LOOP
        PIPE ROW (apex_exec.get_number(l_context, 1));
    END LOOP;
    apex_exec.close(l_context);
    RETURN;
EXCEPTION
    WHEN no_data_needed THEN
        apex_exec.close(l_context);
        RETURN;
    WHEN OTHERS THEN
        apex_exec.close(l_context);
        RAISE;
END ptw_region_pks;
/
