prompt --application/pages/page_00053
begin
--   Manifest
--     PAGE: 00053
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.6'
,p_default_workspace_id=>11608532912323752
,p_default_application_id=>105
,p_default_id_offset=>0
,p_default_owner=>'PTW_PRO'
);
wwv_flow_imp_page.create_page(
 p_id=>53
,p_name=>'Linked Items'
,p_alias=>'LINKED-ITEMS'
,p_page_mode=>'MODAL'
,p_step_title=>'Linked Items'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'$( document ).on( "click", "#linked_items .js-remove-link", function () {',
'    var linkId = this.getAttribute( "data-link-id" ),',
'        label  = this.getAttribute( "data-label" );',
'    apex.message.confirm( "Remove the link to " + label + "?", function ( ok ) {',
'        if ( ok ) {',
'            apex.page.submit( { request: "REMOVE_LINK", set: { "P53_REMOVE_LINK_ID": linkId } } );',
'        }',
'    } );',
'} );'))
,p_step_template=>2100407606326202693
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(57338469143019020)
,p_dialog_resizable=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'03'
,p_created_on=>wwv_flow_imp.dz('20261129202820Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129213524Z')
,p_created_by=>'PTW_PRO'
,p_last_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(78180694369758003)
,p_plug_name=>'Add a link'
,p_static_id=>'add-a-link'
,p_title=>'Add a link'
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>90
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(78181061550758007)
,p_plug_name=>'BUTTONS'
,p_static_id=>'buttons'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>100
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(78047638429033744)
,p_name=>'LINKED TO'
,p_static_id=>'linked-to'
,p_title=>'&P53_TITLE.'
,p_region_name=>'linked_items'
,p_template=>4072358936313175081
,p_display_sequence=>80
,p_region_template_options=>'#DEFAULT#:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT l.link_id,',
'       l.to_type_label,',
'       l.to_ref,',
'       l.to_detail,',
'       l.to_dates,',
'       INITCAP(REPLACE(l.to_status, ''_'', '' '')) AS to_status,',
'       l.link_role,',
'       -- Remove button only on active links whose items are still open and in date',
'       CASE WHEN l.link_id IS NOT NULL',
'             AND ptw_pro.ptw_link_pkg.can_remove(l.link_id, :P53_DOC_TYPE, :P53_DOC_ID) = ''Y'' THEN',
'           ''<button type="button" class="t-Button t-Button--noLabel t-Button--icon t-Button--danger t-Button--small js-remove-link"''',
'           || '' data-link-id="'' || l.link_id || ''"''',
'           || '' data-label="'' || apex_escape.html_attribute(l.to_type_label || '' '' || l.to_ref) || ''"''',
'           || '' title="Remove link" aria-label="Remove link">''',
'           || ''<span class="t-Icon fa fa-unlink" aria-hidden="true"></span></button>''',
'       END AS remove_html',
'FROM   ptw_pro.ptw_doc_links_v l',
'WHERE  l.from_type = :P53_DOC_TYPE',
'AND    l.from_id   = :P53_DOC_ID',
'ORDER  BY l.to_type, l.to_ref'))
,p_ajax_enabled=>'Y'
,p_ajax_items_to_submit=>'P53_DOC_ID,P53_DOC_TYPE'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>15
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'Nothing linked yet.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205133Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78047705377033745)
,p_query_column_id=>1
,p_column_alias=>'LINK_ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261129205133Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78180469290758001)
,p_query_column_id=>7
,p_column_alias=>'LINK_ROLE'
,p_column_display_sequence=>70
,p_column_heading=>'Role'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129205133Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78180526906758002)
,p_query_column_id=>8
,p_column_alias=>'REMOVE_HTML'
,p_column_display_sequence=>80
,p_heading_alignment=>'LEFT'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129205133Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78048158251033749)
,p_query_column_id=>5
,p_column_alias=>'TO_DATES'
,p_column_display_sequence=>50
,p_column_heading=>'Date(s)'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129205133Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78048077417033748)
,p_query_column_id=>4
,p_column_alias=>'TO_DETAIL'
,p_column_display_sequence=>40
,p_column_heading=>'Details'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129205133Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78047955463033747)
,p_query_column_id=>3
,p_column_alias=>'TO_REF'
,p_column_display_sequence=>30
,p_column_heading=>'Reference'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129205133Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78048233902033750)
,p_query_column_id=>6
,p_column_alias=>'TO_STATUS'
,p_column_display_sequence=>60
,p_column_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129205133Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78047801522033746)
,p_query_column_id=>2
,p_column_alias=>'TO_TYPE_LABEL'
,p_column_display_sequence=>20
,p_column_heading=>'Type'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129205133Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(78180961618758006)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(78180694369758003)
,p_button_name=>'ADD_LINK'
,p_static_id=>'add-link'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>2349107722467437027
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Add Link'
,p_icon_css_classes=>'fa-link'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(78181133206758008)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(78181061550758007)
,p_button_name=>'CLOSE'
,p_static_id=>'close'
,p_button_action=>'DEFINED_BY_DA'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4072362960822175091
,p_button_image_alt=>'Close'
,p_warn_on_unsaved_changes=>null
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_branch(
 p_id=>wwv_flow_imp.id(78181978138758016)
,p_branch_name=>'Reload'
,p_branch_action=>'f?p=&APP_ID.:53:&SESSION.::&DEBUG.:53:P53_DOC_TYPE,P53_DOC_ID:&P53_DOC_TYPE.,&P53_DOC_ID.&success_msg=#SUCCESS_MSG#'
,p_branch_point=>'AFTER_PROCESSING'
,p_branch_type=>'REDIRECT_URL'
,p_branch_sequence=>10
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78180817919758005)
,p_name=>'P53_ADD_ID'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(78180694369758003)
,p_prompt=>'Choose'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_POPUP_LOV'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT p.permit_number || '' - '' || SUBSTR(p.work_description, 1, 60) AS d,',
'       p.permit_id                                                    AS r',
'FROM   ptw_pro.ptw_lv_permits p',
'WHERE  :P53_ADD_TYPE = ''PERMIT''',
'AND    p.site_id     = :P53_SITE_ID',
'AND    p.workflow_status NOT IN (''COMPLETED'', ''CANCELLED'', ''LAPSED'')',
'AND    ptw_pro.ptw_link_pkg.can_link(:P53_DOC_TYPE, :P53_DOC_ID, ''PERMIT'', p.permit_id) = ''Y''',
'UNION ALL',
'SELECT NVL(a.atw_number, ''Not issued'') || '' - '' || a.holder_name || '' ('' || a.holder_employer || '') - ''',
'       || TO_CHAR(a.valid_date, ''DD-MON-YYYY''),',
'       a.atw_id',
'FROM   ptw_pro.ptw_lv_atw a',
'WHERE  :P53_ADD_TYPE = ''ATW''',
'AND    a.site_id     = :P53_SITE_ID',
'AND    a.valid_date >= TRUNC(SYSDATE)',
'AND    ptw_pro.ptw_link_pkg.can_link(:P53_DOC_TYPE, :P53_DOC_ID, ''ATW'', a.atw_id) = ''Y''',
'UNION ALL',
'SELECT NVL(d.dra_number, TO_CHAR(d.dra_id)) || '' - '' || d.engineer_name || '' - ''',
'       || TO_CHAR(d.assessment_date, ''DD-MON-YYYY''),',
'       d.dra_id',
'FROM   ptw_pro.ptw_lv_dra_assessments d',
'WHERE  :P53_ADD_TYPE = ''DRA''',
'AND    d.site_id     = :P53_SITE_ID',
'AND    d.assessment_date >= TRUNC(SYSDATE)',
'AND    ptw_pro.ptw_link_pkg.can_link(:P53_DOC_TYPE, :P53_DOC_ID, ''DRA'', d.dra_id) = ''Y''',
'ORDER  BY 1'))
,p_lov_display_null=>'YES'
,p_lov_null_text=>'-- Select --'
,p_lov_cascade_parent_items=>'P53_ADD_TYPE'
,p_ajax_optimize_refresh=>'Y'
,p_cSize=>30
,p_field_template=>1609121967514267634
,p_item_template_options=>'#DEFAULT#'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'case_sensitive', 'N',
  'display_as', 'POPUP',
  'fetch_on_search', 'N',
  'initial_fetch', 'FIRST_ROWSET',
  'manual_entry', 'N',
  'match_type', 'CONTAINS',
  'min_chars', '0')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78180752436758004)
