
--dr_f("AoA_angle_degrees", "sim/flightmodel2/misc/AoA_angle_degrees")
--dr_f("indicated_airspeed", "sim/flightmodel/position/indicated_airspeed")  ?????????????
dr_f("airspeed_kts_pilot", "sim/cockpit2/gauges/indicators/airspeed_kts_pilot")
dr_f("airspeed_kts_copilot", "sim/cockpit2/gauges/indicators/airspeed_kts_copilot")
dr_f("true_airspeed_kts_pilot", "sim/cockpit2/gauges/indicators/true_airspeed_kts_pilot")
dr_i("nav1_type", "sim/cockpit2/radios/indicators/nav1_type")   -- Type of navaid that's currently tuned in and being received - nav1
dr_i("nav2_type", "sim/cockpit2/radios/indicators/nav2_type")
dr_i("HSI_source_select_pilot", "sim/cockpit2/radios/actuators/HSI_source_select_pilot") --HSI source to display: 0 for Nav1, 1 for Nav2, 2 for GPS.
dr_i("HSI_source_select_copilot", "sim/cockpit2/radios/actuators/HSI_source_select_copilot")
dr_f("hsi_hdef_dots_pilot", "sim/cockpit2/radios/indicators/hsi_hdef_dots_pilot")   -- horizontal (literal) signal
dr_f("hsi_hdef_dots_copilot", "sim/cockpit2/radios/indicators/hsi_hdef_dots_copilot") 
dr_f("hsi_vdef_dots_pilot", "sim/cockpit2/radios/indicators/hsi_vdef_dots_pilot")  -- vertical signal
dr_f("hsi_vdef_dots_copilot", "sim/cockpit2/radios/indicators/hsi_vdef_dots_copilot")  -- vertical signal

dr_f("heading_dial_deg_mag_pilot", "sim/cockpit2/autopilot/heading_dial_deg_mag_pilot")
dr_f("heading_dial_deg_mag_copilot", "sim/cockpit2/autopilot/heading_dial_deg_mag_copilot")--HDG needle and set knob
dr_f("hsi_obs_deg_mag_pilot", "sim/cockpit2/radios/actuators/hsi_obs_deg_mag_pilot")  -- OBS needle
dr_f("hsi_obs_deg_mag_copilot", "sim/cockpit2/radios/actuators/hsi_obs_deg_mag_copilot")
dr_i("hsi_display_vertical_pilot", "sim/cockpit2/radios/indicators/hsi_display_vertical_pilot")         --|
dr_i("hsi_display_vertical_copilot", "sim/cockpit2/radios/indicators/hsi_display_vertical_copilot")     --| nav/gs flags of NKP
dr_i("hsi_display_horizontal_pilot", "sim/cockpit2/radios/indicators/hsi_display_horizontal_pilot")     --|  
dr_i("hsi_display_horizontal_copilot", "sim/cockpit2/radios/indicators/hsi_display_horizontal_copilot") --|

--Cdr_i("ap_zkspvor_mode", "cust/t134/instruments/ap_zkspvor_mode")

Cdref("ind_airspeed_kph_pil", "cust/t134/instruments/ind_airspeed_kph_pil")
Cdref("ind_airspeed_kph_copil", "cust/t134/instruments/ind_airspeed_kph_copil")
--Cdr_i("cup_uvid_tog", "cust/t134/instruments/cup_uvid_tog")
------------------ NKP 4 ---------------------
Cdr_i("nav1_reseive", "cust/t134/instruments/nav1_reseive") -- nav type reseiving by nav1 - VOR or ILS (0/1)
Cdr_i("nav2_reseive", "cust/t134/instruments/nav2_reseive") -- nav type reseiving by nav2 - VOR or ILS
Cdref("vert_needle_pilot", "cust/t134/instruments/vert_needle_pilot") -- vertical needle
Cdref("vert_needle_copilot", "cust/t134/instruments/vert_needle_copilot")
Cdref("literal_needle_pilot", "cust/t134/instruments/literal_needle_pilot") -- horizon needle
Cdref("literal_needle_copilot", "cust/t134/instruments/literal_needle_copilot")
Cdref("nkp_needle", "cust/t134/instruments/nkp_needle")
Cdref("nkp_needle_copilot", "cust/t134/instruments/nkp_needle_copilot")

                         ------ PP -------
Cdref("pp_vert_director_pilot", "cust/t134/instruments/pp_vert_director_pilot")
Cdref("pp_vert_director_copilot", "cust/t134/instruments/pp_vert_director_copilot")
Cdref("pp_hor_director_pilot", "cust/t134/instruments/pp_hor_director_pilot")
Cdref("pp_hor_director_copilot", "cust/t134/instruments/pp_hor_director_copilot")
Cdref("pp_vert_mark_pilot", "cust/t134/instruments/pp_vert_mark_pilot")
Cdref("pp_vert_mark_copilot", "cust/t134/instruments/pp_vert_mark_copilot")
dr_f("flight_director_pitch_deg", "sim/cockpit2/autopilot/flight_director_pitch_deg")
dr_f("flight_director_roll_deg", "sim/cockpit2/autopilot/flight_director_roll_deg")
Cdref("pp_vert_dir_command", "cust/t134/instruments/pp_vert_dir_command")
Cdref("pp_hor_dir_command", "cust/t134/instruments/pp_hor_dir_command")

--dr_i("override_flightdir_ptch", "sim/operation/override/override_flightdir_ptch")
--dr_i("override_flightdir_roll", "sim/operation/override/override_flightdir_roll")

dr_i("marker_audio_working", "sim/cockpit/radios/marker_audio_working")
dr_i("rel_marker", "sim/operation/failures/rel_marker")
            ------------------ PU course-MP  ---------------------------
Cdr_i("route_land_selector", "cust/t134/instruments/route_land_selector")
Cdr_i("ils_SP50_selector", "cust/t134/instruments/ils_SP50_selector")
Cdr_i("vor_ils_sp50_selector", "cust/t134/instruments/vor_ils_sp50_selector")
Cdr_i("g_1_lamp", "cust/t134/instruments/g_1_lamp")
Cdr_i("g_2_lamp", "cust/t134/instruments/g_2_lamp")
Cdr_i("k_1_lamp", "cust/t134/instruments/k_1_lamp")
Cdr_i("k_2_lamp", "cust/t134/instruments/k_2_lamp")
				--------- Kurs MP -------------
Cdr_i("kurs_mp_1_sw", "cust/t134/instruments/kurs_mp_1_sw")
Cdr_i("kurs_mp_2_sw", "cust/t134/instruments/kurs_mp_2_sw")
--dr_i("nav1_power", "sim/cockpit2/radios/actuators/nav1_power") -- in systems.lua
--dr_i("nav2_power", "sim/cockpit2/radios/actuators/nav2_power") -- in systems.lua
                 --------- nav1 ------------
Cdr_i("obs_hundred", "cust/t134/instruments/obs_hundred") -- задатичик курса, сотни nav1
Cdr_i("obs_ten", "cust/t134/instruments/obs_ten")
Cdr_i("obs_int", "cust/t134/instruments/obs_int")
Cdr_i("from_to_flag_1", "cust/t134/instruments/from_to_flag_1")
Cdr_i("from_to_flag_2", "cust/t134/instruments/from_to_flag_2")
Cdr_i("from_to_sw_1", "cust/t134/instruments/from_to_sw_1")
Cdref("nav1_course", "cust/t134/instruments/nav1_course")
dr_i("nav1_fromto", "sim/cockpit/radios/nav1_fromto") -- Whether we are heading to - 1 or from - 2 (or over -?) our nav1 beacon
--[[dr_i("nav1_frequency_khz", "sim/cockpit2/radios/actuators/nav1_frequency_khz")
dr_i("nav1_frequency_Mhz", "sim/cockpit2/radios/actuators/nav1_frequency_Mhz")    --in AP.lua 
dr_i("nav2_frequency_khz", "sim/cockpit2/radios/actuators/nav2_frequency_khz")
dr_i("nav2_frequency_Mhz", "sim/cockpit2/radios/actuators/nav2_frequency_Mhz")--]]
                 -------- nav2 ------------
Cdr_i("obs_hundred_n2", "cust/t134/instruments/obs_hundred_n2") -- задатичик курса, сотни nav2
Cdr_i("obs_ten_n2", "cust/t134/instruments/obs_ten_n2")
Cdr_i("obs_int_n2", "cust/t134/instruments/obs_int_n2")
--Cdr_i("from_to_flag_1_n2", "cust/t134/instruments/from_to_flag_1_n2")
--Cdr_i("from_to_flag_2_n2", "cust/t134/instruments/from_to_flag_2_n2")
Cdr_i("from_to_sw_1_n2", "cust/t134/instruments/from_to_sw_1_n2")
Cdref("nav2_course", "cust/t134/instruments/nav2_course") 
dr_i("nav2_fromto", "sim/cockpit/radios/nav2_fromto") -- Whether we are heading to - 1 or from - 2 (or over -?) our nav2 beacon                

 			------------------- instruments ------------------
dr_f("mach_pilot", "sim/cockpit2/gauges/indicators/mach_pilot") -- mach number

                --------- ADF -----------
dr_i("adf1_left_frequency_hz", "sim/cockpit2/radios/actuators/adf1_left_frequency_hz")
dr_i("adf2_left_frequency_hz", "sim/cockpit2/radios/actuators/adf2_left_frequency_hz")
dr_i("adf1_right_frequency_hz", "sim/cockpit2/radios/actuators/adf1_right_frequency_hz")
dr_i("adf2_right_frequency_hz", "sim/cockpit2/radios/actuators/adf2_right_frequency_hz")
dr_i("adf1_right_is_selected", "sim/cockpit2/radios/actuators/adf1_right_is_selected") --1 if right adf 1 radio is selected, 0 if left is selected
dr_i("adf2_right_is_selected", "sim/cockpit2/radios/actuators/adf2_right_is_selected") --1 if right adf 1 radio is selected, 0 if left is selected
--dr_i("adf1_power", "sim/cockpit2/radios/actuators/adf1_power") -- in systems.lua
--dr_i("adf2_power", "sim/cockpit2/radios/actuators/adf2_power") -- in systems.lua
dr_i_arr_get("adf1_type", "sim/cockpit/radios/nav_type", 3) -- 0 - none, 2 - NDB
dr_i_arr_get("adf2_type", "sim/cockpit/radios/nav_type", 4) -- 0 - none, 2 - NDB
--[[Cdr_i("adf_1_pwr", "cust/t134/instruments/adf_1_pwr") -- AZS
Cdr_i("adf_2_pwr", "cust/t134/instruments/adf_2_pwr")--]]   --TODO - it is in electro_syst 
Cdr_i("adf1_light", "cust/t134/instruments/adf1_light")
Cdr_i("adf2_light", "cust/t134/instruments/adf2_light")

------------------- ADF digits lights --------------------
                                                           --  R    G   B  brt  dist  cone      X     Y     Z   
createGlobalPropertyfa("cust134/lights/adf1_left_light",   {1, 0.77, 0.53,  8,  0.2, 0.65,   0.105, -0.8, 0.591})
createGlobalPropertyfa("cust134/lights/adf1_right_light",  {1, 0.77, 0.53,  8,  0.2, 0.65,   0.105, -0.8, 0.591})
dr_f_arr_get("adf1_left_light_brt", "cust134/lights/adf1_left_light", 4)
dr_f_arr_get("adf1_right_light_brt", "cust134/lights/adf1_right_light", 4)

createGlobalPropertyfa("cust134/lights/adf2_left_light",   {1, 0.77, 0.53,  8,  0.2, 0.65,   0.105, -0.8, 0.591})
createGlobalPropertyfa("cust134/lights/adf2_right_light",  {1, 0.77, 0.53,  8,  0.2, 0.65,   0.105, -0.8, 0.591})
dr_f_arr_get("adf2_left_light", "cust134/lights/adf2_left_light", 4)
dr_f_arr_get("adf2_right_light", "cust134/lights/adf2_right_light", 4)
-----------------------------------------------
Cdr_i("adf1_left_hundred", "cust/t134/instruments/adf1_left_hundred")
Cdr_i("adf1_left_tens", "cust/t134/instruments/adf1_left_tens")
Cdr_i("adf1_left_int", "cust/t134/instruments/adf1_left_int")
Cdr_i("adf1_right_hundred", "cust/t134/instruments/adf1_right_hundred")
Cdr_i("adf1_right_tens", "cust/t134/instruments/adf1_right_tens")
Cdr_i("adf1_right_int", "cust/t134/instruments/adf1_right_int")

