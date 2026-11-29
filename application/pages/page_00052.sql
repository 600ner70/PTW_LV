prompt --application/pages/page_00052
begin
--   Manifest
--     PAGE: 00052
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
 p_id=>52
,p_name=>'ATW Locations'
,p_alias=>'ATW-LOCATIONS'
,p_step_title=>'ATW Locations'
,p_autocomplete_on_off=>'OFF'
,p_javascript_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// Make the ATW map fill the visible window below its top edge',
'function atwFitMap() {',
'    var region = apex.region( "atw_map" ),',
'        map    = region && region.getMapObject();',
'    if ( !map ) { return; }',
'',
'    var el     = map.getContainer(),',
'        top    = el.getBoundingClientRect().top + window.scrollY,',
'        bottom = 140,                                   // room for the Key + page footer',
'        h      = Math.max( 400, window.innerHeight - top - bottom );',
'',
'    el.style.height = h + "px";',
'    // Let the wrapper (map + Key) grow with the map instead of staying at 640px',
'    if ( el.parentElement ) { el.parentElement.style.height = "auto"; }',
'    map.resize();',
'}'))
,p_javascript_code_onload=>wwv_flow_string.join(wwv_flow_t_varchar2(
'// Open ATW / Permit / DRA links in a pop-up dialog instead of leaving the page.',
'$( document ).on( "click", "a.js-popup", function ( event ) {',
'    event.preventDefault();',
'    var w = Math.min( 960, window.innerWidth  - 40 ),   // max 960px, fits small screens',
'        h = Math.round( window.innerHeight * 0.85 );     // 85% of the window height',
'    apex.navigation.dialog(',
'        this.href,',
'        {',
'            title:     this.getAttribute( "data-title" ) || "",',
'            width:     w,',
'            height:    h,',
'            modal:     true,',
'            resizable: true',
'        },',
'        "t-Dialog-page--standard",',
'        apex.jQuery( this )',
'    );',
'} );',
'',
'// Size the map once it is ready, and again whenever the window is resized',
'apex.jQuery( "#atw_map" ).on( "spatialmapinitialized", atwFitMap );',
'apex.jQuery( window ).on( "apexwindowresized", atwFitMap );',
'atwFitMap();'))
,p_inline_css=>wwv_flow_string.join(wwv_flow_t_varchar2(
'/* ===== Status badges (same style as page 50) ===== */',
'.ptw-badge {',
'    display: inline-block;',
'    padding: 4px 12px;',
'    border-radius: 12px;',
'    font-size: 0.75rem;',
'    font-weight: 600;',
'    text-transform: uppercase;',
'    white-space: nowrap;',
'}',
'.ptw-badge--onsite     { background: #28a745; color: #ffffff; }',
'.ptw-badge--checkedout { background: #6c757d; color: #ffffff; }',
'.ptw-badge--notout     { background: #dc3545; color: #ffffff; }',
'',
'/* ===== ATW List (classic report) ===== */',
'.atw-report a       { color: #1a6cb5; font-weight: 600; text-decoration: none; }',
'.atw-report a:hover { text-decoration: underline; }',
'.atw-report .t-Report-cell { vertical-align: middle; }',
'.atw-sub            { font-size: 0.8125rem; color: #555555; }',
'.ptw-action-btns    { display: flex; gap: 6px; justify-content: center; flex-wrap: wrap; }',
'',
'/* ===== Map info window: solid white card, this map only ===== */',
'#atw_map .maplibregl-popup { max-width: 340px !important; }',
'#atw_map .maplibregl-popup-content {',
'    background: #ffffff !important;',
'    color: #262626 !important;',
'    border-radius: 8px;',
'    box-shadow: 0 4px 16px rgba(0, 0, 0, 0.2);',
'    padding: 14px 16px;',
'}',
'#atw_map .maplibregl-popup-anchor-top .maplibregl-popup-tip,',
'#atw_map .maplibregl-popup-anchor-top-left .maplibregl-popup-tip,',
'#atw_map .maplibregl-popup-anchor-top-right .maplibregl-popup-tip    { border-bottom-color: #ffffff !important; }',
'#atw_map .maplibregl-popup-anchor-bottom .maplibregl-popup-tip,',
'#atw_map .maplibregl-popup-anchor-bottom-left .maplibregl-popup-tip,',
'#atw_map .maplibregl-popup-anchor-bottom-right .maplibregl-popup-tip { border-top-color: #ffffff !important; }',
'#atw_map .maplibregl-popup-anchor-left .maplibregl-popup-tip         { border-right-color: #ffffff !important; }',
'#atw_map .maplibregl-popup-anchor-right .maplibregl-popup-tip        { border-left-color: #ffffff !important; }',
'#atw_map .maplibregl-popup-close-button { color: #555555; font-size: 1.25rem; padding: 2px 8px; }',
'',
'/* ===== Map info window content ===== */',
'.atw-pop          { width: 290px; font-size: 0.8125rem; line-height: 1.5; }',
'.atw-pop__name    { font-size: 1rem; font-weight: 700; margin-top: 8px; }',
'.atw-pop__sub     { color: #555555; margin-bottom: 8px; }',
'.atw-pop__tel     { white-space: nowrap; }',
'.atw-pop__dl      { display: grid; grid-template-columns: auto 1fr; gap: 2px 12px; margin: 0; }',
'.atw-pop__dl dt   { color: #6c757d; }',
'.atw-pop__dl dd   { margin: 0; }',
'.atw-pop__actions { display: flex; flex-wrap: wrap; gap: 6px; align-items: center; margin-top: 12px;',
'                    padding-top: 10px; border-top: 1px solid #e6e6e6; }',
'.atw-pop__actions .ptw-action-btns { justify-content: flex-start; }',
'.atw-pop a:not(.t-Button) { color: #1a6cb5; font-weight: 600; text-decoration: none; }',
'.atw-pop a:focus:not(:focus-visible) { outline: none; }',
'',
'#atw_list { display: none; }   /* hidden until the Map/List switch shows it - no flash on load */'))
,p_step_template=>2526643373347724467
,p_page_template_options=>'#DEFAULT#'
,p_required_role=>wwv_flow_imp.id(26419849891144614)
,p_protection_level=>'C'
,p_page_component_map=>'22'
,p_created_on=>wwv_flow_imp.dz('20261128143916Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261129222821Z')
,p_created_by=>'PTW_PRO'
,p_last_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_region(
 p_id=>wwv_flow_imp.id(57455938438967835)
,p_name=>'ATW List'
,p_static_id=>'atw-list'
,p_region_name=>'atw_list'
,p_template=>4072358936313175081
,p_display_sequence=>50
,p_region_css_classes=>'atw-report'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader js-addHiddenHeadingRoleDesc:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:t-Report--altRowsDefault:t-Report--rowHighlight'
,p_source_type=>'NATIVE_SQL_REPORT'
,p_query_type=>'SQL'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT l.atw_id,',
'       l.atw_number,',
'       l.location_status,',
'       l.location_status_label,',
'       l.badge_class,',
'       l.holder_name,',
'       l.holder_employer,',
'       l.holder_mobile,',
'       l.site_name,',
'       l.valid_date,',
'       l.check_in_datetime,',
'       l.check_out_datetime,',
'       TRUNC(l.check_in_datetime)  AS check_in_date,    -- date-only, for the range filters',
'       TRUNC(l.check_out_datetime) AS check_out_date,',
'       TO_CHAR(l.check_in_datetime,  ''DD-MON-YYYY HH24:MI'') AS check_in_disp,',
'       TO_CHAR(l.check_out_datetime, ''DD-MON-YYYY HH24:MI'') AS check_out_disp,',
'       l.issuer_name,',
'       l.work_description,',
'       l.has_location,',
'       l.permit_numbers,',
'       CASE WHEN apex_authorization.is_authorized(''Can Verify ATW'') THEN',
'           apex_page.get_url(p_page        => 38,',
'                             p_clear_cache => ''38'',',
'                             p_items       => ''P38_ATW_ID'',',
'                             p_values      => l.atw_id)',
'       END AS atw_url,',
'       ptw_pro.ptw_atw_action_btns(l.atw_id) AS actions_html',
'FROM   ptw_pro.ptw_lv_atw_locations_v l',
'ORDER  BY l.check_in_datetime DESC,',
'          l.check_out_datetime DESC'))
,p_ajax_enabled=>'Y'
,p_lazy_loading=>false
,p_query_row_template=>2538654340625403440
,p_query_num_rows=>25
,p_query_options=>'DERIVED_REPORT_COLUMNS'
,p_query_no_data_found=>'No ATW holders match these filters.'
,p_query_num_rows_type=>'NEXT_PREVIOUS_LINKS'
,p_pagination_display_position=>'BOTTOM_RIGHT'
,p_csv_output=>'N'
,p_prn_output=>'N'
,p_sort_null=>'L'
,p_plug_query_strip_html=>'N'
,p_created_on=>wwv_flow_imp.dz('20261128145443Z')
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78044105624033709)
,p_query_column_id=>22
,p_column_alias=>'ACTIONS_HTML'
,p_column_display_sequence=>230
,p_column_heading=>'Actions'
,p_column_alignment=>'CENTER'
,p_heading_alignment=>'LEFT'
,p_display_as=>'WITHOUT_MODIFICATION'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57456018695967836)
,p_query_column_id=>1
,p_column_alias=>'ATW_ID'
,p_column_display_sequence=>10
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261128145443Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57456119077967837)
,p_query_column_id=>2
,p_column_alias=>'ATW_NUMBER'
,p_column_display_sequence=>140
,p_column_heading=>'ATW'
,p_column_html_expression=>'{if ATW_URL/}<a href="#ATW_URL#">#ATW_NUMBER#</a>{else/}#ATW_NUMBER#{endif/}'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261128160219Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78043434362033702)
,p_query_column_id=>21
,p_column_alias=>'ATW_URL'
,p_column_display_sequence=>190
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57456472646967840)
,p_query_column_id=>5
,p_column_alias=>'BADGE_CLASS'
,p_column_display_sequence=>60
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261128145444Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78046690354033734)
,p_query_column_id=>13
,p_column_alias=>'CHECK_IN_DATE'
,p_column_display_sequence=>240
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57457066709967846)
,p_query_column_id=>11
,p_column_alias=>'CHECK_IN_DATETIME'
,p_column_display_sequence=>120
,p_column_heading=>'Checked In'
,p_column_format=>'DD-MON-YYYY HH24:MI'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261128160341Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78043711230033705)
,p_query_column_id=>15
,p_column_alias=>'CHECK_IN_DISP'
,p_column_display_sequence=>200
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78046787489033735)
,p_query_column_id=>14
,p_column_alias=>'CHECK_OUT_DATE'
,p_column_display_sequence=>250
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78044011799033708)
,p_query_column_id=>12
,p_column_alias=>'CHECK_OUT_DATETIME'
,p_column_display_sequence=>130
,p_column_heading=>'Checked Out'
,p_column_format=>'DD-MON-YYYY HH24:MI'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261128160341Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78043820012033706)
,p_query_column_id=>16
,p_column_alias=>'CHECK_OUT_DISP'
,p_column_display_sequence=>220
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57457402148967850)
,p_query_column_id=>19
,p_column_alias=>'HAS_LOCATION'
,p_column_display_sequence=>170
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57456668892967842)
,p_query_column_id=>7
,p_column_alias=>'HOLDER_EMPLOYER'
,p_column_display_sequence=>80
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261128155140Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57456711571967843)
,p_query_column_id=>8
,p_column_alias=>'HOLDER_MOBILE'
,p_column_display_sequence=>90
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261128155140Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57456555657967841)
,p_query_column_id=>6
,p_column_alias=>'HOLDER_NAME'
,p_column_display_sequence=>70
,p_column_heading=>'Person'
,p_column_html_expression=>unistr('<strong>#HOLDER_NAME#</strong><br><span class="atw-sub">#HOLDER_EMPLOYER#{if HOLDER_MOBILE/} \00B7 <a href="tel:#HOLDER_MOBILE#">#HOLDER_MOBILE#</a>{endif/}</span>')
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261128160220Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57457290676967848)
,p_query_column_id=>17
,p_column_alias=>'ISSUER_NAME'
,p_column_display_sequence=>150
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57456288445967838)
,p_query_column_id=>3
,p_column_alias=>'LOCATION_STATUS'
,p_column_display_sequence=>30
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261128145444Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57456388853967839)
,p_query_column_id=>4
,p_column_alias=>'LOCATION_STATUS_LABEL'
,p_column_display_sequence=>40
,p_column_heading=>'Status'
,p_column_html_expression=>'<span class="ptw-badge #BADGE_CLASS#">#LOCATION_STATUS_LABEL#</span>'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261128160219Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(78043353786033701)
,p_query_column_id=>20
,p_column_alias=>'PERMIT_NUMBERS'
,p_column_display_sequence=>210
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57456800555967844)
,p_query_column_id=>9
,p_column_alias=>'SITE_NAME'
,p_column_display_sequence=>100
,p_column_heading=>'Site'
,p_heading_alignment=>'LEFT'
,p_derived_column=>'N'
,p_include_in_export=>'Y'
,p_updated_on=>wwv_flow_imp.dz('20261128160220Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57456949466967845)
,p_query_column_id=>10
,p_column_alias=>'VALID_DATE'
,p_column_display_sequence=>110
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261128160220Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_report_columns(
 p_id=>wwv_flow_imp.id(57457385360967849)
,p_query_column_id=>18
,p_column_alias=>'WORK_DESCRIPTION'
,p_column_display_sequence=>160
,p_hidden_column=>'Y'
,p_derived_column=>'N'
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(78045240803033720)
,p_plug_name=>'ATW Map'
,p_static_id=>'atw-map'
,p_region_name=>'atw_map'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader js-addHiddenHeadingRoleDesc:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>40
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_lazy_loading=>true
,p_plug_source_type=>'NATIVE_MAP_REGION'
,p_created_on=>wwv_flow_imp.dz('20261128170026Z')
,p_updated_on=>wwv_flow_imp.dz('20261129222821Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_map_region(
 p_id=>wwv_flow_imp.id(78045358770033721)
,p_region_id=>wwv_flow_imp.id(78045240803033720)
,p_height=>640
,p_tilelayer_type=>'CUSTOM'
,p_tilelayer_name_default=>'osm-bright'
,p_navigation_bar_type=>'FULL'
,p_navigation_bar_position=>'END'
,p_init_position_zoom_type=>'QUERY_RESULTS'
,p_init_zoomlevel_static=>'10'
,p_layer_messages_position=>'BELOW'
,p_legend_title=>'Key'
,p_legend_position=>'END'
,p_features=>'MOUSEWHEEL_ZOOM:SCALE_BAR:INFINITE_MAP'
,p_updated_on=>wwv_flow_imp.dz('20261129222821Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_map_region_layer(
 p_id=>wwv_flow_imp.id(78045674640033724)
,p_map_region_id=>wwv_flow_imp.id(78045358770033721)
,p_name=>'Checked out'
,p_static_id=>'checked-out'
,p_layer_type=>'POINT'
,p_display_sequence=>30
,p_location=>'LOCAL'
,p_query_type=>'SQL'
,p_layer_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT l.atw_id,',
'       l.holder_name,',
'       l.holder_employer,',
'       l.holder_mobile,',
'       l.site_name,',
'       l.location_status_label,',
'       l.badge_class,',
'       TO_CHAR(l.check_in_datetime,  ''DD-MON HH24:MI'') AS check_in_disp,',
'       TO_CHAR(l.check_out_datetime, ''DD-MON HH24:MI'') AS check_out_disp,',
'       l.latitude,',
'       l.longitude,',
'       CASE WHEN apex_authorization.is_authorized(''Can Verify ATW'') THEN',
'           apex_page.get_url(p_page        => 38,',
'                             p_clear_cache => ''38'',',
'                             p_items       => ''P38_ATW_ID'',',
'                             p_values      => l.atw_id)',
'       END AS atw_url,',
'       ptw_pro.ptw_atw_action_btns(l.atw_id, ''Y'') AS actions_html',
'FROM   ptw_pro.ptw_lv_atw_locations_v l',
'WHERE  l.location_status = ''CHECKED_OUT''      -- change per layer',
'AND    l.latitude IS NOT NULL',
'AND    l.atw_id IN (SELECT column_value',
'                    FROM   TABLE(ptw_pro.ptw_region_pks(''atw_list'', ''ATW_ID'')))'))
,p_use_vector_tiles=>false
,p_has_spatial_index=>false
,p_pk_column=>'ATW_ID'
,p_geometry_column_data_type=>'LONLAT_COLUMNS'
,p_longitude_column=>'LONGITUDE'
,p_latitude_column=>'LATITUDE'
,p_stroke_color=>'#ffffff'
,p_stroke_width_subst=>'1.5'
,p_fill_color=>'#6c757d'
,p_fill_opacity_subst=>'1'
,p_point_display_type=>'SVG'
,p_point_svg_shape=>'Pin Circle'
,p_point_svg_shape_scale=>'1.6'
,p_feature_clustering=>false
,p_tooltip_adv_formatting=>true
,p_tooltip_html_expr=>'&HOLDER_NAME. - &LOCATION_STATUS_LABEL.'
,p_info_window_adv_formatting=>true
,p_info_window_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="atw-pop">',
'  <span class="ptw-badge &BADGE_CLASS.">&LOCATION_STATUS_LABEL.</span>',
'  <div class="atw-pop__name">&HOLDER_NAME.</div>',
unistr('  <div class="atw-pop__sub">&HOLDER_EMPLOYER.{if HOLDER_MOBILE/} \00B7 <a class="atw-pop__tel" href="tel:&HOLDER_MOBILE.">&HOLDER_MOBILE.</a>{endif/}</div>'),
'  <dl class="atw-pop__dl">',
'    <dt>Site</dt>        <dd>&SITE_NAME.</dd>',
'    <dt>Checked in</dt>  <dd>&CHECK_IN_DISP.</dd>',
'    <dt>Checked out</dt> <dd>{if CHECK_OUT_DISP/}&CHECK_OUT_DISP.{else/}Not checked out{endif/}</dd>',
'  </dl>',
'  <div class="atw-pop__actions">',
'    {if ATW_URL/}<a class="t-Button t-Button--small js-popup" data-title="ATW pass" href="&ATW_URL.">View ATW</a>{endif/}',
'    &ACTIONS_HTML!RAW.',
'  </div>',
'</div>'))
,p_legend_adv_formatting=>false
,p_allow_hide=>true
,p_updated_on=>wwv_flow_imp.dz('20261129222821Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_map_region_layer(
 p_id=>wwv_flow_imp.id(78045409854033722)
,p_map_region_id=>wwv_flow_imp.id(78045358770033721)
,p_name=>'Did not check out'
,p_static_id=>'did-not-check-out'
,p_layer_type=>'POINT'
,p_display_sequence=>10
,p_location=>'LOCAL'
,p_query_type=>'SQL'
,p_layer_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT l.atw_id,',
'       l.holder_name,',
'       l.holder_employer,',
'       l.holder_mobile,',
'       l.site_name,',
'       l.location_status_label,',
'       l.badge_class,',
'       TO_CHAR(l.check_in_datetime,  ''DD-MON HH24:MI'') AS check_in_disp,',
'       TO_CHAR(l.check_out_datetime, ''DD-MON HH24:MI'') AS check_out_disp,',
'       l.latitude,',
'       l.longitude,',
'       CASE WHEN apex_authorization.is_authorized(''Can Verify ATW'') THEN',
'           apex_page.get_url(p_page        => 38,',
'                             p_clear_cache => ''38'',',
'                             p_items       => ''P38_ATW_ID'',',
'                             p_values      => l.atw_id)',
'       END AS atw_url,',
'       ptw_pro.ptw_atw_action_btns(l.atw_id, ''Y'') AS actions_html',
'FROM   ptw_pro.ptw_lv_atw_locations_v l',
'WHERE  l.location_status = ''NOT_CHECKED_OUT''      -- change per layer',
'AND    l.latitude IS NOT NULL',
'AND    l.atw_id IN (SELECT column_value',
'                    FROM   TABLE(ptw_pro.ptw_region_pks(''atw_list'', ''ATW_ID'')))'))
,p_use_vector_tiles=>false
,p_has_spatial_index=>false
,p_pk_column=>'ATW_ID'
,p_geometry_column_data_type=>'LONLAT_COLUMNS'
,p_longitude_column=>'LONGITUDE'
,p_latitude_column=>'LATITUDE'
,p_stroke_color=>'#ffffff'
,p_stroke_width_subst=>'1.5'
,p_fill_color=>'#dc3545'
,p_fill_opacity_subst=>'1'
,p_point_display_type=>'SVG'
,p_point_svg_shape=>'Pin Circle'
,p_point_svg_shape_scale=>'1.6'
,p_feature_clustering=>false
,p_tooltip_adv_formatting=>true
,p_tooltip_html_expr=>'&HOLDER_NAME. - &LOCATION_STATUS_LABEL.'
,p_info_window_adv_formatting=>true
,p_info_window_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="atw-pop">',
'  <span class="ptw-badge &BADGE_CLASS.">&LOCATION_STATUS_LABEL.</span>',
'  <div class="atw-pop__name">&HOLDER_NAME.</div>',
unistr('  <div class="atw-pop__sub">&HOLDER_EMPLOYER.{if HOLDER_MOBILE/} \00B7 <a class="atw-pop__tel" href="tel:&HOLDER_MOBILE.">&HOLDER_MOBILE.</a>{endif/}</div>'),
'  <dl class="atw-pop__dl">',
'    <dt>Site</dt>        <dd>&SITE_NAME.</dd>',
'    <dt>Checked in</dt>  <dd>&CHECK_IN_DISP.</dd>',
'    <dt>Checked out</dt> <dd>{if CHECK_OUT_DISP/}&CHECK_OUT_DISP.{else/}Not checked out{endif/}</dd>',
'  </dl>',
'  <div class="atw-pop__actions">',
'    {if ATW_URL/}<a class="t-Button t-Button--small js-popup" data-title="ATW pass" href="&ATW_URL.">View ATW</a>{endif/}',
'    &ACTIONS_HTML!RAW.',
'  </div>',
'</div>'))
,p_legend_adv_formatting=>false
,p_allow_hide=>true
,p_updated_on=>wwv_flow_imp.dz('20261129222821Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_map_region_layer(
 p_id=>wwv_flow_imp.id(78045503738033723)
,p_map_region_id=>wwv_flow_imp.id(78045358770033721)
,p_name=>'On site now'
,p_static_id=>'on-site-now'
,p_layer_type=>'POINT'
,p_display_sequence=>20
,p_location=>'LOCAL'
,p_query_type=>'SQL'
,p_layer_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT l.atw_id,',
'       l.holder_name,',
'       l.holder_employer,',
'       l.holder_mobile,',
'       l.site_name,',
'       l.location_status_label,',
'       l.badge_class,',
'       TO_CHAR(l.check_in_datetime,  ''DD-MON HH24:MI'') AS check_in_disp,',
'       TO_CHAR(l.check_out_datetime, ''DD-MON HH24:MI'') AS check_out_disp,',
'       l.latitude,',
'       l.longitude,',
'       CASE WHEN apex_authorization.is_authorized(''Can Verify ATW'') THEN',
'           apex_page.get_url(p_page        => 38,',
'                             p_clear_cache => ''38'',',
'                             p_items       => ''P38_ATW_ID'',',
'                             p_values      => l.atw_id)',
'       END AS atw_url,',
'       ptw_pro.ptw_atw_action_btns(l.atw_id, ''Y'') AS actions_html',
'FROM   ptw_pro.ptw_lv_atw_locations_v l',
'WHERE  l.location_status = ''ON_SITE''      -- change per layer',
'AND    l.latitude IS NOT NULL',
'AND    l.atw_id IN (SELECT column_value',
'                    FROM   TABLE(ptw_pro.ptw_region_pks(''atw_list'', ''ATW_ID'')))'))
,p_use_vector_tiles=>false
,p_has_spatial_index=>false
,p_pk_column=>'ATW_ID'
,p_geometry_column_data_type=>'LONLAT_COLUMNS'
,p_longitude_column=>'LONGITUDE'
,p_latitude_column=>'LATITUDE'
,p_stroke_color=>'#ffffff'
,p_stroke_width_subst=>'1.5'
,p_fill_color=>'#28a745'
,p_fill_opacity_subst=>'1'
,p_point_display_type=>'SVG'
,p_point_svg_shape=>'Pin Circle'
,p_point_svg_shape_scale=>'1.6'
,p_feature_clustering=>false
,p_tooltip_adv_formatting=>true
,p_tooltip_html_expr=>'&HOLDER_NAME. - &LOCATION_STATUS_LABEL.'
,p_info_window_adv_formatting=>true
,p_info_window_html_expr=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<div class="atw-pop">',
'  <span class="ptw-badge &BADGE_CLASS.">&LOCATION_STATUS_LABEL.</span>',
'  <div class="atw-pop__name">&HOLDER_NAME.</div>',
unistr('  <div class="atw-pop__sub">&HOLDER_EMPLOYER.{if HOLDER_MOBILE/} \00B7 <a class="atw-pop__tel" href="tel:&HOLDER_MOBILE.">&HOLDER_MOBILE.</a>{endif/}</div>'),
'  <dl class="atw-pop__dl">',
'    <dt>Site</dt>        <dd>&SITE_NAME.</dd>',
'    <dt>Checked in</dt>  <dd>&CHECK_IN_DISP.</dd>',
'    <dt>Checked out</dt> <dd>{if CHECK_OUT_DISP/}&CHECK_OUT_DISP.{else/}Not checked out{endif/}</dd>',
'  </dl>',
'  <div class="atw-pop__actions">',
'    {if ATW_URL/}<a class="t-Button t-Button--small js-popup" data-title="ATW pass" href="&ATW_URL.">View ATW</a>{endif/}',
'    &ACTIONS_HTML!RAW.',
'  </div>',
'</div>'))
,p_legend_adv_formatting=>false
,p_allow_hide=>true
,p_updated_on=>wwv_flow_imp.dz('20261129222821Z')
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(78044209547033710)
,p_plug_name=>'Button Bar'
,p_static_id=>'button-bar'
,p_region_template_options=>'#DEFAULT#:t-ButtonRegion--noPadding:t-ButtonRegion--noUI'
,p_plug_template=>2126429139436695430
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source=>'<div id="active_facets"></div>'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261128164853Z')
,p_updated_on=>wwv_flow_imp.dz('20261128164854Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(78044458240033712)
,p_plug_name=>'Search'
,p_static_id=>'search'
,p_region_template_options=>'#DEFAULT#:t-Region--noPadding:t-Region--hideHeader js-addHiddenHeadingRoleDesc:t-Region--scrollBody'
,p_plug_template=>4072358936313175081
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_02'
,p_plug_item_display_point=>'ABOVE'
,p_location=>null
,p_plug_source_type=>'NATIVE_FACETED_SEARCH'
,p_filtered_region_id=>wwv_flow_imp.id(57455938438967835)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'batch_facet_search', 'N',
  'compact_numbers_threshold', '10000',
  'current_facets_selector', '#active_facets',
  'display_chart_for_top_n_values', '10',
  'show_charts', 'Y',
  'show_current_facets', 'E',
  'show_total_row_count', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261128164853Z')
,p_updated_on=>wwv_flow_imp.dz('20261128181222Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78046841864033736)
,p_name=>'P52_CHECK_IN_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>32
,p_item_plug_id=>wwv_flow_imp.id(78044458240033712)
,p_prompt=>'Checked In'
,p_format_mask=>'DD-MON-YYYY'
,p_source=>'CHECK_IN_DATE'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_RANGE'
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'manual_entry', 'N',
  'select_multiple', 'N')).to_clob
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>false
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>false
,p_created_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_on=>wwv_flow_imp.dz('20261129102218Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78046912468033737)
,p_name=>'P52_CHECK_OUT_DATE'
,p_source_data_type=>'DATE'
,p_item_sequence=>42
,p_item_plug_id=>wwv_flow_imp.id(78044458240033712)
,p_prompt=>'Checked Out'
,p_format_mask=>'DD-MON-YYYY'
,p_source=>'CHECK_OUT_DATE'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_RANGE'
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'manual_entry', 'N',
  'select_multiple', 'N')).to_clob
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_chart=>false
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>false
,p_created_on=>wwv_flow_imp.dz('20261129102107Z')
,p_updated_on=>wwv_flow_imp.dz('20261129102218Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78045155601033719)
,p_name=>'P52_HAS_LOCATION'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>92
,p_item_plug_id=>wwv_flow_imp.id(78044458240033712)
,p_prompt=>'On map'
,p_source=>'HAS_LOCATION'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>'STATIC:Yes;Yes,No;No'
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>false
,p_created_on=>wwv_flow_imp.dz('20261128164854Z')
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78044860880033716)
,p_name=>'P52_HOLDER_EMPLOYER'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>62
,p_item_plug_id=>wwv_flow_imp.id(78044458240033712)
,p_prompt=>'Employer'
,p_source=>'HOLDER_EMPLOYER'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov_sort_direction=>'ASC'
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>false
,p_created_on=>wwv_flow_imp.dz('20261128164854Z')
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78044982237033717)
,p_name=>'P52_HOLDER_NAME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>72
,p_item_plug_id=>wwv_flow_imp.id(78044458240033712)
,p_prompt=>'Person'
,p_source=>'HOLDER_NAME'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov_sort_direction=>'ASC'
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>false
,p_created_on=>wwv_flow_imp.dz('20261128164854Z')
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78045096724033718)
,p_name=>'P52_ISSUER_NAME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>82
,p_item_plug_id=>wwv_flow_imp.id(78044458240033712)
,p_prompt=>'Issued By'
,p_source=>'ISSUER_NAME'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov_sort_direction=>'ASC'
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>false
,p_created_on=>wwv_flow_imp.dz('20261128164854Z')
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78044503601033713)
,p_name=>'P52_LOCATION_STATUS'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(78044458240033712)
,p_prompt=>'Status'
,p_source=>'LOCATION_STATUS'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov=>'STATIC2:Did not check out;NOT_CHECKED_OUT,On site now;ON_SITE,Checked out;CHECKED_OUT'
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>false
,p_created_on=>wwv_flow_imp.dz('20261128164854Z')
,p_updated_on=>wwv_flow_imp.dz('20261128181514Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78044601215033714)
,p_name=>'P52_SEARCH'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(78044458240033712)
,p_prompt=>'Search'
,p_source=>'ATW_NUMBER,HOLDER_NAME,HOLDER_EMPLOYER,SITE_NAME,WORK_DESCRIPTION,PERMIT_NUMBERS'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_SEARCH'
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'input_field', 'FACET',
  'search_type', 'ROW')).to_clob
