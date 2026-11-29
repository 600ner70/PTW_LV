prompt --application/shared_components/navigation/lists/navigation_menu
begin
--   Manifest
--     LIST: Navigation Menu
--   Manifest End
wwv_flow_imp.component_begin (
 p_version_yyyy_mm_dd=>'2026.03.30'
,p_release=>'26.1.6'
,p_default_workspace_id=>11608532912323752
,p_default_application_id=>105
,p_default_id_offset=>0
,p_default_owner=>'PTW_PRO'
);
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(26415021693144587)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:uQj3K7YoJVOfKMOLsZ4CIuLXpKgaswCgK6nUDxntBe0'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(31589599630638717)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Admin'
,p_static_id=>'admin'
,p_list_item_icon=>'fa-wrench'
,p_security_scheme=>wwv_flow_imp.id(26419849891144614)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(78043036884016234)
,p_list_item_display_sequence=>105
,p_list_item_link_text=>'ATW Locations'
,p_static_id=>'atw-locations'
,p_list_item_link_target=>'f?p=&APP_ID.:52:&SESSION.::&DEBUG.:52:::'
,p_list_item_icon=>'fa-map-marker'
,p_parent_list_item_id=>wwv_flow_imp.id(49781486325693551)
,p_security_scheme=>wwv_flow_imp.id(26419849891144614)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(57378422954867290)
,p_list_item_display_sequence=>13
,p_list_item_link_text=>'ATW Register'
,p_static_id=>'atw-register'
,p_list_item_link_target=>'f?p=&APP_ID.:35:&SESSION.::&DEBUG.:35:::'
,p_list_item_icon=>'fa-address-card-o'
,p_security_scheme=>wwv_flow_imp.id(57338469143019020)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(27361031445194435)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Authorisation & Acceptance'
,p_static_id=>'authorisation-acceptance'
,p_list_item_link_target=>'f?p=&APP_ID.:5:&SESSION.::&DEBUG.:5:P5_PERMIT_ID:&G_ACTIVE_PERMIT_ID.:'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(26419849891144614)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'5'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(52413161183145953)
,p_list_item_display_sequence=>111
,p_list_item_link_text=>'Companies'
,p_static_id=>'companies'
,p_list_item_link_target=>'f?p=&APP_ID.:21:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-industry'
,p_parent_list_item_id=>wwv_flow_imp.id(52452098132289180)
,p_security_scheme=>wwv_flow_imp.id(52412848522131878)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'21'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26974860499788106)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Control Measures & PPE'
,p_static_id=>'control-measures-ppe'
,p_list_item_link_target=>'f?p=&APP_ID.:3:&SESSION.::&DEBUG.:3:P3_PERMIT_ID:&G_ACTIVE_PERMIT_ID.:'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(26419849891144614)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'3'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(43988616465610196)
,p_list_item_display_sequence=>15
,p_list_item_link_text=>'Dynamic Risk Assessments'
,p_static_id=>'dynamic-risk-assessments'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-shield'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'11'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(27024968468033618)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Equipment Isolation'
,p_static_id=>'equipment-isolation'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&SESSION.::&DEBUG.:4:P4_PERMIT_ID:&G_ACTIVE_PERMIT_ID.:'
,p_list_item_icon=>'fa-file-o'
,p_list_item_disp_cond_type=>'EXPRESSION'
,p_list_item_disp_condition=>wwv_flow_string.join(wwv_flow_t_varchar2(
'EXISTS (',
'         SELECT 1',
'         FROM   ptw_pro.ptw_lv_permits p',
'         JOIN   ptw_pro.ptw_types t       ON t.ptw_type = p.ptw_type',
'         JOIN   ptw_pro.ptw_type_sections ts ON ts.type_id = t.type_id',
'         WHERE  p.permit_id     = :G_ACTIVE_PERMIT_ID',
'         AND    ts.section_code = ''EQUIPMENT_ISOLATION''',
')'))
,p_list_item_disp_condition2=>'SQL'
,p_security_scheme=>wwv_flow_imp.id(26419849891144614)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'4'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26426875280144645)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&SESSION.::&DEBUG.:2,3,4,5,6,7:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(52453203231436871)
,p_list_item_display_sequence=>131
,p_list_item_link_text=>'Master Permit Types'
,p_static_id=>'master-permit-types'
,p_list_item_link_target=>'f?p=&APP_ID.:22:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-keyboard-o'
,p_parent_list_item_id=>wwv_flow_imp.id(52452098132289180)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'22'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(57378189451861545)
,p_list_item_display_sequence=>12
,p_list_item_link_text=>'My Authority to Work'
,p_static_id=>'my-authority-to-work'
,p_list_item_link_target=>'f?p=&APP_ID.:34:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-id-card-o'
,p_security_scheme=>wwv_flow_imp.id(57339334556030684)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(50549056600996657)
,p_list_item_display_sequence=>101
,p_list_item_link_text=>'Permit Analytics'
,p_static_id=>'permit-analytics'
,p_list_item_link_target=>'f?p=&APP_ID.:51:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-pie-chart'
,p_parent_list_item_id=>wwv_flow_imp.id(49781486325693551)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'51'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(49754023365978431)
,p_list_item_display_sequence=>91
,p_list_item_link_text=>'Permit Search'
,p_static_id=>'permit-search'
,p_list_item_link_target=>'f?p=&APP_ID.:50:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-area-chart'
,p_parent_list_item_id=>wwv_flow_imp.id(49781486325693551)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'50'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(52472331257340516)
,p_list_item_display_sequence=>141
,p_list_item_link_text=>'Permit Types'
,p_static_id=>'permit-types'
,p_list_item_link_target=>'f?p=&APP_ID.:23:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-keyboard-o'
,p_parent_list_item_id=>wwv_flow_imp.id(31589599630638717)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'23'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(49781486325693551)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Reports'
,p_static_id=>'reports'
,p_list_item_icon=>'fa-table-search'
,p_security_scheme=>wwv_flow_imp.id(26419849891144614)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(52956337049658654)
,p_list_item_display_sequence=>151
,p_list_item_link_text=>'Set Active Company'
,p_static_id=>'set-active-company'
,p_list_item_link_target=>'f?p=&APP_ID.:28:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-eye'
,p_parent_list_item_id=>wwv_flow_imp.id(52452098132289180)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'28'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(8989265747419482)
,p_list_item_display_sequence=>171
,p_list_item_link_text=>'Site Management'
,p_static_id=>'site-management'
,p_list_item_link_target=>'f?p=&APP_ID.:31:&SESSION.::&DEBUG.::::'
,p_list_item_icon=>'fa-industry'
,p_parent_list_item_id=>wwv_flow_imp.id(31589599630638717)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'31'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(26755508969320362)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Site & Work Details'
,p_static_id=>'site-work-details'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&SESSION.::&DEBUG.:2:P2_PERMIT_ID:&G_ACTIVE_PERMIT_ID.:'
,p_list_item_icon=>'fa-file-o'
,p_security_scheme=>wwv_flow_imp.id(26419849891144614)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'2'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(52452098132289180)
,p_list_item_display_sequence=>121
,p_list_item_link_text=>'Super User Admin'
,p_static_id=>'super-user-admin'
,p_list_item_icon=>'fa-gear'
,p_security_scheme=>wwv_flow_imp.id(52412848522131878)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(53152848466417874)
,p_list_item_display_sequence=>161
,p_list_item_link_text=>'Team Administration'
,p_static_id=>'team-administration'
,p_list_item_link_target=>'f?p=&APP_ID.:27:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-users-alt'
,p_parent_list_item_id=>wwv_flow_imp.id(31589599630638717)
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'27'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(31590083559628236)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'User Maintenance'
,p_static_id=>'user-maintenance'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&SESSION.::&DEBUG.:8:::'
,p_list_item_icon=>'fa-user-wrench'
,p_parent_list_item_id=>wwv_flow_imp.id(31589599630638717)
,p_security_scheme=>wwv_flow_imp.id(26419849891144614)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(57378751934873974)
,p_list_item_display_sequence=>14
,p_list_item_link_text=>'Verify ATW'
,p_static_id=>'verify-atw'
,p_list_item_link_target=>'f?p=&APP_ID.:37:&SESSION.::&DEBUG.:37:::'
,p_list_item_icon=>'fa-qrcode'
,p_security_scheme=>wwv_flow_imp.id(57338820634024934)
,p_list_item_current_type=>'TARGET_PAGE'
);
wwv_flow_imp.component_end;
end;
/