Cdr_i("adf2_left_hundred", "cust/t134/instruments/adf2_left_hundred")
Cdr_i("adf2_left_tens", "cust/t134/instruments/adf2_left_tens")
Cdr_i("adf2_left_int", "cust/t134/instruments/adf2_left_int")
Cdr_i("adf2_right_hundred", "cust/t134/instruments/adf2_right_hundred")
Cdr_i("adf2_right_tens", "cust/t134/instruments/adf2_right_tens")
Cdr_i("adf2_right_int", "cust/t134/instruments/adf2_right_int")

Cdr_i("adf1_mode", "cust/t134/instruments/adf1_mode") -- 0 = off, 1 = comp., 2 = antenna/tone, 
Cdr_i("adf2_mode", "cust/t134/instruments/adf2_mode") -- 0 = off, 1 = comp., 2 = antenna/tone, 

Cdr_i("adf1_left_sel_tab", "cust/t134/instruments/adf1_left_sel_tab")
Cdr_i("adf1_right_sel_tab", "cust/t134/instruments/adf1_right_sel_tab")
Cdr_i("adf2_left_sel_tab", "cust/t134/instruments/adf2_left_sel_tab")
Cdr_i("adf2_right_sel_tab", "cust/t134/instruments/adf2_right_sel_tab")

---------- COM ----------
--dr_i("c1_freqM", "sim/cockpit2/radios/actuators/com1_frequency_Mhz")
--dr_i("c1_freqK", "sim/cockpit2/radios/actuators/com1_frequency_khz")
-------------------------

--------- gns430 --------
Cdr_i("gns_page_up_dn", "cust/t134/instruments/gns_page_up_dn")
Cdr_i("gns_chapter_up_dn", "cust/t134/instruments/gns_chapter_up_dn") 
Cdr_i("gns_fine_up_dn", "cust/t134/instruments/gns_fine_up_dn")
Cdr_i("gns_coarse_up_dn", "cust/t134/instruments/gns_coarse_up_dn")
--dr_i("gps_power", "sim/cockpit2/radios/actuators/gps_power")
--dr_i("g430_nav_com_sel", "sim/cockpit/g430/g430_nav_com_sel[0]") -- for anim gps knob
Cdr_i("gps_nav_com_tog", "cust/t134/instruments/gps_nav_com_tog")
Cdr_i("gps_cursor_tog_anim", "cust/t134/instruments/gps_cursor_tog_anim")
-------------------- Transponder ------------------------
Cdr_i("transponder_sw", "cust/t134/instruments/transponder_sw")             -- ???????????????????????????????????????????

-------------- Antiskid -------------------
dr_f("faxil_gear", "sim/flightmodel/forces/faxil_gear")
dr_f_arr_get("tire_skid_ratio_lh", "sim/flightmodel2/gear/tire_skid_ratio", 2)
dr_f_arr_get("tire_skid_ratio_rh", "sim/flightmodel2/gear/tire_skid_ratio", 3)
dr_i("rel_lbrakes", "sim/operation/failures/rel_lbrakes")
dr_i("rel_rbrakes", "sim/operation/failures/rel_rbrakes")

Cdr_i("anti_skid_onoff", "cust/t134/instruments/anti_skid_onoff")
Cdr_i("anti_skid_sw_cup", "cust/t134/instruments/anti_skid_sw_cup")

Cdr_i("lh_antiskid_lamp", "cust/t134/instruments/lh_antiskid_lamp")
Cdr_i("rh_antiskid_lamp", "cust/t134/instruments/rh_antiskid_lamp")

------------ De-ice -------------
--[[Cdr_i("deice_detect_RIO_sw", "cust/t134/instruments/deice_detect_RIO_sw")
dr_i("ice_detect_on", "sim/cockpit2/ice/ice_detect_on")
Cdr_i("ice_detected_lhtboard", "cust/t134/instruments/ice_detected_lhtboard")
dr_i("ice", "sim/cockpit2/annunciators/ice")

Cdr_i("all_engn_dice", "cust/t134/instruments/all_engn_dice")
dr_f_arr_get("cowling_thermal_anti_ice_per_engine_1", "sim/cockpit2/ice/cowling_thermal_anti_ice_per_engine", 1)
dr_f_arr_get("cowling_thermal_anti_ice_per_engine_2", "sim/cockpit2/ice/cowling_thermal_anti_ice_per_engine", 2)

Cdr_i("all_wings_dice", "cust/t134/instruments/all_wings_dice")
dr_i("ice_surface_hot_bleed_air_on", "sim/cockpit2/ice/ice_surface_hot_bleed_air_on")
Cdr_i("wings_dice_shut_lightboard", "cust/t134/instruments/wings_dice_shut_lightboard")
Cdr_i("wings_dice_open_lightboard", "cust/t134/instruments/wings_dice_open_lightboard")

Cdr_i("stab_dice", "cust/t134/instruments/stab_dice")
Cdr_i("stab_dice_lhtboard", "cust/t134/instruments/stab_dice_lhtboard")

Cdr_i("pilot_windshld_dice", "cust/t134/instruments/pilot_windshld_dice")
Cdr_i("copilot_windshld_dice", "cust/t134/instruments/copilot_windshld_dice")
dr_i("ice_window_heat_on", "sim/cockpit2/ice/ice_window_heat_on")

Cdr_i("ppd_AOA_pilot_heat", "cust/t134/instruments/ppd_AOA_pilot_heat")
dr_i("ice_pitot_heat_on_pilot", "sim/cockpit2/ice/ice_pitot_heat_on_pilot")
dr_i("ice_static_heat_on_pilot", "sim/cockpit2/ice/ice_static_heat_on_pilot")
dr_i("ice_AOA_heat_on", "sim/cockpit2/ice/ice_AOA_heat_on")

Cdr_i("ppd_AOA_copilot_heat", "cust/t134/instruments/ppd_AOA_copilot_heat")
dr_i("ice_pitot_heat_on_copilot", "sim/cockpit2/ice/ice_pitot_heat_on_copilot")
dr_i("ice_static_heat_on_copilot", "sim/cockpit2/ice/ice_static_heat_on_copilot")
dr_i("ice_AOA_heat_on_copilot", "sim/cockpit2/ice/ice_AOA_heat_on_copilot")

Cdr_i("ppd_AOA_pilot_heat_test_knob", "cust/t134/instruments/ppd_AOA_pilot_heat_test_knob")
Cdr_i("ppd_AOA_copilot_heat_test_knob", "cust/t134/instruments/ppd_AOA_copilot_heat_test_knob")
Cdr_i("ppd_AOA_pilot_heat_test_lamp", "cust/t134/instruments/ppd_AOA_pilot_heat_test_lamp")
Cdr_i("ppd_AOA_copilot_heat_test_lamp", "cust/t134/instruments/ppd_AOA_copilot_heat_test_lamp")
dr_i("rel_ice_pitot_heat1", "sim/operation/failures/rel_ice_pitot_heat1")
dr_i("rel_ice_pitot_heat2", "sim/operation/failures/rel_ice_pitot_heat2")
--]]
--------------EFIS-------------------
--[[dr_i("EFIS_shows_weather", "sim/cockpit/switches/EFIS_shows_weather")
dr_i("EFIS_weather_on", "sim/cockpit2/EFIS/EFIS_weather_on")--]]
Cdr_i("contur_on_off", "cust/t134/instruments/contur_on_off")
Cdr_i("contur_power", "cust/t134/instruments/contur_power")
Cdr_i("contur_on_off_knob", "cust/t134/instruments/contur_on_off_knob")
Cdr_i("contur_on_off_knob_rh", "cust/t134/instruments/contur_on_off_knob_rh")
Cdr_i("rls_btn", "cust/t134/instruments/rls_btn")
Cdr_i("rls_btn_rh", "cust/t134/instruments/rls_btn_rh")
Cdr_i("contur_nav_btn", "cust/t134/instruments/contur_nav_btn")
Cdr_i("contur_nav_btn_rh", "cust/t134/instruments/contur_nav_btn_rh")
Cdr_i("tcas_btn", "cust/t134/instruments/tcas_btn")
Cdr_i("tcas_btn_rh", "cust/t134/instruments/tcas_btn_rh")
Cdr_i("taws_btn", "cust/t134/instruments/taws_btn")
Cdr_i("taws_btn_rh", "cust/t134/instruments/taws_btn_rh")
Cdr_i("scale_btn", "cust/t134/instruments/scale_btn")
Cdr_i("scale_btn_rh", "cust/t134/instruments/scale_btn_rh")
Cdr_i("scale_minus_btn", "cust/t134/instruments/scale_minus_btn")
Cdr_i("scale_minus_btn_rh", "cust/t134/instruments/scale_minus_btn_rh")
Cdr_i("info_button1_btn", "cust/t134/instruments/info_button1_btn")
Cdr_i("info_button1_btn_rh", "cust/t134/instruments/info_button1_btn_rh")
Cdr_i("info_button2_btn", "cust/t134/instruments/info_button2_btn")
Cdr_i("info_button2_btn_rh", "cust/t134/instruments/info_button2_btn_rh")
Cdr_i("info_button3_btn", "cust/t134/instruments/info_button3_btn")
Cdr_i("info_button3_btn_rh", "cust/t134/instruments/info_button3_btn_rh")
Cdr_i("info_button_rotn_btn", "cust/t134/instruments/info_button_rotn_btn")
Cdr_i("info_button_rotn_btn_rh", "cust/t134/instruments/info_button_rotn_btn_rh")
Cdr_i("unsl_t134", "cust/t134/instruments/unsl_t134")
------------------------------------

dr_i("rel_g430_rad1_tune", "sim/operation/failures/rel_g430_rad1_tune") -- G430 Nav/Com Tuner 1 Inop
dr_i("rel_nav2", "sim/operation/failures/rel_nav2") --
--Cdr_i("ap_ZKsource", "nsim/cockpit2/autopilot/ap_ZKsource")  -- ZK left\right of NKP-4
Cdr_i("locator_onof", "cust/t134/instruments/locator_onof")
------------- TEST SVK ----------------
Cdr_i("test_SVK_knob", "cust/t134/instruments/test_SVK_knob")

Cdr_i("inop_roll_lmp", "cust/t134/instruments/inop_roll_lmp")
Cdr_i("inop_pitch_lmp", "cust/t134/instruments/inop_pitch_lmp")
--[[Cdr_i("inop_roll_chanel_lmp", "cust/t134/instruments/inop_roll_chanel_lmp")
Cdr_i("inop_pitch_chanel_lmp", "cust/t134/instruments/inop_pitch_chanel_lmp")
--]]--cust/t134/instruments/anop_AT_lmp
Cdr_i("iso_lamp", "cust/t134/instruments/iso_lamp") -- triangle
Cdr_i("fly_manual", "cust/t134/instruments/fly_manual")
Cdr_i("test_SVK_flag", "cust/t134/instruments/test_SVK_flag")

--------------- Rudder Y_stability --------------
dr_f("ldruddef", "sim/flightmodel/controls/ldruddef")
Cdr_i("rn_5_lamp", "cust/t134/instruments/rn_5_lamp")
Cdr_i("wx_400_lamp", "cust/t134/instruments/wx_400_lamp")
Cdr_i("damper_1_on_off", "cust/t134/damper/damper_1_on_off")
Cdr_i("damper_2_on_off", "cust/t134/damper/damper_2_on_off2")

------------- Trimming -----------------
dr_f("elevator_trim", "sim/cockpit2/controls/elevator_trim")
dr_i("electric_trim_on", "sim/cockpit2/autopilot/electric_trim_on")

--[[-------------- Yoke -----------
dr_f("servo_pitch_ratio", "sim/joystick/servo_pitch_ratio")
dr_f("servo_roll_ratio", "sim/joystick/servo_roll_ratio")

dr_f("total_pitch_ratio", "sim/cockpit2/controls/total_pitch_ratio")
dr_f("total_roll_ratio", "sim/cockpit2/controls/total_roll_ratio")           --- in systems.lua

Cdref("yoke_ptch_rat", "cust/t134/instruments/yoke_ptch_rat")
Cdref("yoke_rll_rat", "cust/t134/instruments/yoke_rll_rat")
Cdref("yoke_hdng_rat", "cust/t134/instruments/yoke_hdng_rat")--]]
------------- overpowering ----------------------------------------------

--dr_f("yoke_pitch_ratio", "sim/joystick/yoke_pitch_ratio") -- in systems.lua
--dr_f("yoke_roll_ratio", "sim/joystick/yoke_roll_ratio")   -- in systems.lua

------------- Go-around ---------------
--dr_i("TOGA_status", "sim/cockpit2/autopilot/TOGA_status") -- in ap.lua