,p_fc_show_chart=>false
,p_created_on=>wwv_flow_imp.dz('20261128164854Z')
,p_updated_on=>wwv_flow_imp.dz('20261128164854Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78044745008033715)
,p_name=>'P52_SITE_NAME'
,p_source_data_type=>'VARCHAR2'
,p_item_sequence=>52
,p_item_plug_id=>wwv_flow_imp.id(78044458240033712)
,p_prompt=>'Site'
,p_source=>'SITE_NAME'
,p_source_type=>'FACET_COLUMN'
,p_display_as=>'NATIVE_CHECKBOX'
,p_lov_sort_direction=>'ASC'
,p_item_template_options=>'#DEFAULT#'
,p_fc_show_label=>true
,p_fc_collapsible=>false
,p_fc_compute_counts=>true
,p_fc_show_counts=>true
,p_fc_zero_count_entries=>'H'
,p_fc_show_more_count=>7
,p_fc_filter_values=>false
,p_fc_sort_by_top_counts=>true
,p_fc_show_selected_first=>false
,p_fc_show_chart=>true
,p_fc_initial_chart=>false
,p_fc_actions_filter=>true
,p_fc_display_as=>'INLINE'
,p_fc_exclude_allowed=>false
,p_created_on=>wwv_flow_imp.dz('20261128164854Z')
,p_updated_on=>wwv_flow_imp.dz('20261129102107Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(78044362272033711)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(78044209547033710)
,p_button_name=>'RESET'
,p_static_id=>'reset'
,p_button_action=>'REDIRECT_PAGE'
,p_button_template_options=>'#DEFAULT#:t-Button--iconLeft'
,p_button_template_id=>2082829544945815391
,p_button_image_alt=>'Reset'
,p_button_position=>'NEXT'
,p_button_redirect_url=>'f?p=&APP_ID.:52:&SESSION.::&DEBUG.:RR,52::'
,p_warn_on_unsaved_changes=>null
,p_icon_css_classes=>'fa-undo'
,p_created_on=>wwv_flow_imp.dz('20261128164854Z')
,p_updated_on=>wwv_flow_imp.dz('20261128164854Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(78045968334033727)
,p_name=>'P52_VIEW'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(78044209547033710)
,p_item_display_point=>'NEXT'
,p_item_default=>'MAP'
,p_prompt=>'View'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_RADIOGROUP'
,p_lov=>'STATIC2:Map;MAP,List;LIST'
,p_field_template=>2040785906935475274
,p_item_template_options=>'#DEFAULT#:t-Form-fieldContainer--radioButtonGroup'
,p_is_persistent=>'N'
,p_lov_display_extra=>'NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_of_columns', '2',
  'page_action_on_selection', 'NONE')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261128173259Z')
,p_updated_on=>wwv_flow_imp.dz('20261128180746Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(78045705256033725)
,p_name=>'Refresh map after list'
,p_static_id=>'refresh-map-after-list'
,p_event_sequence=>10
,p_triggering_element_type=>'REGION'
,p_triggering_region_id=>wwv_flow_imp.id(57455938438967835)
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'apexafterrefresh'
,p_created_on=>wwv_flow_imp.dz('20261128172807Z')
,p_updated_on=>wwv_flow_imp.dz('20261128172807Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(78045837941033726)
,p_event_id=>wwv_flow_imp.id(78045705256033725)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'N'
,p_static_id=>'native-refresh'
,p_action=>'NATIVE_REFRESH'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(78045240803033720)
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'maintain_pagination', 'N')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261128172807Z')
,p_updated_on=>wwv_flow_imp.dz('20261128172807Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_da_event(
 p_id=>wwv_flow_imp.id(78046083608033728)
,p_name=>'Switch view'
,p_static_id=>'switch-view'
,p_event_sequence=>20
,p_triggering_element_type=>'ITEM'
,p_triggering_element=>'P52_VIEW'
,p_condition_element=>'P52_VIEW'
,p_triggering_condition_type=>'EQUALS'
,p_triggering_expression=>'MAP'
,p_bind_type=>'bind'
,p_execution_type=>'IMMEDIATE'
,p_bind_event_type=>'change'
,p_created_on=>wwv_flow_imp.dz('20261128173858Z')
,p_updated_on=>wwv_flow_imp.dz('20261129102832Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(78046202831033730)
,p_event_id=>wwv_flow_imp.id(78046083608033728)
,p_event_result=>'TRUE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(57455938438967835)
,p_created_on=>wwv_flow_imp.dz('20261128173858Z')
,p_updated_on=>wwv_flow_imp.dz('20261128173858Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(78046402170033732)
,p_event_id=>wwv_flow_imp.id(78046083608033728)
,p_event_result=>'FALSE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-hide_1'
,p_action=>'NATIVE_HIDE'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(78045240803033720)
,p_created_on=>wwv_flow_imp.dz('20261128173858Z')
,p_updated_on=>wwv_flow_imp.dz('20261128173858Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(78046386426033731)
,p_event_id=>wwv_flow_imp.id(78046083608033728)
,p_event_result=>'TRUE'
,p_action_sequence=>30
,p_execute_on_page_init=>'N'
,p_static_id=>'native-javascript-code'
,p_action=>'NATIVE_JAVASCRIPT_CODE'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'js_code', wwv_flow_string.join(wwv_flow_t_varchar2(
    '// Map shown again: re-size it to fill the window',
    'atwFitMap();')))).to_clob
,p_created_on=>wwv_flow_imp.dz('20261128173858Z')
,p_updated_on=>wwv_flow_imp.dz('20261129102832Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(78046106634033729)
,p_event_id=>wwv_flow_imp.id(78046083608033728)
,p_event_result=>'TRUE'
,p_action_sequence=>10
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(78045240803033720)
,p_created_on=>wwv_flow_imp.dz('20261128173858Z')
,p_updated_on=>wwv_flow_imp.dz('20261128173858Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp_page.create_page_da_action(
 p_id=>wwv_flow_imp.id(78046585184033733)
,p_event_id=>wwv_flow_imp.id(78046083608033728)
,p_event_result=>'FALSE'
,p_action_sequence=>20
,p_execute_on_page_init=>'Y'
,p_static_id=>'native-show_1'
,p_action=>'NATIVE_SHOW'
,p_affected_elements_type=>'REGION'
,p_affected_region_id=>wwv_flow_imp.id(57455938438967835)
,p_created_on=>wwv_flow_imp.dz('20261128173858Z')
,p_updated_on=>wwv_flow_imp.dz('20261128173858Z')
,p_created_by=>'PTW_PRO'
,p_updated_by=>'PTW_PRO'
);
wwv_flow_imp.component_end;
end;
/