,p_name=>'P53_ADD_TYPE'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(78180694369758003)
,p_prompt=>'Link to a'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT d, r',
'FROM  (SELECT ''Permit'' AS d, ''PERMIT'' AS r, 1 AS seq FROM dual UNION ALL',
'       SELECT ''ATW'',          ''ATW'',          2        FROM dual UNION ALL',
'       SELECT ''DRA'',          ''DRA'',          3        FROM dual)',
'WHERE  r <> :P53_DOC_TYPE',
'ORDER  BY seq'))
,p_field_template=>2318601014859922299
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--radioButtonGroup'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '3',
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78047160947033739)
,p_name=>'P53_DOC_ID'
,p_item_sequence=>40
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78047071741033738)
,p_name=>'P53_DOC_TYPE'
,p_item_sequence=>30
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_protection_level=>'S'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78047483927033742)
,p_name=>'P53_REMOVE_LINK_ID'
,p_item_sequence=>70
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78047221609033740)
,p_name=>'P53_SITE_ID'
,p_item_sequence=>50
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78047315199033741)
,p_name=>'P53_TITLE'
,p_item_sequence=>60
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_HIDDEN'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(78181495405758011)
,p_validation_name=>'Link allowed'
,p_static_id=>'link-allowed'
,p_validation_sequence=>10
,p_validation=>'RETURN ptw_pro.ptw_link_pkg.link_problem(:P53_DOC_TYPE, :P53_DOC_ID, :P53_ADD_TYPE, :P53_ADD_ID);'
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_when_button_pressed=>wwv_flow_imp.id(78180961618758006)
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129213524Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_validation(
 p_id=>wwv_flow_imp.id(78181591873758012)
,p_validation_name=>'Link can be removed'
,p_static_id=>'link-can-be-removed'
,p_validation_sequence=>20
,p_validation=>'RETURN ptw_pro.ptw_link_pkg.removal_problem(:P53_REMOVE_LINK_ID, :P53_DOC_TYPE, :P53_DOC_ID);'
,p_validation2=>'PLSQL'
,p_validation_type=>'FUNC_BODY_RETURNING_ERR_TEXT'
,p_validation_condition=>'REMOVE_LINK'
,p_validation_condition_type=>'REQUEST_EQUALS_CONDITION'
,p_error_display_location=>'INLINE_WITH_FIELD_AND_NOTIFICATION'
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129213524Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(78181250275758009)
,p_name=>'Close the dialog'
,p_static_id=>'close-the-dialog'
,p_event_sequence=>10
,p_triggering_element_type=>'BUTTON'
,p_triggering_button_id=>wwv_flow_imp.id(78181133206758008)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'click'
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(78181348799758010)
,p_event_id=>wwv_flow_imp.id(78181250275758009)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-dialog-cancel'
,p_action=>'NATIVE_DIALOG_CANCEL'
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(78181723317758014)
,p_process_sequence=>10
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Add link'
,p_static_id=>'add-link'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'ptw_pro.ptw_link_pkg.add_link(',
'    p_type_1 => :P53_DOC_TYPE, p_id_1 => :P53_DOC_ID,',
'    p_type_2 => :P53_ADD_TYPE, p_id_2 => :P53_ADD_ID);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(78180961618758006)
,p_process_success_message=>'Link added.'
,p_internal_uid=>78181723317758014
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(78047556493033743)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Load Item'
,p_static_id=>'load-item'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'ptw_pro.ptw_link_pkg.get_item_header(',
'    p_type    => :P53_DOC_TYPE,',
'    p_id      => :P53_DOC_ID,',
'    p_site_id => :P53_SITE_ID,',
'    p_title   => :P53_TITLE);'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>78047556493033743
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(78181810356758015)
,p_process_sequence=>20
,p_process_point=>'ON_SUBMIT_BEFORE_COMPUTATION'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Remove link'
,p_static_id=>'remove-link'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'ptw_pro.ptw_link_pkg.remove_link(',
'    p_link_id => :P53_REMOVE_LINK_ID,',
'    p_type    => :P53_DOC_TYPE,',
'    p_id      => :P53_DOC_ID);'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when=>'REMOVE_LINK'
,p_process_when_type=>'REQUEST_EQUALS_CONDITION'
,p_process_success_message=>'Link removed.'
,p_internal_uid=>78181810356758015
,p_created_on=>wwv_flow_imp.dz('20261129205132Z')
,p_updated_on=>wwv_flow_imp.dz('20261129205132Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp.component_end;
end;
/