set(pp_vert_director_pilot, 40)
set(pp_hor_director_pilot, 40)

local flag_vert = 0
local flag_hor = 0

rot_click = sasl.al.loadSample ("sounds/rot_click.wav")
local iso_count = 0
local svk_test_count = 0

local fps_ = 0
local sec_count = 0
local num_up = 0
local function sec_counter(count_num)
  if get(frame_rate_proc) ~= 0 then
    fps_ = 1 / get(frame_rate_proc)
  end
  if sec_count <= count_num then  
    num_up = num_up + 1
    sec_count = round(num_up / fps_)
  else sec_count = 0 num_up = 0
  end
return sec_count
end

local sec_count_of = 0
  local num_up_of = 0
function sec_counter_onof(strt_stp_flag)
  if get(strt_stp_flag) == 1 then
    if get(frame_rate_proc) ~= 0 then
      fps_ = 1 / get(frame_rate_proc)
    end
    num_up_of = num_up_of + 1
    sec_count_of = num_up_of / fps_
  else num_up_of = 0 sec_count_of = 0
  end
return sec_count_of 
end
-----------Commands-------------------
createCommand("SCS/t134/commands/mech_trim_nose_up", "Mechanical elevator trim up")
mech_trim_nose_up = findCommand("SCS/t134/commands/mech_trim_nose_up")
function mech_elevat_trim_up(phase)
    if phase == SASL_COMMAND_BEGIN then

    end
    if phase == SASL_COMMAND_CONTINUE then 
        set(elevator_trim, get(elevator_trim) + 0.002)
        if get(elevator_trim) > 1 then
        set(elevator_trim, 1)
        end
    end
    if phase == SASL_COMMAND_END then
    end
    return 1 
end
registerCommandHandler(mech_trim_nose_up, 1, mech_elevat_trim_up)

createCommand("SCS/t134/commands/mech_trim_nose_dwn", "Mechanical elevator trim down")
mech_trim_nose_dwn = findCommand("SCS/t134/commands/mech_trim_nose_dwn")
function mech_elevat_trim_dwn(phase)
  if phase == SASL_COMMAND_BEGIN then

  end
  if phase == SASL_COMMAND_CONTINUE then    
    set(elevator_trim, get(elevator_trim) - 0.002)
    if get(elevator_trim) < -1 then
      set(elevator_trim, -1)
    end
  end
  if phase == SASL_COMMAND_END then
  end
  return 1 
end
registerCommandHandler(mech_trim_nose_dwn, 1, mech_elevat_trim_dwn)

createCommand("SCS/t134/commands/ele_trim_nose_up", "Elevator trim up")
ele_trim_nose_up = findCommand("SCS/t134/commands/ele_trim_nose_up")
function elevat_trim_up(phase)
	if phase == SASL_COMMAND_BEGIN then

	end
	if phase == SASL_COMMAND_CONTINUE then
	    if get(trim_RV_off) == 1 then  
            set(elevator_trim, get(elevator_trim) + 0.002)
        end
        if get(elevator_trim) > 1 then
        set(elevator_trim, 1)
        end
	end
	if phase == SASL_COMMAND_END then
	end
	return 1 
end
registerCommandHandler(ele_trim_nose_up, 1, elevat_trim_up)

createCommand("SCS/t134/commands/ele_trim_nose_dwn", "Elevator trim down")
ele_trim_nose_dwn = findCommand("SCS/t134/commands/ele_trim_nose_dwn")
function elevat_trim_dwn(phase)
  if phase == SASL_COMMAND_BEGIN then

  end
  if phase == SASL_COMMAND_CONTINUE then
    if get(trim_RV_off) == 1 then    
        set(elevator_trim, get(elevator_trim) - 0.002)
    end
    if get(elevator_trim) < -1 then
      set(elevator_trim, -1)
    end
  end
  if phase == SASL_COMMAND_END then
  end
  return 1 
end
registerCommandHandler(ele_trim_nose_dwn, 1, elevat_trim_dwn)

sasl.createCommand("SCS/t134/commands/nkp_selector_pil_up", "NKP course selector Up")
nkp_selector_pil_up = sasl.findCommand("SCS/t134/commands/nkp_selector_pil_up")
function nkp_sel_pil_up(phase)
	if phase == SASL_COMMAND_BEGIN then
	end 
	if phase == SASL_COMMAND_CONTINUE then   -- TODO_1
		set(nkp_needle, get(nkp_needle) + 1)
	end
	if phase == SASL_COMMAND_END then
	end
	return 1 
end
sasl.registerCommandHandler(nkp_selector_pil_up, 1, nkp_sel_pil_up)

sasl.createCommand("SCS/t134/commands/nkp_selector_pil_down", "NKP course selector Down")
nkp_selector_pil_down = sasl.findCommand("SCS/t134/commands/nkp_selector_pil_down")
function nkp_sel_pil_down(phase)
	if phase == SASL_COMMAND_BEGIN then
	end 
	if phase == SASL_COMMAND_CONTINUE then   -- TODO_1
		set(nkp_needle, get(nkp_needle) - 1)
	end
	if phase == SASL_COMMAND_END then
	end
	return 1 
end
sasl.registerCommandHandler(nkp_selector_pil_down, 1, nkp_sel_pil_down)


sasl.createCommand("SCS/t134/commands/nkp_selector_copil_up", "NKP copilot course selector Up")
nkp_selector_copil_up = sasl.findCommand("SCS/t134/commands/nkp_selector_copil_up")
function nkp_sel_copil_up(phase)
	if phase == SASL_COMMAND_BEGIN then
	end 
	if phase == SASL_COMMAND_CONTINUE then   -- TODO_1
		set(nkp_needle_copilot, get(nkp_needle_copilot) + 1)
	end
	if phase == SASL_COMMAND_END then
	end
	return 1 
end
sasl.registerCommandHandler(nkp_selector_copil_up, 1, nkp_sel_copil_up)

sasl.createCommand("SCS/t134/commands/nkp_selector_copil_down", "NKP course selector Down")
nkp_selector_copil_down = sasl.findCommand("SCS/t134/commands/nkp_selector_copil_down")
function nkp_sel_copil_down(phase)
	if phase == SASL_COMMAND_BEGIN then
	end 
	if phase == SASL_COMMAND_CONTINUE then   -- TODO_1
		set(nkp_needle_copilot, get(nkp_needle_copilot) - 1)
	end
	if phase == SASL_COMMAND_END then
	end
	return 1 
end
sasl.registerCommandHandler(nkp_selector_copil_down, 1, nkp_sel_copil_down)

createCommand("SCS/t134/commands/gps_page_dn", "gns430 page down")
gps_page_dn = findCommand("SCS/t134/commands/gps_page_dn")
g430n1_page_dn = findCommand("sim/GPS/g430n1_page_dn")
function g430_page_1(phase)
	if 0 == phase then
		commandOnce(g430n1_page_dn)		
	end
	if 1 == phase then
		set(gns_page_up_dn, get(gns_page_up_dn) - 1)
	end
	return 1 
end
registerCommandHandler(gps_page_dn, 1, g430_page_1)

createCommand("SCS/t134/commands/gps_page_up", "gns430 page up")
gps_page_up = findCommand("SCS/t134/commands/gps_page_up")
g430n1_page_up = findCommand("sim/GPS/g430n1_page_up")
function g430_page_2(phase)
	if 0 == phase then
		commandOnce(g430n1_page_up)
	end
	if 1 == phase then
		 set(gns_page_up_dn, get(gns_page_up_dn) + 1)
	end
	return 1 
end
registerCommandHandler(gps_page_up, 1, g430_page_2)

createCommand("SCS/t134/commands/gps_chapter_dn", "gns430 chapter down")      
gps_chapter_dn = findCommand("SCS/t134/commands/gps_chapter_dn")
g430n1_chapter_dn = findCommand("sim/GPS/g430n1_chapter_dn")
function chapter_dn(phase)
	if phase == SASL_COMMAND_BEGIN then
		commandOnce(g430n1_chapter_dn)
	end
	if phase == SASL_COMMAND_CONTINUE then	
	set(gns_chapter_up_dn, get(gns_chapter_up_dn) - 1)
	end
	if phase == SASL_COMMAND_END then
	end
	return 1 
end
registerCommandHandler(gps_chapter_dn, 1, chapter_dn)

createCommand("SCS/t134/commands/gps_chapter_up", "gns430 chapter up")      
gps_chapter_up = findCommand("SCS/t134/commands/gps_chapter_up")
g430n1_chapter_up = findCommand("sim/GPS/g430n1_chapter_up")
function chapter_up(phase)
	if 0 == phase then
		commandOnce(g430n1_chapter_up)
	end
	if 1 == phase then
		set(gns_chapter_up_dn, get(gns_chapter_up_dn) + 1)
	end
	return 1 
end
registerCommandHandler(gps_chapter_up, 1, chapter_up)

createCommand("SCS/t134/commands/gps_coarse_down", "gns430 coarse down")      
gps_coarse_down = findCommand("SCS/t134/commands/gps_coarse_down")
--g430n1_coarse_down = findCommand("sim/GPS/g430n1_coarse_down")
function coarse_dn(phase)
	if 0 == phase then
		set(gns_coarse_up_dn, get(gns_coarse_up_dn) - 1)
		end 
	--[[if 1 == phase then
		commandOnce(g430n1_coarse_down)
	end]]

	return 1 
end
registerCommandHandler(gps_coarse_down, 1, coarse_dn)

createCommand("SCS/t134/commands/gps_coarse_up", "gns430 coarse up")      
gps_coarse_up = findCommand("SCS/t134/commands/gps_coarse_up")
--g430n1_coarse_up = findCommand("sim/GPS/g430n1_coarse_up")
function coarse_up(phase)
	if 0 == phase then
		set(gns_coarse_up_dn, get(gns_coarse_up_dn) + 1)
	end
	--[[if 1 == phase then
		commandOnce(g430n1_coarse_up)
	end]]
	return 1 
end
registerCommandHandler(gps_coarse_up, 1, coarse_up)

createCommand("SCS/t134/commands/gps_fine_down", "gns430 fine down")      
gps_fine_down = findCommand("SCS/t134/commands/gps_fine_down")
--g430n1_fine_down = findCommand("sim/GPS/g430n1_fine_down")
function fine_down(phase)
	--[[if 0 == phase then
		commandOnce(g430n1_fine_down)
	end]]

	if 1 == phase then
		set(gns_fine_up_dn, get(gns_fine_up_dn) - 1)
	end
	return 1 
end
registerCommandHandler(gps_fine_down, 1, fine_down)

createCommand("SCS/t134/commands/gps_fine_up", "gns430 fine up")      
gps_fine_up = findCommand("SCS/t134/commands/gps_fine_up")
--g430n1_fine_down = findCommand("sim/GPS/g430n1_fine_down")
function fine_up(phase)
	--[[if 0 == phase then
		commandOnce(g430n1_fine_down)
	end]]
	if 1 == phase then
		set(gns_fine_up_dn, get(gns_fine_up_dn) + 1)
	end
	return 1 
end
registerCommandHandler(gps_fine_up, 1, fine_up)

createCommand("SCS/t134/commands/gps_nav_com_toggle", "on GPS nav_com toggle")
gps_nav_com_toggle = findCommand("SCS/t134/commands/gps_nav_com_toggle")
g430n1_nav_com_tog = findCommand("sim/GPS/g430n1_nav_com_tog")
function gns_n_c_tog(phase)
 	if 0 == phase then
 		commandOnce(g430n1_nav_com_tog)
 	end
 	if 1 == phase then
 		set(gps_nav_com_tog, 1)
 	end 
 	if 2 == phase then
 		set(gps_nav_com_tog, 0)
 	end
 	return 1
 end 
registerCommandHandler(gps_nav_com_toggle, 1, gns_n_c_tog)

createCommand("SCS/t134/commands/gps_cursor", "on GPS nav_com toggle")
gps_cursor = findCommand("SCS/t134/commands/gps_cursor")
g430n1_cursor = findCommand("sim/GPS/g430n1_cursor")
function gns_gps_cursor(phase)
 	if 0 == phase then
 		commandOnce(g430n1_cursor)
 	end
 	if 1 == phase then
 		set(gps_cursor_tog_anim, 1)
 	end 
 	if 2 == phase then
 		set(gps_cursor_tog_anim, 0)
 	end
 	return 1
 end 
registerCommandHandler(gps_cursor, 1, gns_gps_cursor)

createCommand("SCS/t134/commands/course_nav1_set_up", "course nav1 set")
course_nav1_set_up = findCommand("SCS/t134/commands/course_nav1_set_up")

function nav1_set_cmd_up(phase)
 	if 0 == phase then
	sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
		sasl.al.playSample(rot_click, false)
		set(nav1_course, get(nav1_course) + 1)
		if get(nav1_course) > 360 then
			set(nav1_course, 0)
		end 
		if get(nav1_course) < 0 then
			set(nav1_course, 360)
		end

	local i, f = math.modf(get(nav1_course) / 100)
	set(obs_hundred, i + f)

	local itw, a = math.modf(f * 10 + 0.01)
	set(obs_ten, itw)
 
	local ithr = a * 10
		if ithr > 1.9 and ithr <= 2 then
			set(obs_int, 2)
		elseif ithr > 0.9 and ithr <= 1 then
			set(obs_int, 1)
		elseif ithr > 2.9 and ithr <= 3 then
			set(obs_int, 3)
		elseif ithr > 3.9 and ithr <= 4 then
			set(obs_int, 4)
		elseif ithr > 4.9 and ithr <= 5 then
			set(obs_int, 5)
		elseif ithr > 5.9 and ithr <= 6 then
			set(obs_int, 6)
		elseif ithr > 6.9 and ithr <= 7 then
			set(obs_int, 7)
		elseif ithr > 7.9 and ithr <= 8 then
			set(obs_int, 8)
		elseif ithr > 8.9 and ithr <= 9 then
			set(obs_int, 9)
		elseif ithr > 9.9 then
			set(obs_int, 0)
		else set(obs_int, ithr) 
		end
 	end

 	return 1
 end 
registerCommandHandler(course_nav1_set_up, 1, nav1_set_cmd_up)

createCommand("SCS/t134/commands/course_nav1_set_dwn", "course nav1 set")
course_nav1_set_dwn = findCommand("SCS/t134/commands/course_nav1_set_dwn")

function nav1_set_cmd_dwn(phase)
 	if 0 == phase then
	sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
		sasl.al.playSample(rot_click, false)
		set(nav1_course, get(nav1_course) - 1)
		if get(nav1_course) > 360 then
			set(nav1_course, 0)
		end 
		if get(nav1_course) < 0 then
			set(nav1_course, 360)
		end
	local i, f = math.modf(get(nav1_course) / 100)
	set(obs_hundred, i + f)
	local itw, a = math.modf(f * 10 + 0.01)
	set(obs_ten, itw)

		local ithr = a * 10
		if ithr > 1.9 and ithr <= 2 then
			set(obs_int, 2)
		elseif ithr > 0.9 and ithr <= 1 then
			set(obs_int, 1)
		elseif ithr > 2.9 and ithr <= 3 then
			set(obs_int, 3)
		elseif ithr > 3.9 and ithr <= 4 then
			set(obs_int, 4)
		elseif ithr > 4.9 and ithr <= 5 then
			set(obs_int, 5)
		elseif ithr > 5.9 and ithr <= 6 then
			set(obs_int, 6)
		elseif ithr > 6.9 and ithr <= 7 then
			set(obs_int, 7)
		elseif ithr > 7.9 and ithr <= 8 then
			set(obs_int, 8)
		elseif ithr > 8.9 and ithr <= 9 then
			set(obs_int, 9)
		elseif ithr > 9.9 then
			set(obs_int, 0)
		else set(obs_int, ithr) 
		end
 	end

 	return 1
 end 
registerCommandHandler(course_nav1_set_dwn, 1, nav1_set_cmd_dwn)

createCommand("SCS/t134/commands/course_nav2_set_up", "course nav2 set")
course_nav2_set_up = findCommand("SCS/t134/commands/course_nav2_set_up")

function nav2_set_cmd_up(phase)
 	if 0 == phase then
	sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
		sasl.al.playSample(rot_click, false)
		set(nav2_course, get(nav2_course) + 1)
		if get(nav2_course) > 360 then
			set(nav2_course, 0)
		end 
		if get(nav2_course) < 0 then
			set(nav2_course, 360)
		end
	local z, x = math.modf(get(nav2_course) / 100)
	set(obs_hundred_n2, z + x)

	local utw, g = math.modf(x * 10 + 0.01)
	set(obs_ten_n2, utw)

	local uthr = g * 10
		if uthr > 1.9 and uthr <= 2 then
			set(obs_int_n2, 2)
		elseif uthr > 0.9 and uthr <= 1 then
			set(obs_int_n2, 1)
		elseif uthr > 2.9 and uthr <= 3 then
			set(obs_int_n2, 3)
		elseif uthr > 3.9 and uthr <= 4 then
			set(obs_int_n2, 4)
		elseif uthr > 4.9 and uthr <= 5 then
			set(obs_int_n2, 5)
		elseif uthr > 5.9 and uthr <= 6 then
			set(obs_int_n2, 6)
		elseif uthr > 6.9 and uthr <= 7 then
			set(obs_int_n2, 7)
		elseif uthr > 7.9 and uthr <= 8 then
			set(obs_int_n2, 8)
		elseif uthr > 8.9 and uthr <= 9 then
			set(obs_int_n2, 9)
		else set(obs_int_n2, uthr) 
		end

	end 
 	return 1
 end 
registerCommandHandler(course_nav2_set_up, 1, nav2_set_cmd_up)

createCommand("SCS/t134/commands/course_nav2_set_dwn", "course nav2 set")
course_nav2_set_dwn = findCommand("SCS/t134/commands/course_nav2_set_dwn")

function nav2_set_cmd_dwn(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
		sasl.al.playSample(rot_click, false)
		set(nav2_course, get(nav2_course) - 1)
		if get(nav2_course) > 360 then
			set(nav2_course, 0)
		end 
		if get(nav2_course) < 0 then
			set(nav2_course, 360)
		end
	local z, x = math.modf(get(nav2_course) / 100)
	set(obs_hundred_n2, z + x)

	local utw, g = math.modf(x * 10 + 0.01)
	set(obs_ten_n2, utw)

		local uthr = g * 10
		if uthr > 1.9 and uthr <= 2 then
			set(obs_int_n2, 2)
		elseif uthr > 0.9 and uthr <= 1 then
			set(obs_int_n2, 1)
		elseif uthr > 2.9 and uthr <= 3 then
			set(obs_int_n2, 3)
		elseif uthr > 3.9 and uthr <= 4 then
			set(obs_int_n2, 4)
		elseif uthr > 4.9 and uthr <= 5 then
			set(obs_int_n2, 5)
		elseif uthr > 5.9 and uthr <= 6 then
			set(obs_int_n2, 6)
		elseif uthr > 6.9 and uthr <= 7 then
			set(obs_int_n2, 7)
		elseif uthr > 7.9 and uthr <= 8 then
			set(obs_int_n2, 8)
		elseif uthr > 8.9 and uthr <= 9 then
			set(obs_int_n2, 9)
		else set(obs_int_n2, uthr) 
		end
	end
 	return 1
 end 
registerCommandHandler(course_nav2_set_dwn, 1, nav2_set_cmd_dwn)

createCommand("SCS/t134/commands/adf1_set_up_100", "adf1 100 set")
adf1_set_up_100 = findCommand("SCS/t134/commands/adf1_set_up_100")
function adf1_set_cmd_up_hdrd(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_left_hundred, get(adf1_left_hundred) + 1)
		if get(adf1_left_hundred) > 18 then
			set(adf1_left_hundred, 18)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(adf1_set_up_100, 1, adf1_set_cmd_up_hdrd)

createCommand("SCS/t134/commands/adf1_set_dwn_100", "adf1 100 set")
adf1_set_dwn_100 = findCommand("SCS/t134/commands/adf1_set_dwn_100")
function adf1_set_cmd_dwn_hdrd(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_left_hundred, get(adf1_left_hundred) - 1)
		if get(adf1_left_hundred) < 0 then
			set(adf1_left_hundred, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(adf1_set_dwn_100, 1, adf1_set_cmd_dwn_hdrd)

createCommand("SCS/t134/commands/RHadf1_set_up_100", "adf1 RH 100 set")
RHadf1_set_up_100 = findCommand("SCS/t134/commands/RHadf1_set_up_100")
function RHadf1_set_cmd_up_hdrd(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_right_hundred, get(adf1_right_hundred) + 1)
		if get(adf1_right_hundred) > 18 then
			set(adf1_right_hundred, 18)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf1_set_up_100, 1, RHadf1_set_cmd_up_hdrd)

createCommand("SCS/t134/commands/RHadf1_set_dwn_100", "adf1 100 RH set")
RHadf1_set_dwn_100 = findCommand("SCS/t134/commands/RHadf1_set_dwn_100")
function RHadf1_set_cmd_dwn_hdrd(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_right_hundred, get(adf1_right_hundred) - 1)
		if get(adf1_right_hundred) < 0 then
			set(adf1_right_hundred, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf1_set_dwn_100, 1, RHadf1_set_cmd_dwn_hdrd)

createCommand("SCS/t134/commands/LHadf1_set_up_10", "adf1 10 LH set")
LHadf1_set_up_10 = findCommand("SCS/t134/commands/LHadf1_set_up_10")
function LHadf1_set_cmd_up_10(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_left_tens, get(adf1_left_tens) + 1)
		if get(adf1_left_tens) > 9 then
			set(adf1_left_tens, 9)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(LHadf1_set_up_10, 1, LHadf1_set_cmd_up_10)

createCommand("SCS/t134/commands/LHadf1_set_dwn_10", "adf1 10 LH set")
LHadf1_set_dwn_10 = findCommand("SCS/t134/commands/LHadf1_set_dwn_10")
function LHadf1_set_cmd_dwn_10(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_left_tens, get(adf1_left_tens) - 1)
		if get(adf1_left_tens) < 0 then
			set(adf1_left_tens, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(LHadf1_set_dwn_10, 1, LHadf1_set_cmd_dwn_10)

createCommand("SCS/t134/commands/RHadf1_set_up_10", "adf1 10 RH set")
RHadf1_set_up_10 = findCommand("SCS/t134/commands/RHadf1_set_up_10")
function RHadf1_set_cmd_up_10(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_right_tens, get(adf1_right_tens) + 1)
		if get(adf1_right_tens) > 9 then
			set(adf1_right_tens, 9)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf1_set_up_10, 1, RHadf1_set_cmd_up_10)

createCommand("SCS/t134/commands/RHadf1_set_dwn_10", "adf1 10 LH set")
RHadf1_set_dwn_10 = findCommand("SCS/t134/commands/RHadf1_set_dwn_10")
function RHadf1_set_cmd_dwn_10(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_right_tens, get(adf1_right_tens) - 1)
		if get(adf1_right_tens) < 0 then
			set(adf1_right_tens, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf1_set_dwn_10, 1, RHadf1_set_cmd_dwn_10)

createCommand("SCS/t134/commands/LHadf1_set_up_1", "adf1 1 LH set")
LHadf1_set_up_1 = findCommand("SCS/t134/commands/LHadf1_set_up_1")
function LHadf1_set_cmd_up_1(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_left_int, get(adf1_left_int) + 1)
		if get(adf1_left_int) > 9 then
			set(adf1_left_int, 9)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(LHadf1_set_up_1, 1, LHadf1_set_cmd_up_1)

createCommand("SCS/t134/commands/LHadf1_set_dwn_1", "adf1 1 LH set")
LHadf1_set_dwn_1 = findCommand("SCS/t134/commands/LHadf1_set_dwn_1")
function LHadf1_set_cmd_dwn_10(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_left_int, get(adf1_left_int) - 1)
		if get(adf1_left_int) < 0 then
			set(adf1_left_int, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(LHadf1_set_dwn_1, 1, LHadf1_set_cmd_dwn_10)

createCommand("SCS/t134/commands/RHadf1_set_up_1", "adf1 1 RH set")
RHadf1_set_up_1 = findCommand("SCS/t134/commands/RHadf1_set_up_1")
function RHadf1_set_cmd_up_1(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_right_int, get(adf1_right_int) + 1)
		if get(adf1_right_int) > 9 then
			set(adf1_right_int, 9)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf1_set_up_1, 1, RHadf1_set_cmd_up_1)

createCommand("SCS/t134/commands/RHadf1_set_dwn_1", "adf1 1 LH set")
RHadf1_set_dwn_1 = findCommand("SCS/t134/commands/RHadf1_set_dwn_1")
function RHadf1_set_cmd_dwn_1(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf1_right_int, get(adf1_right_int) - 1)
		if get(adf1_right_int) < 0 then
			set(adf1_right_int, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf1_set_dwn_1, 1, RHadf1_set_cmd_dwn_1)

createCommand("SCS/t134/commands/adf2_set_up_100", "adf2 100 set")
adf2_set_up_100 = findCommand("SCS/t134/commands/adf2_set_up_100")
function adf2_set_cmd_up_hdrd(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_left_hundred, get(adf2_left_hundred) + 1)
		if get(adf2_left_hundred) > 18 then
			set(adf2_left_hundred, 18)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(adf2_set_up_100, 1, adf2_set_cmd_up_hdrd)

createCommand("SCS/t134/commands/adf2_set_dwn_100", "adf2 100 set")
adf2_set_dwn_100 = findCommand("SCS/t134/commands/adf2_set_dwn_100")
function adf2_set_cmd_dwn_hdrd(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_left_hundred, get(adf2_left_hundred) - 1)
		if get(adf2_left_hundred) < 0 then
			set(adf2_left_hundred, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(adf2_set_dwn_100, 1, adf2_set_cmd_dwn_hdrd)

createCommand("SCS/t134/commands/RHadf2_set_up_100", "adf2 RH 100 set")
RHadf2_set_up_100 = findCommand("SCS/t134/commands/RHadf2_set_up_100")
function RHadf2_set_cmd_up_hdrd(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_right_hundred, get(adf2_right_hundred) + 1)
		if get(adf2_right_hundred) > 18 then
			set(adf2_right_hundred, 18)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf2_set_up_100, 1, RHadf2_set_cmd_up_hdrd)

createCommand("SCS/t134/commands/RHadf2_set_dwn_100", "adf2 100 RH set")
RHadf2_set_dwn_100 = findCommand("SCS/t134/commands/RHadf2_set_dwn_100")
function RHadf2_set_cmd_dwn_hdrd(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_right_hundred, get(adf2_right_hundred) - 1)
		if get(adf2_right_hundred) < 0 then
			set(adf2_right_hundred, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf2_set_dwn_100, 1, RHadf2_set_cmd_dwn_hdrd)

createCommand("SCS/t134/commands/LHadf2_set_up_10", "adf2 10 LH set")
LHadf2_set_up_10 = findCommand("SCS/t134/commands/LHadf2_set_up_10")
function LHadf2_set_cmd_up_10(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_left_tens, get(adf2_left_tens) + 1)
		if get(adf2_left_tens) > 9 then
			set(adf2_left_tens, 9)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(LHadf2_set_up_10, 1, LHadf2_set_cmd_up_10)

createCommand("SCS/t134/commands/LHadf2_set_dwn_10", "adf2 10 LH set")
LHadf2_set_dwn_10 = findCommand("SCS/t134/commands/LHadf2_set_dwn_10")
function LHadf2_set_cmd_dwn_10(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_left_tens, get(adf2_left_tens) - 1)
		if get(adf2_left_tens) < 0 then
			set(adf2_left_tens, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(LHadf2_set_dwn_10, 1, LHadf2_set_cmd_dwn_10)

createCommand("SCS/t134/commands/RHadf2_set_up_10", "adf2 10 RH set")
RHadf2_set_up_10 = findCommand("SCS/t134/commands/RHadf2_set_up_10")
function RHadf2_set_cmd_up_10(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_right_tens, get(adf2_right_tens) + 1)
		if get(adf2_right_tens) > 9 then
			set(adf2_right_tens, 9)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf2_set_up_10, 1, RHadf2_set_cmd_up_10)

createCommand("SCS/t134/commands/RHadf2_set_dwn_10", "adf2 10 LH set")
RHadf2_set_dwn_10 = findCommand("SCS/t134/commands/RHadf2_set_dwn_10")
function RHadf2_set_cmd_dwn_10(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_right_tens, get(adf2_right_tens) - 1)
		if get(adf2_right_tens) < 0 then
			set(adf2_right_tens, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf2_set_dwn_10, 1, RHadf2_set_cmd_dwn_10)

createCommand("SCS/t134/commands/LHadf2_set_up_1", "adf2 1 LH set")
LHadf2_set_up_1 = findCommand("SCS/t134/commands/LHadf2_set_up_1")
function LHadf2_set_cmd_up_1(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_left_int, get(adf2_left_int) + 1)
		if get(adf2_left_int) > 9 then
			set(adf2_left_int, 9)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(LHadf2_set_up_1, 1, LHadf2_set_cmd_up_1)

createCommand("SCS/t134/commands/LHadf2_set_dwn_1", "adf2 1  LH set")
LHadf2_set_dwn_1 = findCommand("SCS/t134/commands/LHadf2_set_dwn_1")
function LHadf2_set_cmd_dwn_10(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_left_int, get(adf2_left_int) - 1)
		if get(adf2_left_int) < 0 then
			set(adf2_left_int, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(LHadf2_set_dwn_1, 1, LHadf2_set_cmd_dwn_10)

createCommand("SCS/t134/commands/RHadf2_set_up_1", "adf2 1 RH set")
RHadf2_set_up_1 = findCommand("SCS/t134/commands/RHadf2_set_up_1")
function RHadf2_set_cmd_up_1(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_right_int, get(adf2_right_int) + 1)
		if get(adf2_right_int) > 9 then
			set(adf2_right_int, 9)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf2_set_up_1, 1, RHadf2_set_cmd_up_1)

createCommand("SCS/t134/commands/RHadf2_set_dwn_1", "adf2 1 LH set")
RHadf2_set_dwn_1 = findCommand("SCS/t134/commands/RHadf2_set_dwn_1")
function RHadf2_set_cmd_dwn_1(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(adf2_right_int, get(adf2_right_int) - 1)
		if get(adf2_right_int) < 0 then
			set(adf2_right_int, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(RHadf2_set_dwn_1, 1, RHadf2_set_cmd_dwn_1)

createCommand("SCS/t134/commands/nav1_khz_set_up", "nav1 khz set") 
nav1_khz_set_up = findCommand("SCS/t134/commands/nav1_khz_set_up")
function nav1_set_khz_up(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(nav1_frequency_khz, get(nav1_frequency_khz) + 5)
		if get(nav1_frequency_khz) > 95 then
			set(nav1_frequency_khz, 95)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(nav1_khz_set_up, 1, nav1_set_khz_up)

createCommand("SCS/t134/commands/nav1_khz_set_dwn", "nav1 khz set")
nav1_khz_set_dwn = findCommand("SCS/t134/commands/nav1_khz_set_dwn")
function nav1_set_khz_dwn(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(nav1_frequency_khz, get(nav1_frequency_khz) - 5)
		if get(nav1_frequency_khz) < 0 then
			set(nav1_frequency_khz, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(nav1_khz_set_dwn, 1, nav1_set_khz_dwn)


createCommand("SCS/t134/commands/nav1_Mhz_up", "nav1 Mhz set") 
nav1_Mhz_up = findCommand("SCS/t134/commands/nav1_Mhz_up")
function nav1_set_up_Mhz(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(nav1_frequency_Mhz, get(nav1_frequency_Mhz) + 1)
		if get(nav1_frequency_Mhz) > 118 then
			set(nav1_frequency_Mhz, 118)
			sasl.al.stopSample(rot_click)
		end

	end
 	return 1
 end 
registerCommandHandler(nav1_Mhz_up, 1, nav1_set_up_Mhz)

createCommand("SCS/t134/commands/nav1_Mhz_dwn", "nav1 Mhz set")
nav1_Mhz_dwn = findCommand("SCS/t134/commands/nav1_Mhz_dwn")
function nav1_set_khz_up(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(nav1_frequency_Mhz, get(nav1_frequency_Mhz) - 1)
		if get(nav1_frequency_Mhz) < 108 then
			set(nav1_frequency_Mhz, 108)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(nav1_Mhz_dwn, 1, nav1_set_khz_up)

createCommand("SCS/t134/commands/nav2_khz_set_up", "nav2 khz set") 
nav2_khz_set_up = findCommand("SCS/t134/commands/nav2_khz_set_up")
function nav2_set_khz_up(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(nav2_frequency_khz, get(nav2_frequency_khz) + 5)
		if get(nav2_frequency_khz) > 95 then
			set(nav2_frequency_khz, 95)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(nav2_khz_set_up, 1, nav2_set_khz_up)

createCommand("SCS/t134/commands/nav2_khz_set_dwn", "nav2 khz set")
nav2_khz_set_dwn = findCommand("SCS/t134/commands/nav2_khz_set_dwn")
function nav2_set_khz_dwn(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(nav2_frequency_khz, get(nav2_frequency_khz) - 5)
		if get(nav2_frequency_khz) < 0 then
			set(nav2_frequency_khz, 0)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(nav2_khz_set_dwn, 1, nav2_set_khz_dwn)

createCommand("SCS/t134/commands/nav2_Mhz_up", "nav2 Mhz set") 
nav2_Mhz_up = findCommand("SCS/t134/commands/nav2_Mhz_up")
function nav2_set_up_Mhz(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(nav2_frequency_Mhz, get(nav2_frequency_Mhz) + 1)
		if get(nav2_frequency_Mhz) > 118 then
			set(nav2_frequency_Mhz, 118)
			sasl.al.stopSample(rot_click)
		end

	end
 	return 1
 end 
registerCommandHandler(nav2_Mhz_up, 1, nav2_set_up_Mhz)

createCommand("SCS/t134/commands/nav2_Mhz_dwn", "nav2 Mhz set")
nav2_Mhz_dwn = findCommand("SCS/t134/commands/nav2_Mhz_dwn")
function nav2_set_khz_up(phase)
 	if 0 == phase then
		sasl.al.setSampleGain (rot_click, 250)
 	end
 	if 1 == phase then
 		sasl.al.playSample(rot_click, false)
		set(nav2_frequency_Mhz, get(nav2_frequency_Mhz) - 1)
		if get(nav2_frequency_Mhz) < 108 then
			set(nav2_frequency_Mhz, 108)
			sasl.al.stopSample(rot_click)
		end
	end
 	return 1
 end 
registerCommandHandler(nav2_Mhz_dwn, 1, nav2_set_khz_up)

local roll_AP_coef = 0
local pitch_AP_coef = 0

autopilot_disco = sasl.al.loadSample ("sounds/autopilot_disco.wav")

--local test_SVK_flag = 0
function update()
                                   ----------- Yoke ---------
    if get(autopilot_mode) == 2 and get(rel_servo_elev) == 0 then
    ----------- On ground test -------------------
        if get(ap_test_mode) == 1  then
          pitch_AP_coef =  (get(vertical_velocity) / 3800) --( get(total_pitch_ratio) - get(servo_pitch_ratio) ) +
          set(electric_trim_on, 0)
            if get(gs_test_mode) == 0 then
                if get(yoke_ptch_rat) - pitch_AP_coef > 0 and get(yoke_ptch_rat) - pitch_AP_coef > 0.01 then --
                    set(yoke_ptch_rat, get(yoke_ptch_rat) - 0.01)
                elseif  get(yoke_ptch_rat) - pitch_AP_coef < -0.01 then --get(yoke_ptch_rat) - pitch_AP_coef < 0 and
                    set(yoke_ptch_rat, get(yoke_ptch_rat) + 0.01)
                end
            end

          if get(yoke_ptch_rat) > 1 then
            set(yoke_ptch_rat, 1)
          elseif get(yoke_ptch_rat) < -1 then
            set(yoke_ptch_rat, -1)
          end
        else 
            if get(trim_RV_off) == 1 then
                set(electric_trim_on, 1)
            else
                set(electric_trim_on, 0)
            end
          set(yoke_ptch_rat, get(total_pitch_ratio))
        end
           -------------------- Over force ----------------
        if math.abs(math.abs( get(yoke_pitch_ratio) + math.abs(get(yoke_ptch_rat)) ) - math.abs( get(yoke_ptch_rat) ) ) >= 0.22 then -- 0.2
          set(rel_servo_elev, 6)
          set(yoke_ptch_rat, get(yoke_pitch_ratio))
          if get(frame_rate_period) ~= 0 and get(autopilot_disconnect) ~= 1 and 
          not sasl.al.isSamplePlaying(autopilot_disco) then
            sasl.al.setSampleGain (autopilot_disco, 400)
            sasl.al.playSample(autopilot_disco)
          else sasl.al.pauseSample (autopilot_disco)
              sasl.al.stopSample(autopilot_disco)
          end
        end    
          ---------------------------------------------
    else 
        if get(yoke_pitch_ratio) - get(yoke_ptch_rat) > 0.01 then
            set(yoke_ptch_rat, get(yoke_ptch_rat) + 0.01)
        elseif get(yoke_pitch_ratio) - get(yoke_ptch_rat) < -0.01 then
            set(yoke_ptch_rat, get(yoke_ptch_rat) - 0.01)
        else
            set(yoke_ptch_rat, get(yoke_pitch_ratio))
        end
    end         
               ----------- On ground test -------------------                        
  if get(autopilot_mode) == 2 and get(rel_servo_ailn) == 0 then
    if get(ap_test_mode) == 1 then -- onground_any
      roll_AP_coef = ( get(sync_hold_roll_deg) / 20) -- ( get(total_roll_ratio) - get(servo_roll_ratio) ) + 
        if get(yoke_rll_rat) - roll_AP_coef > 0 and get(yoke_rll_rat) - roll_AP_coef > 0.01 then
            set(yoke_rll_rat, get(yoke_rll_rat) - 0.01)
        elseif get(yoke_rll_rat) - roll_AP_coef < 0 and get(yoke_rll_rat) - roll_AP_coef < -0.01 then
            set(yoke_rll_rat, get(yoke_rll_rat) + 0.01)
        end
      if get(yoke_rll_rat) > 1 then
        set(yoke_rll_rat, 1)
      elseif get(yoke_rll_rat) < -1 then
        set(yoke_rll_rat, -1)
      end
    else set(yoke_rll_rat, get(total_roll_ratio))  
    end
            -------------------- Over force ----------------
    if math.abs(math.abs( get(yoke_roll_ratio) + math.abs(get(yoke_rll_rat) ) ) - math.abs( get(yoke_rll_rat) ) ) >= 0.22 or
     math.abs(math.abs( get(yoke_heading_ratio) ) - math.abs( get(yoke_hdng_rat) ) ) >= 0.32 then  --0.2
      set(rel_servo_ailn, 6)
      set(rel_servo_rudd, 6)
      set(yoke_rll_rat, get(yoke_roll_ratio))
      set(yoke_hdng_rat, get(yoke_heading_ratio))
      if get(frame_rate_period) ~= 0 and get(autopilot_disconnect) ~= 1 and 
      not sasl.al.isSamplePlaying(autopilot_disco) then
        sasl.al.setSampleGain (autopilot_disco, 400)
        sasl.al.playSample(autopilot_disco)
      else sasl.al.pauseSample (autopilot_disco)
          sasl.al.stopSample(autopilot_disco)
      end 
    end
    --[[if math.abs(math.abs( get(yoke_heading_ratio) ) - math.abs( get(yoke_hdng_rat) ) ) >= 0.32 then
        set(rel_servo_rudd, 6)
        set(yoke_hdng_rat, get(yoke_heading_ratio))
         if get(frame_rate_period) ~= 0 and get(autopilot_disconnect) ~= 1 and 
            not sasl.al.isSamplePlaying(autopilot_disco) then
            sasl.al.setSampleGain (autopilot_disco, 400)
            sasl.al.playSample(autopilot_disco)
      else sasl.al.pauseSample (autopilot_disco)
            sasl.al.stopSample(autopilot_disco)
      end
    end--]]
        --
               --------------------------------------
  else set(yoke_rll_rat, get(yoke_roll_ratio))
  end         

                     -------------Rudder-------------------

  if get(electro_emergency_network_flag) == 1 then
    if (get(flap_ratio) < 0.05 and get(ruder_boost_gs_on_sw) == 1 and get(onground_any) == 0) or get(autopilot_mode) > 1 then
      if get(ldruddef) > 5.5 then
        set(ldruddef, 5.5)
      elseif get(ldruddef) < -5.5 then
        set(ldruddef, -5.5)
      end  
    end
    if get(ldruddef) > 5.5 or get(ldruddef) < -5.5 then
      set(rn_5_lamp, 1)
    else set(rn_5_lamp, 0)
    end
    if get(damper_1_on_off) == 1 and get(flap_ratio) > 0.05 then
      set(wx_400_lamp, 1)
    elseif get(damper_1_on_off) == 0 then
      set(wx_400_lamp, 1)
    else set(wx_400_lamp, 0)
    end
  else set(rn_5_lamp, 0)
    set(wx_400_lamp, 0)
  end

	----------- TEST SVK --------------
	if get(electro_onboard_flag) == 1 then
		if get(stu_on) == 1 and get(ap_onoff) == 1 then
			--set(test_SVK_flag, get(test_SVK_knob))
			if get(test_SVK_knob) == 1 then
				set(test_SVK_flag, 1)
			end
			if get(test_SVK_flag) == 1 then
				if get(ap_board_l) > 0  then --and get(ap_zkspvor_mode) == 1
				  if  get(pp_vert_director_pilot) < 40 and get(frame_rate_period) ~= 0 then  -- 0.5
					 	set(pp_vert_director_pilot, get(pp_vert_director_pilot) + 1)
					else set(pp_vert_director_pilot, 40)
					end
				end
				if  get(ap_board_r) > 0  then --and get(ap_zkspvor_mode) == 1
				  if get(pp_hor_director_pilot) < 40 and get(frame_rate_period) ~= 0 then  -- 0.5
					 	set(pp_hor_director_pilot, get(pp_hor_director_pilot) + 1)
					else set(pp_hor_director_pilot, 40)
					end 	 
				end
				set(inop_roll_lmp, 1) set(inop_pitch_lmp, 1) set(fly_manual, 1) set(anop_AT_lmp, 1)
				iso_count = iso_count + 1 
                if iso_count > 0 and iso_count <= 34 then
					set(iso_lamp, 1)
				elseif iso_count > 34 and iso_count <= 68 then
					set(iso_lamp, 0)
				end
				if iso_count > 68 then
					iso_count = 0
				end
				svk_test_count = sec_counter_onof(test_SVK_flag)
			end
          if svk_test_count > 5 then
           --[[if get(ap_board_l) > 0 then
              set(inop_roll_lmp, 0)
            end
            if get(ap_board_r) > 0 then
              set(inop_pitch_lmp, 0)
            end--]]
            set(fly_manual, 0) set(iso_lamp, 0) set(inop_pitch_lmp, 0) set(inop_roll_lmp, 0)
            set(anop_AT_lmp, 0) set(test_SVK_flag, 0) sec_counter_onof(test_SVK_flag)
            end	
        else
            set(fly_manual, 0)
            set(iso_lamp, 0)
		end
    else
        set(fly_manual, 0) set(iso_lamp, 0) set(inop_pitch_lmp, 0) set(inop_roll_lmp, 0)
        set(anop_AT_lmp, 0)
	end
	----------- MARKERS ---------------
	if get(electro_onboard_flag) > 0 then
		if get(route_land_selector) == 0 then
			set(rel_marker, 0)
			set(marker_audio_working, 1)
		else set(rel_marker, 0)
			set(marker_audio_working, 1)
		end
	else set(rel_marker, 0)
		set(marker_audio_working, 1)
	end 

	------------- EFIS ----------------
	if get(po_4500_main_power) > 113 then
		if get(contur_power) == 1 and get(contur_on_off_knob) == 1 then
		set(contur_on_off, 1)
		else set(contur_on_off, 0)
		end
    if get(contur_power) == 1 and get(gps_power) == 1 then
      set(unsl_t134, 1)
    else set(unsl_t134, 0)
    end
	else set(contur_on_off, 0)
	end

  --------------- De-ice --------------------
  		--[[if get(electro_emergency_network_flag) == 1 then
  			if get(stab_dice) == 1 then
				set(stab_dice_lhtboard, 1)
			else set(stab_dice_lhtboard, 0)
			end 
  			if get(all_engn_dice) == 1 then
  				set(cowling_thermal_anti_ice_per_engine_1, 1)
  				set(cowling_thermal_anti_ice_per_engine_2, 1)
  			else set(cowling_thermal_anti_ice_per_engine_1, 0)
				 set(cowling_thermal_anti_ice_per_engine_2, 0)
  			end
  			if get(all_wings_dice) == 1 then
  				set(ice_surface_hot_bleed_air_on, 1)
  			else set(ice_surface_hot_bleed_air_on, 0)
  			end
  			if get(deice_detect_RIO_sw) == 1 then
  				set(ice_detect_on, 1)
  			else set(ice_detect_on, 0)
  			end
  			if get(ice_detect_on) == 1 and get(ice) == 1 then
  				set(ice_detected_lhtboard, 1)
  			else set(ice_detected_lhtboard, 0)
  			end
  			if get(ppd_AOA_pilot_heat) == 1 then
            	set(ice_pitot_heat_on_pilot, 1)
            	set(ice_static_heat_on_pilot, 1)
            	set(ice_AOA_heat_on, 1)
            else set(ice_pitot_heat_on_pilot, 0)
 				set(ice_static_heat_on_pilot, 0)
 				set(ice_AOA_heat_on, 0)
 			end
 			if get(ppd_AOA_copilot_heat) == 1 then
            	set(ice_pitot_heat_on_copilot, 1)
            	set(ice_static_heat_on_copilot, 1)
            	set(ice_AOA_heat_on_copilot, 1)
            else set(ice_pitot_heat_on_copilot, 0)
 				set(ice_static_heat_on_copilot, 0)
 				set(ice_AOA_heat_on_copilot, 0)
 			end
 			if get(ppd_AOA_pilot_heat_test_knob) == 1 and get(rel_ice_pitot_heat1) < 6 then
				set(ppd_AOA_pilot_heat_test_lamp, 1)
			else set(ppd_AOA_pilot_heat_test_lamp, 0)
			end
			 if get(ppd_AOA_copilot_heat_test_knob) == 1 and get(rel_ice_pitot_heat2) < 6 then
				set(ppd_AOA_copilot_heat_test_lamp, 1)
			else set(ppd_AOA_copilot_heat_test_lamp, 0)
			end
		else set(cowling_thermal_anti_ice_per_engine_1, 0)
				set(cowling_thermal_anti_ice_per_engine_2, 0)
				set(ice_surface_hot_bleed_air_on, 0)
				set(ice_detect_on, 0)
				set(ice_pitot_heat_on_pilot, 0)
				set(ice_static_heat_on_pilot, 0)
				set(ice_AOA_heat_on, 0)
				set(ice_pitot_heat_on_copilot, 0)
				set(ice_static_heat_on_copilot, 0)
				set(ice_AOA_heat_on_copilot, 0)
				set(ppd_AOA_pilot_heat_test_lamp, 0)
				set(ppd_AOA_copilot_heat_test_lamp, 0)
				set(ice_detected_lhtboard, 0)
				set(stab_dice_lhtboard, 0)
  		end

  		if get(po_4500_main_power) > 110 then
  			if get(pilot_windshld_dice) == -1 or get(pilot_windshld_dice) == 1 then
  				set(ice_window_heat_on, 1)
  			else set(ice_window_heat_on, 0)
  			end
  		else set(ice_window_heat_on, 0)
  		end

  		if get(electro_emergency_network_flag) == 1 then
			if get(all_wings_dice) == 1 then
				set(wings_dice_open_lightboard, 1) 
				set(wings_dice_shut_lightboard, 0)
			else set(wings_dice_open_lightboard, 0)
				set(wings_dice_shut_lightboard, 1) 
			end
		else set(wings_dice_open_lightboard, 0)
			set(wings_dice_shut_lightboard, 0)
		end--]]
------------------------- Antiskd -------------------------------------------------
		if get(electro_emergency_network_flag) == 1 and get(brake_gs_press) > 140 then
			if get(anti_skid_onoff) == 0 then 
	 			if get(tire_skid_ratio_lh) > 0.98 then 
	 				set(rel_lbrakes, 6) 	 				
				else set(rel_lbrakes, 0)
	 			end
	 			if get(tire_skid_ratio_rh) > 0.98  then 
	 				set(rel_rbrakes, 6) 	 				
	 			else set(rel_rbrakes, 0)
	 			end
	 		elseif get(anti_skid_onoff) == 1 then
	 			if get(tire_skid_ratio_lh) > 0.98 and get(faxil_gear) > 4500 then
	 				set(lh_antiskid_lamp, 1)
	 			else set(lh_antiskid_lamp, 0)
	 			end
	 			if get(tire_skid_ratio_rh) > 0.98 and get(faxil_gear) > 4500 then
	 				set(rh_antiskid_lamp, 1)
	 			else set(rh_antiskid_lamp, 0)
	 			end
   		end
   	else set(lh_antiskid_lamp, 0)
		  set(rh_antiskid_lamp, 0)
   	end
		------------- Kurs MP --------------
	if get(electro_emergency_network_flag) == 1 and get(kurs_mp_1_sw) == 1 then
		set(nav1_power, 1)
	else set(nav1_power, 0)
	end
	if get(electro_main_network_flag) == 1 and get(kurs_mp_2_sw) == 1 then
		set(nav2_power, 1)
	else set(nav2_power, 0)
	end

                     --------- airspeed pil/copil ---------------
		set(ind_airspeed_kph_pil, get(airspeed_kts_pilot) * 1.85)
		set(ind_airspeed_kph_copil, get(airspeed_kts_copilot) * 1.85)

		-------------------- PP -------------------------------  

--[[local  roll = (get(pp_vert_director_pilot) - get(flight_director_roll_deg)) / 40
local  pitch = (get(pp_hor_director_pilot) - get(flight_director_pitch_deg)) / 40 --]]
if get(frame_rate_period) ~= 0 then
    if math.abs(get(flight_director_pitch_deg)) > 0.000002 then 
        set(pp_hor_dir_command, get(flight_director_pitch_deg) - get(pitch_AHARS_deg_pilot))
    else
        set(pp_hor_dir_command, 0)
    end
    if math.abs(get(flight_director_roll_deg)) > 0.000002 then    
        set(pp_vert_dir_command, get(flight_director_roll_deg) - get(roll_AHARS_deg_pilot))
    else
        set(pp_vert_dir_command, 0)
    end
  if get(pp_hor_dir_command) > 30 then
    set(pp_hor_dir_command, 30)
  elseif get(pp_hor_dir_command) < -30 then
    set(pp_hor_dir_command, -30)
  end
  if get(pp_vert_dir_command) > 30 then
    set(pp_vert_dir_command, 30)
  elseif get(pp_vert_dir_command) < -30 then
    set(pp_vert_dir_command, -30)
  end
end

					----- vert mark ------
	if get(ap_board_l) > 0 and get(ap_zkspvor_mode) ~= 0 and get(autopilot_mode) > 0 then
		if get(pp_vert_mark_pilot) < get(hsi_vdef_dots_pilot) - 0.1 then
		 set(pp_vert_mark_pilot,  get(pp_vert_mark_pilot) + 0.05)
		elseif get(pp_vert_mark_pilot) > get(hsi_vdef_dots_pilot) + 0.1 then
		 set(pp_vert_mark_pilot, get(pp_vert_mark_pilot) - 0.05)
		else set(pp_vert_mark_pilot, get(hsi_vdef_dots_pilot))
		end
	else 
		if get(pp_vert_mark_pilot) > 0 then
			set(pp_vert_mark_pilot, get(pp_vert_mark_pilot) - 0.05)
		elseif get(pp_vert_mark_pilot) < 0 then
			set(pp_vert_mark_pilot,  get(pp_vert_mark_pilot) + 0.05)
		else set(pp_vert_mark_pilot, 0)
		end
	end
	--[[if get(pp_vert_mark_copilot) < get(hsi_vdef_dots_copilot) - 0.1 then set(pp_vert_mark_copilot,  get(pp_vert_mark_copilot) + 0.05)
	elseif get(pp_vert_mark_copilot) > get(hsi_vdef_dots_copilot) + 0.1 then set(pp_vert_mark_copilot, get(pp_vert_mark_copilot) - 0.05)
	else set(pp_vert_mark_copilot, get(hsi_vdef_dots_copilot))
	end--]]

		                     ---------------------- derektors ----------------
	--[[if get(pp_vert_director_pilot) > 40 then
       	set(pp_vert_director_pilot, 40)                                             -- todo copilot same
    elseif get(pp_vert_director_pilot) < -40 then
       	set(pp_vert_director_pilot, -40)
    end--]]	                     
		                              ------------ pilot -----------
	if get(ap_board_l) > 0 and (get(ap_zkspvor_mode) ~= 0 ) or ( get(ap_anu_status) ~= 0) and 
		get(autopilot_mode) > 0  then
    if get(TOGA_status) == 0 and get(test_SVK_flag) == 0 then
		  if (get(pp_vert_director_pilot) - get(pp_vert_dir_command) > 1) and get(frame_rate_period) ~= 0 then  -- 0.5
		   set(pp_vert_director_pilot, get(pp_vert_director_pilot) - 1)                        -- roll
		  elseif (get(pp_vert_director_pilot) - get(pp_vert_dir_command) < -1) and get(frame_rate_period) ~= 0 then  -- 0.5                    --
		  set(pp_vert_director_pilot, get(pp_vert_director_pilot) + 1)                           -- roll
		  else set(pp_vert_director_pilot, get(pp_vert_dir_command))
		  end
    end
	end
	
	if  get(ap_board_r) > 0 and (get(ap_zkspvor_mode) ~= 0 or get(ap_anu_status) ~= 0) and 
		get(autopilot_mode) > 0 and get(test_SVK_flag) == 0 then 
		if get(pp_hor_director_pilot) - get(pp_hor_dir_command) > 1 and get(frame_rate_period) ~= 0 then  -- 0.5
		 	set(pp_hor_director_pilot, get(pp_hor_director_pilot) - 1)                           -- pitch
		elseif get(pp_hor_director_pilot) - get(pp_hor_dir_command) < -1 and get(frame_rate_period) ~= 0 then    -- 
			set(pp_hor_director_pilot, get(pp_hor_director_pilot) + 1)                          --pitch 
		else set(pp_hor_director_pilot, get(pp_hor_dir_command))
		end
	end

	if get(ap_board_l) == 0 or (get(ap_zkspvor_mode) == 0 and get(ap_anu_status) == 0)
   or get(autopilot_mode) == 0 then 
		if get(pp_vert_director_pilot) > 40.5 then
			set(pp_vert_director_pilot, get(pp_vert_director_pilot) - 1)    --0.5
		elseif get(pp_vert_director_pilot) < 39.5 then                      --
			set(pp_vert_director_pilot, get(pp_vert_director_pilot) + 1)                              -- bring to the side
		elseif get(pp_vert_director_pilot) > 39.5 and get(pp_vert_director_pilot) < 40.5 then
		  	set(pp_vert_director_pilot, 40)
		end
	end

  if get(TOGA_status) == 2 then
    if get(pp_vert_director_pilot) > 40.5 then
      set(pp_vert_director_pilot, get(pp_vert_director_pilot) - 1)    --0.5
    elseif get(pp_vert_director_pilot) < 39.5 then                      --
      set(pp_vert_director_pilot, get(pp_vert_director_pilot) + 1)                              -- bring to the side
    elseif get(pp_vert_director_pilot) > 39.5 and get(pp_vert_director_pilot) < 40.5 then
        set(pp_vert_director_pilot, 40)
    end
  end

	if get(ap_board_r) == 0 or (get(ap_zkspvor_mode) == 0 and get(ap_anu_status) == 0) or get(autopilot_mode) == 0 then
		if get(pp_hor_director_pilot) > 40.5 then                           -- 
			set(pp_hor_director_pilot, get(pp_hor_director_pilot) - 1) --0.5
		elseif get(pp_hor_director_pilot) < 39.5 then                       --
			set(pp_hor_director_pilot, get(pp_hor_director_pilot) + 1)
		elseif get(pp_hor_director_pilot) > 39.5 and get(pp_hor_director_pilot) < 40.5 then
		  set(pp_hor_director_pilot, 40)        -- set(pp_vert_director_pilot, 40)                        --
		end 
	end            
                       			--------------

--[[
	if  get(ap_hor_chnl_off) > 0 and get(ap_zkspvor_mode) ~= 0 and get(ap_onoff) == 1 then
		if flag_vert == 0 then	
			if (get(pp_vert_director_copilot) > get(flight_director_roll_deg)) then  -- 0.5
			 set(pp_vert_director_copilot, get(pp_vert_director_copilot) - roll) 
			elseif (get(pp_vert_director_copilot) < get(flight_director_roll_deg)) then                      --
			set(pp_vert_director_copilot, get(pp_vert_director_copilot) + roll)
			end			 	
			if (get(pp_vert_director_copilot) - math.abs(get(flight_director_roll_deg))) > -0.1 and 
				(get(pp_vert_director_copilot) - math.abs(get(flight_director_roll_deg))) < 0.1 then -- 1
				flag_vert = 1 
			end
			
	    if flag_vert == 1 then
       	   set(pp_vert_director_copilot, get(flight_director_roll_deg))
	    end 
	  end
	end
	
	if  get(ap_vert_chnl_off) > 0 and get(ap_zkspvor_mode) ~= 0 and get(ap_onoff) == 1 then 
			if flag_hor == 0 then
				if (get(pp_hor_director_copilot) > get(flight_director_pitch_deg)) then  -- 0.5
			 		set(pp_hor_director_copilot, get(pp_hor_director_copilot) - pith)
			    elseif get(pp_hor_director_copilot) < get(flight_director_pitch_deg) then    -- 
						set(pp_hor_director_copilot, get(pp_hor_director_copilot) + pith)
				end
				if (get(pp_hor_director_copilot) - math.abs(get(flight_director_pitch_deg))) > -0.1 and 
					(get(pp_hor_director_copilot) - math.abs(get(flight_director_pitch_deg))) < 0.1 then -- 1
					flag_hor = 1 
				end 	 
			end
			if flag_hor == 1 then
       	   		set(pp_hor_director_copilot, get(flight_director_pitch_deg))
	    	end
	end

	if  get(ap_hor_chnl_off) == 0 or get(ap_zkspvor_mode) == 0 or get(ap_onoff) == 0 then 
		 	flag_vert = 0 
		 	if get(pp_vert_director_copilot) > 40.5 then
			set(pp_vert_director_copilot, get(pp_vert_director_copilot) - 0.5)    --
			elseif get(pp_vert_director_copilot) < 39.5 then                      --
			set(pp_vert_director_copilot, get(pp_vert_director_copilot) + 0.5)    -- bring to the side
			elseif get(pp_vert_director_copilot) > 39.5 and get(pp_vert_director_copilot) < 40.5 then
			  set(pp_vert_director_copilot, 40)
			end
	end 
	if get(ap_vert_chnl_off) == 0 or get(ap_zkspvor_mode) == 0 or get(ap_onoff) == 0 then
			flag_hor = 0
			if get(pp_hor_director_copilot) > 40 then                           -- 
				set(pp_hor_director_copilot, get(pp_hor_director_copilot) - 0.5)
			elseif get(pp_hor_director_copilot) < 40 then                       --
				set(pp_hor_director_copilot, get(pp_hor_director_copilot) + 0.5)
			else set(pp_hor_director_copilot, 40)                               --
			end 
	end --]]
		------------------- selektor, NKP ----------------------

		if get(electro_main_network_flag) == 1 then
			set(rel_g430_rad1_tune, 6)                                                                    ---------------- !!!!!!!!!!!!!!!!!
			set(k_1_lamp, get(hsi_display_horizontal_pilot)) set(g_1_lamp, get(hsi_display_vertical_pilot)) --
			set(k_2_lamp, get(hsi_display_horizontal_copilot)) set(g_2_lamp, get(hsi_display_vertical_copilot))  --
	
			if get(vor_ils_sp50_selector) == 1 then 
				set(k_2_lamp, get(hsi_display_horizontal_copilot)) set(g_2_lamp, get(hsi_display_vertical_copilot)) -- 
			end
		else set(k_1_lamp, 1)
			set(g_1_lamp, 1)
			set(k_2_lamp, 1)
			set(g_2_lamp, 1)
		end
		--------------------------------------------------------

	  	if get(nkp_needle) < 0 then set(nkp_needle, 360) end
		if get(nkp_needle) > 360 then set(nkp_needle, 0) end
		if get(nkp_needle_copilot) < 0 then set(nkp_needle_copilot, 360) end
		if get(nkp_needle_copilot) > 360 then set(nkp_needle_copilot, 0) end

        if get(pt_1500c_volt) > 35 then
            
            if get(ZK_to_NKP_LhRh) == 0 then
                set(nkp_needle_copilot, get(nkp_needle))
            else
                set(nkp_needle, get(nkp_needle_copilot))
            end
        end

		                      -------- vert hor needle NKP ---------- пока нет РСБН!: 
			if get(vor_ils_sp50_selector) < -1 then
            set(vert_needle_pilot, get(rsbn_xtk))
            end
		if get(vor_ils_sp50_selector) >= 0 then
			if get(vert_needle_pilot) < get(hsi_hdef_dots_pilot) - 0.1 then set(vert_needle_pilot, get(vert_needle_pilot) + 0.05)
			elseif get(vert_needle_pilot) > get(hsi_hdef_dots_pilot) + 0.1 then set(vert_needle_pilot, get(vert_needle_pilot) - 0.05)
			else set(vert_needle_pilot, get(hsi_hdef_dots_pilot))
			end
			if get(literal_needle_pilot) < get(hsi_vdef_dots_pilot) - 0.1 then set(literal_needle_pilot,  get(literal_needle_pilot) + 0.05)
			elseif get(literal_needle_pilot) > get(hsi_vdef_dots_pilot) + 0.1 then set(literal_needle_pilot, get(literal_needle_pilot) - 0.05)
			else set(literal_needle_pilot, get(hsi_vdef_dots_pilot))
			end 
	
			if get(vert_needle_copilot) < get(hsi_hdef_dots_copilot) - 0.1 then set(vert_needle_copilot, get(vert_needle_copilot) + 0.05)
			elseif get(vert_needle_copilot) > get(hsi_hdef_dots_copilot) + 0.1 then set(vert_needle_copilot, get(vert_needle_copilot) - 0.05)
			else set(vert_needle_copilot, get(hsi_hdef_dots_copilot))
			end
			if get(literal_needle_copilot) < get(hsi_vdef_dots_copilot) - 0.1 then set(literal_needle_copilot,  get(literal_needle_copilot) + 0.05)
			elseif get(literal_needle_copilot) > get(hsi_vdef_dots_copilot) + 0.1 then set(literal_needle_copilot, get(literal_needle_copilot) - 0.05)
			else set(literal_needle_copilot, get(hsi_vdef_dots_copilot))
			end
		elseif get(vor_ils_sp50_selector) < 0 then
			if get(vert_needle_pilot) < -0.1 then 
				set(vert_needle_pilot, get(vert_needle_pilot) + 0.05)
			elseif get(vert_needle_pilot) > 0.1 then 
				set(vert_needle_pilot, get(vert_needle_pilot) - 0.05)
			else set(vert_needle_pilot, 0)
			end
			if get(literal_needle_pilot) < -0.1 then 
				set(literal_needle_pilot,  get(literal_needle_pilot) + 0.05)
			elseif get(literal_needle_pilot) > 0.1 then 
				set(literal_needle_pilot, get(literal_needle_pilot) - 0.05)
			else set(literal_needle_pilot, 0)
			end

			if get(vert_needle_copilot) < -0.1 then 
				set(vert_needle_copilot, get(vert_needle_copilot) + 0.05)
			elseif get(vert_needle_copilot) > 0.1 then 
				set(vert_needle_copilot, get(vert_needle_copilot) - 0.05)
			else set(vert_needle_copilot, 0)
			end
			if get(literal_needle_copilot) < -0.1 then 
				set(literal_needle_copilot,  get(literal_needle_copilot) + 0.05)
			elseif get(literal_needle_copilot) > 0.1 then 
				set(literal_needle_copilot, get(literal_needle_copilot) - 0.05)
			else set(literal_needle_copilot, 0)
			end

		end 	
		                    ------------------------------------
                                          --ZK--
		if get(ap_zkspvor_mode) == -1 and get(ap_onoff) == 1 then 
			set(heading_dial_deg_mag_pilot, get(nkp_needle)) 
			set(heading_dial_deg_mag_copilot, get(nkp_needle_copilot))
			                            ----------
			if get(vert_needle_pilot) < -0.1 then 
				set(vert_needle_pilot, get(vert_needle_pilot) + 0.1)
			elseif get(vert_needle_pilot) > 0.1 then 
				set(vert_needle_pilot, get(vert_needle_pilot) - 0.1)
			else set(vert_needle_pilot, 0)
			end
			if get(vert_needle_copilot) < -0.1 then 
				set(vert_needle_copilot, get(vert_needle_copilot) + 0.1)
			elseif get(vert_needle_copilot) > 0.1 then 
				set(vert_needle_copilot, get(vert_needle_copilot) - 0.1)
			else set(vert_needle_copilot, 0)
			end
			--set(vert_needle_pilot, 0) set(vert_needle_copilot, 0)


			--set(literal_needle_pilot, 0) set(literal_needle_copilot, 0)
			if get(literal_needle_pilot) < -0.1 then 
				set(literal_needle_pilot,  get(literal_needle_pilot) + 0.1)
			elseif get(literal_needle_pilot) > 0.1 then 
				set(literal_needle_pilot, get(literal_needle_pilot) - 0.1)
			else set(literal_needle_pilot, 0)
			end
			if get(literal_needle_copilot) < -0.1 then 
				set(literal_needle_copilot,  get(literal_needle_copilot) + 0.1)
			elseif get(literal_needle_copilot) > 0.1 then 
				set(literal_needle_copilot, get(literal_needle_copilot) - 0.1)
			else set(literal_needle_copilot, 0)
			end
		--else set(hsi_obs_deg_mag_pilot, get(nkp_needle)) set(hsi_obs_deg_mag_copilot, get(nkp_needle_copilot))
		end	
                                         --------nkp_needle VOR mode---------
	--[[	if get(ap_zkspvor_mode) == 1 and get(autopilot_mode) == 2 and get(nav_status) >= 1 then -- nkp needle copilot take nkp pilotl needle value when ap is on (2) 
			if (get(vor_ils_sp50_selector) == 0 and get(nav1_reseive) == 0) or (get(vor_ils_sp50_selector) == 2 and get(nav2_reseive) == 0) then    
				if get(nkp_needle_copilot) < get(nkp_needle) - 1 then set(nkp_needle_copilot, get(nkp_needle_copilot) + 2.5)
				elseif get(nkp_needle_copilot) > get(nkp_needle) + 1 then set(nkp_needle_copilot, get(nkp_needle_copilot) - 2.5)
				else set(nkp_needle_copilot, get(nkp_needle))
				end 
			end
		end--]]
                           -------------   resiver select -------------
		if get(vor_ils_sp50_selector) == 0 then 
			if get(nav1_type) == 8 or get(nav1_type) == 16 or get(nav1_type) == 32 or get(nav1_type) == 40 then set(nav1_reseive, 1)
			elseif get(nav1_type) == 4 then set(nav1_reseive, 0)
			else set(nav1_reseive, -1)  --unknown
			end 
		end
		if get(vor_ils_sp50_selector) == 2 then
			if get(nav2_type) == 8 or get(nav2_type) == 16 or get(nav2_type) == 32 or get(nav2_type) == 40 then set(nav2_reseive, 1)
			elseif get(nav2_type) == 4 then set(nav2_reseive, 0)
			else set(nav2_reseive, -1) -- unknown
			end 
		end 

		if get(vor_ils_sp50_selector) == 0 then 
			set(HSI_source_select_pilot, 0) set(HSI_source_select_copilot, 0) 
			set(hsi_obs_deg_mag_pilot, get(nav1_course)) set(hsi_obs_deg_mag_copilot, get(nav1_course))
		elseif get(vor_ils_sp50_selector) == 2 then set(HSI_source_select_pilot, 1) set(HSI_source_select_copilot, 1)
			set(hsi_obs_deg_mag_pilot, get(nav2_course)) set(hsi_obs_deg_mag_copilot, get(nav2_course))
		end
		if get(vor_ils_sp50_selector) == 1 then set(HSI_source_select_pilot, 0) set(HSI_source_select_copilot, 1)
			set(hsi_obs_deg_mag_pilot, get(nav1_course)) set(hsi_obs_deg_mag_copilot, get(nav2_course))
		end
		if get(vor_ils_sp50_selector) < 0 then
			set(HSI_source_select_pilot, 2) set(HSI_source_select_copilot, 2)
			set(rel_nav2, 6)
		else set(rel_nav2, 0)
		


		end
								------ Frequency ------
			if get(nav1_frequency_Mhz) > 118 then
				set(nav1_frequency_Mhz, 118)
			end
			if get(nav1_frequency_Mhz) < 108 then
				set(nav1_frequency_Mhz, 108)
			end
			if get(nav1_frequency_khz) > 95 then
				set(nav1_frequency_khz, 95)
			end
			if get(nav1_frequency_khz) < 0 then
				set(nav1_frequency_khz, 0)
			end

			if get(nav2_frequency_Mhz) > 118 then
				set(nav2_frequency_Mhz, 118)
			end
			if get(nav2_frequency_Mhz) < 108 then
				set(nav2_frequency_Mhz, 108)
			end
			if get(nav2_frequency_khz) > 95 then
				set(nav2_frequency_khz, 95)
			end
			if get(nav2_frequency_khz) < 0 then
				set(nav2_frequency_khz, 0)
			end

                                    ------ From/To flags -------
    set(from_to_flag_1, get(nav1_fromto)) set(from_to_sw_1, get(nav1_fromto))
    set(from_to_flag_2, get(nav2_fromto)) set(from_to_sw_1_n2, get(nav2_fromto))
                                    

                                    ------ ADF -------
    if get(adf_1_pwr) == 1 and get(electro_emergency_network_flag) == 1 then
    	set(adf1_left_frequency_hz, get(adf1_left_hundred) * 100 + get(adf1_left_tens) * 10 + get(adf1_left_int))
    	set(adf1_right_frequency_hz, get(adf1_right_hundred) * 100 + get(adf1_right_tens) * 10 + get(adf1_right_int))

    	if get(adf1_mode) == 0 then set(adf1_power, 0) end
    	if get(adf1_mode) == 1 then set(adf1_power, 2) end
    	if get(adf1_mode) == 2 then set(adf1_power, 3) end

    	if get(adf1_mode) ~= 0 then
    		set(adf1_light, 1) 
    	else set(adf1_light, 0)
    	end

    	if get(adf1_light) == 1 then
    		if get(adf1_right_is_selected) == 0 then
    			set(adf1_left_light_brt, 8)
    			set(adf1_right_light_brt, 0)
    			set(adf1_left_sel_tab, 1)
    			set(adf1_right_sel_tab, 0)
    		else set(adf1_right_light_brt, 8)
    			set(adf1_left_light_brt, 0)
    			set(adf1_right_sel_tab, 1)
    			set(adf1_left_sel_tab, 0)
    		end
    	else set(adf1_right_light_brt, 0) set(adf1_left_light_brt, 0)
    		set(adf1_right_sel_tab, 0) set(adf1_left_sel_tab, 0)
        end 
    else set(adf1_right_light_brt, 0) set(adf1_left_light_brt, 0)
    	set(adf1_right_sel_tab, 0) set(adf1_left_sel_tab, 0)
    	set(adf1_left_light_brt, 0)
    	set(adf1_power, 0)
    end

    if get(adf_2_pwr) == 1 and get(electro_main_network_flag) == 1 then
    	set(adf2_left_frequency_hz, get(adf2_left_hundred) * 100 + get(adf2_left_tens) * 10 + get(adf2_left_int))
    	set(adf2_right_frequency_hz, get(adf2_right_hundred) * 100 + get(adf2_right_tens) * 10 + get(adf2_right_int))

    	if get(adf2_mode) == 0 then set(adf2_power, 0) end
    	if get(adf2_mode) == 1 then set(adf2_power, 2) end
    	if get(adf2_mode) == 2 then set(adf2_power, 3) end
    	
    	if get(adf2_mode) ~= 0 then
    		set(adf2_light, 1) else
    		set(adf2_light, 0)
    	end

    	if get(adf2_light) == 1 then
    		if get(adf2_right_is_selected) == 0 then
    			set(adf2_left_light, 8)
    			set(adf2_right_light, 0)
    			set(adf2_left_sel_tab, 1)
    			set(adf2_right_sel_tab, 0)
    		else set(adf2_right_light, 8)
    			set(adf2_left_light, 0)
    			set(adf2_right_sel_tab, 1)
    			set(adf2_left_sel_tab, 0)
    		end
    	else set(adf2_right_light, 0) set(adf2_left_light, 0)
    			set(adf2_right_sel_tab, 0) set(adf2_left_sel_tab, 0)
        end 
    else set(adf2_right_light, 0) set(adf2_left_light, 0)
    	set(adf2_right_sel_tab, 0) set(adf2_left_sel_tab, 0) 
    	set(adf2_light, 0)
    	set(adf2_power, 0)
    end
                        ----------- Transponder -------------
    --[[if get(po_4500_main_power) > 113 and get(transponder_sw) == 1 then
    else 
    end--]]

                               --------- GPS ----------
 

end

function onAirportLoaded()

	if get(startup_running) == 1 then
		set(kurs_mp_1_sw, 1)
		set(kurs_mp_2_sw, 1)
		set(transponder_sw, 1)
		set(anti_skid_onoff, 1)
		set(route_land_selector, 1)
	else set(kurs_mp_1_sw, 0)
		set(kurs_mp_2_sw, 0)
		set(transponder_sw, 0)
		set(anti_skid_onoff, 0)
		set(anti_skid_sw_cup, 1)
	end
	--sasl.logInfo(" ::::::::: " .. "onAirportLoaded!!!!!!!!!")
end
