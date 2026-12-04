Cdref("init_flag_value", "cust/t134/main/init_flag_value") -- for init fuction

Cdr_i("light_rev_LH_in_use", "cust/t134/instruments/light_rev_LH_in_use")  -- -- revers lock
Cdr_i("light_rev_RH_in_use", "cust/t134/instruments/light_rev_RH_in_use")
Cdr_i("light_rev_RH_ratio", "cust/t134/instruments/light_rev_RH_ratio")  
Cdr_i("light_rev_LH_ratio", "cust/t134/instruments/light_rev_LH_ratio")
Cdr_i("gear_door_light", "cust/t134/instruments/gear_door_light")
--Cdr_i("deploy_nw_lt", "cust/t134/instruments/deploy_nw_lt")            -- nose gear
--Cdr_i("deploy_lw_lt", "cust/t134/instruments/deploy_lw_lt")
--Cdr_i("deploy_rw_lt", "cust/t134/instruments/deploy_rw_lt")
--[[Cdr_i("deploy_nose_greenlight", "cust/t134/instruments/deploy_nose_greenlight") -- gear
Cdr_i("deploy_nose_redlight", "cust/t134/instruments/deploy_nose_redlight")  -- gear |
Cdr_i("deploy_LH_greenlight", "cust/t134/instruments/deploy_LH_greenlight")  -- gear | in gs_syst.lua!!!
Cdr_i("deploy_LH_redlight", "cust/t134/instruments/deploy_LH_redlight")  -- gear     | 
Cdr_i("deploy_RH_greenlight", "cust/t134/instruments/deploy_RH_greenlight")  -- gear
Cdr_i("deploy_RH_redlight", "cust/t134/instruments/deploy_RH_redlight")  -- gear --]]
--Cdr_i("deploy_light_off", "cust/t134/instruments/deploy_light_off")
--Cdr_i("left_roll_warn", "cust/t134/instruments/left_roll_warn") -- in ag_giro.lua
--Cdr_i("right_roll_warn", "cust/t134/instruments/right_roll_warn") ---- in ag_giro.lua
Cdr_i("LH_compres_vent_10", "cust/t134/instruments/LH_compres_vent_10")
Cdr_i("RH_compres_vent_10", "cust/t134/instruments/RH_compres_vent_10")
Cdr_i("nav_mode_light", "cust/t134/instruments/nav_mode_light") -- "КУРС"
Cdr_i("gs_mode_light", "cust/t134/instruments/gs_mode_light")  -- "Глис"
Cdr_i("vor_mode_light", "cust/t134/instruments/vor_mode_light")
Cdr_i("zk_mode_light", "cust/t134/instruments/zk_mode_light") -- "ZK"
--Cdr_i("ap_anu_mode_light", "cust/t134/instruments/ap_anu_mode_light") -- in ap.lua
Cdr_i("at_on_light", "cust/t134/instruments/at_on_light")
Cdr_i("alt_hold_light", "cust/t134/instruments/alt_hold_light") -- "KV"
Cdr_i("take_bank_lmp", "cust/t134/instruments/take_bank_lmp")
Cdr_i("take_roll_lmp", "cust/t134/instruments/take_roll_lmp")
--Cdr_i("desc_hight_lmp", "cust/t134/instruments/desc_hight_lmp") -- "H" lamp pilot
--Cdr_i("desc_hight_lmp_cp", "cust/t134/instruments/desc_hight_lmp_cp") -- "H" lamp copilot
Cdr_i("fuel_limit__lmp", "cust/t134/instruments/fuel_limit__lmp") -- fuel 2400 kg
Cdr_i("overspeed_pilot", "cust/t134/instruments/overspeed_pilot_lmp") -- V high
--Cdr_i("iso_lamp", "cust/t134/instruments/iso_lamp") -- triangle
Cdr_i("ap_side_chl_light", "cust/t134/instruments/ap_side_chl_light")
Cdr_i("ap_longl_chl_light", "cust/t134/instruments/ap_longl_chl_light")
Cdr_i("v_500_light", "cust/t134/instruments/v_500_light")
Cdr_i("bleed_air_on_off", "cust/t134/instruments/bleed_air_on_off") -- on=1 off=0
Cdr_i("bleed_off_lamp", "cust/t134/instruments/bleed_off_lamp") 


dr_f_arr_get("throttle_jet_rev_ratio_LH", "sim/cockpit2/engine/actuators/throttle_jet_rev_ratio", 1)
dr_f_arr_get("throttle_jet_rev_ratio_RH", "sim/cockpit2/engine/actuators/throttle_jet_rev_ratio", 2)

dr_i_arr_get("reverse_on_LH", "sim/cockpit2/annunciators/reverser_on", 1)
dr_i_arr_get("reverse_on_RH", "sim/cockpit2/annunciators/reverser_on", 2)

--defineProperty("reverse_on_LH", globalPropertyiae("sim/cockpit/warnings/annunciators/reverse", 0)) 
--defineProperty("reverse_on_RH", globalPropertyiae("sim/cockpit/warnings/annunciators/reverse", 1))

--[[dr_f_arr_get("deploy_ratio_n", "sim/flightmodel2/gear/deploy_ratio", 1)
dr_f_arr_get("deploy_ratio_1", "sim/flightmodel2/gear/deploy_ratio", 2)
dr_f_arr_get("deploy_ratio_2", "sim/flightmodel2/gear/deploy_ratio", 3)--]]

dr_f_arr_get("N2_percent_LH", "sim/cockpit2/engine/indicators/N2_percent", 1)
dr_f_arr_get("N2_percent_RH", "sim/cockpit2/engine/indicators/N2_percent", 2)

--[[dr_f("roll_electric_deg_pilot", "sim/cockpit2/gauges/indicators/roll_electric_deg_pilot") -- in ag_giro.lua
dr_f("roll_electric_deg_copilot", "sim/cockpit2/gauges/indicators/roll_electric_deg_copilot")
dr_f("airspeed_kts_pilot", "sim/cockpit2/gauges/indicators/airspeed_kts_pilot")--]]

Cdr_i("out_marker_lamp", "cust/t134/instruments/out_marker_lamp")  -- Marker light actually lit, 0 or 1. This flashes as we go over.
Cdr_i("mid_marker_lamp", "cust/t134/instruments/mid_marker_lamp")
Cdr_i("inn_marker_lamp", "cust/t134/instruments/inn_marker_lamp")

dr_i("outer_marker_lit", "sim/cockpit2/radios/indicators/outer_marker_lit")  -- Marker light actually lit, 0 or 1. This flashes as we go over.
dr_i("middle_marker_lit", "sim/cockpit2/radios/indicators/middle_marker_lit")
dr_i("inner_marker_lit", "sim/cockpit2/radios/indicators/inner_marker_lit")
dr_f("radio_alt_ht_pilot", "sim/cockpit2/gauges/indicators/radio_altimeter_height_ft_pilot")
dr_i("dh_lt_pilot", "sim/cockpit2/gauges/indicators/radio_altimeter_dh_lit_pilot") -- 	Radio-altimeter decision warning light
dr_i("dh_lt_copilot", "sim/cockpit2/gauges/indicators/radio_altimeter_dh_lit_copilot") -- 	Radio-altimeter decision warning light
dr_f("m_fuel_total", "sim/flightmodel/weight/m_fuel_total")
--dr_f("radio_altimeter_bug_ft_pil", "sim/cockpit2/gauges/actuators/radio_altimeter_bug_ft_pil")
--dr_i("outer_marker_lit", "sim/cockpit2/radios/indicators/outer_marker_lit")
--dr_i("middle_marker_lit", "sim/cockpit2/radios/indicators/middle_marker_lit")
--dr_i("inner_marker_lit", "sim/cockpit2/radios/indicators/inner_marker_lit")

                                  ------- Gear warn --------
Cdref("ext_gear_warn", "cust/t134/instruments/ext_gear_warn")
Cdr_i("ext_gear_warn_low_speed", "cust/t134/instruments/ext_gear_warn_low_speed")
dr_f("flap_handle_deploy_ratio", "sim/flightmodel2/controls/flap_handle_deploy_ratio")
Cdr_i("deploy_gear_now_light", "cust/t134/instruments/deploy_gear_now_light")
Cdr_i("gear_warn_off_cup", "cust/t134/instruments/gear_warn_off_cup")
Cdr_i("gear_warn_off", "cust/t134/instruments/gear_warn_off")
                                  ---------- interceptors -----------
dr_f("fm_speedbrake_ratio", "sim/flightmodel2/controls/speedbrake_ratio")
Cdr_i("interc_lght", "cust/t134/instruments/interc_lght")

                                 ------- Flaps warn --------
--dr_i("onground_any", "sim/flightmodel/failures/onground_any")             -- in electro_sys.lua
Cdr_i("deploy_flaps_now_light", "cust/t134/instruments/deploy_flaps_now_light")
dr_f_arr_get("N2_percent_1", "sim/cockpit2/engine/indicators/N2_percent", 1)
dr_f_arr_get("N2_percent_2", "sim/cockpit2/engine/indicators/N2_percent", 2)

                                   ---- Fuse_wing lights----
Cdref("deploy_fuse_lmp", "cust/t134/instruments/deploy_fuse_lmp")
Cdr_i("dply_fs_lmp_sw", "cust/t134/instruments/dply_fs_lmp_sw")
Cdref("dply_fs_motor_amps", "cust/t134/instruments/dply_fs_motor_amps")
dr_f_arr_get("custom_slider_ratio_22", "sim/flightmodel2/misc/custom_slider_ratio", 22)
dr_i_arr_get("custom_slider_on_22", "sim/cockpit2/switches/custom_slider_on", 22)
Cdr_i("fuse_lmp_on", "cust/t134/instruments/fuse_lmp_on")

Cdref("deploy_wing_lmp", "cust/t134/instruments/deploy_wing_lmp")
Cdr_i("dply_wing_lmp_sw", "cust/t134/instruments/dply_wing_lmp_sw")
Cdref("dply_wing_motor_amps", "cust/t134/instruments/dply_wing_motor_amps")
dr_f_arr_get("custom_slider_ratio_21", "sim/flightmodel2/misc/custom_slider_ratio", 21)
dr_i_arr_get("custom_slider_on_21", "sim/cockpit2/switches/custom_slider_on", 21)
                                                          --  R    G   B    brt dist rads    X     Y      Z -- MINE RADS SHOULD BE ZERO
createGlobalPropertyfa("cust134/lights/wings_RHlamp_param", {30, 18, 15, 60, 556, 0.985, -0.13, -0.08, -0.89})
createGlobalPropertyfa("cust134/lights/wings_LHlamp_param", {30, 18, 15, 60, 556, 0.985, 0.13, -0.08, -0.89})
createGlobalPropertyfa("cust134/lights/fuse_RHlamp_param", {30, 18, 15, 60, 556, 0.985, -0.13, -0.08, -0.89})
createGlobalPropertyfa("cust134/lights/fuse_LHlamp_param", {30, 18, 15, 60, 556, 0.985, 0.13, -0.08, -0.89})
---------- PILOT Panel top lights cabin2 -----------------
createGlobalPropertyfa("cust134/lights/panel_top_light_1_cap",   {10.00, 5.25, 1.75, 1.5, 0.12, 0.0, 0.0, -360, -14.2598}) --
createGlobalPropertyfa("cust134/lights/center_brt",   {10.00, 5.25, 1.75, 1.5, 0.12, 0.0, 0.0, -360, -14.2598}) --MINE
createGlobalPropertyfa("cust134/lights/oh_brt",    {10.00, 5.25, 1.75, 1.5, 0.21, 0.0, 0.0, -1.0, -14.2598}) --MINE 10.00 5.25 1.75 1.50 0.21 0.00 -0.20 -1.00 0.10 
createGlobalPropertyfa("cust134/lights/red_brt",   {6.75, 0.00, 0.00, 24, 1.75, 0.0, 1, 0, -1}) --MINE
createGlobalPropertyfa("cust134/lights/panel_top_light_2_cap",   {1, 0.77, 0.53, 8, 0.6, 0.5, -0.065, -0.990, -0.205})
createGlobalPropertyfa("cust134/lights/panel_top_light_3_cap",   {1, 0.77, 0.53, 8, 0.6, 0.5, 0.000, -1.000,   0.000})
dr_f_arr_get("panel_top_light_1_brt_cap", "cust134/lights/panel_top_light_1_cap", 4)
dr_f_arr_get("center_brt", "cust134/lights/center_brt", 4) -- MINE
dr_f_arr_get("oh_brt", "cust134/lights/oh_brt", 4) -- MINE
dr_f_arr_get("red_brt", "cust134/lights/red_brt", 4) -- MINE
dr_f_arr_get("panel_top_light_2_brt_cap", "cust134/lights/panel_top_light_2_cap", 4)
dr_f_arr_get("panel_top_light_3_brt_cap", "cust134/lights/panel_top_light_3_cap", 4)
createGlobalPropertyfa("cust134/lights/panel_top_light_2_mdl",   {1, 0.77, 0.53, 8, 0.6, 0.5, -0.065, -0.990, -0.205})
dr_f_arr_get("panel_top_light_2_brt_mdl", "cust134/lights/panel_top_light_2_mdl", 4)
createGlobalPropertyfa("cust134/lights/panel_top_light_1_cplt",  {10.00, 5.25, 1.75, 1.5, 0.12, 0.0, 0.0, -360, -14.2598})
createGlobalPropertyfa("cust134/lights/panel_top_light_2_cplt",   {1, 0.77, 0.53, 8, 0.6, 0.5, -0.065, -0.990, -0.205})
dr_f_arr_get("panel_top_light_1_brt_cplt", "cust134/lights/panel_top_light_1_cplt", 4)
dr_f_arr_get("panel_top_light_2_brt_cplt", "cust134/lights/panel_top_light_2_cplt", 4)
----------------------------------------------------------
------------- Middle console lights middle_consolle ----------------
createGlobalPropertyfa("cust134/lights/console_light_1",   {10.00, 5.25, 1.75, 1.5, 0.12, 0.0, 0.0, -360, -14.2598})
createGlobalPropertyfa("cust134/lights/console_light_2",   {1, 0.77, 0.53, 12, 0.2, 0.5, 0.341, -0.498, 0.798})
createGlobalPropertyfa("cust134/lights/console_light_3",   {1, 0.77, 0.53, 12, 0.2, 0.5, -0.50, -0.477, 0.723})
createGlobalPropertyfa("cust134/lights/console_light_7",   {1, 0.77, 0.53, 8, 0.2, 0.5, 0, -0.5, 0.866})
createGlobalPropertyfa("cust134/lights/console_light_8",   {1, 0.77, 0.53, 8, 0.2, 0.5, 0.4, -0.02,  0.954})
createGlobalPropertyfa("cust134/lights/console_light_9",   {10.00, 5.25, 1.75, 1.5, 0.12, 0.0, 0.0, -360, -14.2598})
createGlobalPropertyfa("cust134/lights/console_light_10",  {1, 0.77, 0.53, 8, 0.2, 0.5, 0.02, -0.477,  0.723})
createGlobalPropertyfa("cust134/lights/console_light_11",  {1, 0.77, 0.53, 3, 2.0, 0.98, 0.00, -0.92,  -0.39,}) -- console down light
--1 0.77 0.53    3   2.5   0.00 -1.0 0.00  0.65
dr_f_arr_get("console_light_1_brt", "cust134/lights/console_light_1", 4) -- 12
dr_f_arr_get("console_light_2_brt", "cust134/lights/console_light_2", 4) -- 12
dr_f_arr_get("console_light_3_brt", "cust134/lights/console_light_3", 4) -- 12
dr_f_arr_get("console_light_7_brt", "cust134/lights/console_light_7", 4) -- 8 ...
dr_f_arr_get("console_light_8_brt", "cust134/lights/console_light_8", 4)
dr_f_arr_get("console_light_9_brt", "cust134/lights/console_light_9", 4)
dr_f_arr_get("console_light_10_brt", "cust134/lights/console_light_10", 4)
dr_f_arr_get("console_light_11_brt", "cust134/lights/console_light_11", 4) -- 3
Cdref("console_light_brt", "cust134/lights/console_light_brt")
createGlobalPropertyfa("cust134/lights/console_at_light_1",   {1, 0.77, 0.53, 8, 0.2, 0.5, 0.04, -0.67, -0.7})
createGlobalPropertyfa("cust134/lights/console_at_light_2",   {1, 0.77, 0.53, 8, 0.2, 0.5, 0.10, -0.67,  0.71})
dr_f_arr_get("console_light_at_1_brt", "cust134/lights/console_at_light_1", 4) -- 8 ...
dr_f_arr_get("console_light_at_2_brt", "cust134/lights/console_at_light_2", 4)
-------------------------------------------------------------------
------------------- Left/Right panels cabin_2 --------------------
                                                           --  R   G   B    brt  dist  cone  X   Y  Z  0.25, -0.94, -0.23 
createGlobalPropertyfa("cust134/lights/panel_left_light_1",   {10.00, 5.25, 1.75, 1.50, 0.35, 0.00, 0.25, -0.94, 0.0}) --0.31, -0.91, -0.29
createGlobalPropertyfa("cust134/lights/panel_right_light_1",  {10.00, 5.25, 1.75, 1.50, 0.35, 0.00, 0.25, -0.94, 0.0}) ---0.41, -0.91, -0.1
dr_f_arr_get("panel_left_light_1_brt", "cust134/lights/panel_left_light_1", 4)
dr_f_arr_get("panel_right_light_1_brt", "cust134/lights/panel_right_light_1", 4)
Cdref("left_panel_light_brt", "cust134/lights/left_panel_light_brt")
Cdref("right_panel_light_brt", "cust134/lights/right_panel_light_brt")
------------------------------------------------------------------
------------ Toppanel -------------                      
createGlobalPropertyfa("cust134/lights/toppanel_1",  {1, 0.77, 0.44, 5,  0.3, 0.27, 0.1, -0.09, -0.95})
createGlobalPropertyfa("cust134/lights/toppanel_2",  {1, 0.77, 0.44, 5,  0.3, 0.27, 0.0, 0.09, -0.95})
createGlobalPropertyfa("cust134/lights/toppanel_3",  {1, 0.77, 0.44, 5,  0.3, 0.27, -0.1, -0.09, -0.95})
dr_f_arr_get("toppanel_1_brt", "cust134/lights/toppanel_1", 4)
dr_f_arr_get("toppanel_2_brt", "cust134/lights/toppanel_2", 4)
dr_f_arr_get("toppanel_3_brt", "cust134/lights/toppanel_3", 4)
Cdref("toppanel_brt", "cust134/lights/toppanel_brt")
----------- Overhead -----------------               
createGlobalPropertyfa("cust134/lights/ovehead_1",  {1, 0.77, 0.44, 4,  0.3, 0.7, 0.1, 0.21, -1})
createGlobalPropertyfa("cust134/lights/ovehead_2",  {1, 0.77, 0.44, 4,  0.3, 0.5, 0.01, 0.21, -1})
createGlobalPropertyfa("cust134/lights/ovehead_3",  {1, 0.77, 0.44, 4,  0.3, 0.7, -0.18, 0.21, -1})
createGlobalPropertyfa("cust134/lights/ovehead_4",  {1, 0.77, 0.44, 2,  0.6, 0.65, 0.01, 0.21, -1})
createGlobalPropertyfa("cust134/lights/ovehead_5",  {1, 0.77, 0.44, 2,  0.6, 0.65, 0.01, 0.27, -0.95})
createGlobalPropertyfa("cust134/lights/ovehead_6",  {1, 0.77, 0.44, 2,  0.6, 0.65, -0.99, 0.27, -0.95})
dr_f_arr_get("ovehead_1_brt", "cust134/lights/ovehead_1", 4) -- 4 ...
dr_f_arr_get("ovehead_2_brt", "cust134/lights/ovehead_2", 4)
dr_f_arr_get("ovehead_3_brt", "cust134/lights/ovehead_3", 4)
dr_f_arr_get("ovehead_4_brt", "cust134/lights/ovehead_4", 4) -- 2 ...
dr_f_arr_get("ovehead_5_brt", "cust134/lights/ovehead_5", 4)
dr_f_arr_get("ovehead_6_brt", "cust134/lights/ovehead_6", 4)
----------- Radiopanel------------
createGlobalPropertyfa("cust134/lights/radiopanel_KS_1",   {1, 0.77, 0.53,   6, 0.4, 0.87, 0.01, 0.5, 0.702})
createGlobalPropertyfa("cust134/lights/radiopanel_KS_2",   {1, 0.77, 0.53,   6, 0.8, 0.7,  0.05, 0.7, -0.816})
createGlobalPropertyfa("cust134/lights/radiopanel_AZS_1",  {1, 0.77, 0.53,   12, 0.3,   0.77, 0.95, 0.605, -0.181})
createGlobalPropertyfa("cust134/lights/radiopanel_AZS_2",  {1, 0.77, 0.53,   12, 0.3,   0.77, 0.95, 0.605, -0.181})
createGlobalPropertyfa("cust134/lights/radiopanel_AZS_3",  {1, 0.77, 0.53,   7, 0.27, 0.65, -0.279, 0.128, -0.942})
--[[createGlobalPropertyfa("cust134/lights/panel_top_light_2",   {1, 0.77, 0.53, 8, 0.6, 0.5, -0.065, -0.990, -0.205})
createGlobalPropertyfa("cust134/lights/panel_top_light_3",   {1, 0.77, 0.53, 8, 0.6, 0.5, 0.000, -1.000,   0.000})--]]
dr_f_arr_get("radiopanel_KS_1_brt", "cust134/lights/radiopanel_KS_1", 4) -- 6
dr_f_arr_get("radiopanel_KS_2_brt", "cust134/lights/radiopanel_KS_2", 4) -- 6
dr_f_arr_get("radiopanel_AZS_1_brt", "cust134/lights/radiopanel_AZS_1", 4) -- 12
dr_f_arr_get("radiopanel_AZS_2_brt", "cust134/lights/radiopanel_AZS_2", 4) -- 12
dr_f_arr_get("radiopanel_AZS_3_brt", "cust134/lights/radiopanel_AZS_3", 4) -- 7

Cdref("overh_radiopanel_brt", "cust134/lights/overh_radiopanel_brt")
--[[dr_f_arr_get("panel_top_light_2_brt", "cust134/lights/panel_top_light_2", 4)
dr_f_arr_get("panel_top_light_3_brt", "cust134/lights/panel_top_light_3", 4)--]]
------------------------------------------

dr_f_arr_get("wings_RHlamp_brt", "cust134/lights/wings_RHlamp_param", 4)
dr_f_arr_get("wings_LHlamp_brt", "cust134/lights/wings_LHlamp_param", 4)
Cdref("wings_lamp_land_amps", "cust/t134/instruments/wings_lamp_land_amps")
Cdref("wings_lamp_taxi_amps", "cust/t134/instruments/wings_lamp_taxi_amps")
dr_f_arr_get("fuse_RHlamp_brt", "cust134/lights/fuse_RHlamp_param", 4)
dr_f_arr_get("fuse_LHlamp_brt", "cust134/lights/fuse_LHlamp_param", 4)
Cdref("fuse_lamp_land_amps", "cust/t134/instruments/fuse_lamp_land_amps")
Cdref("fuse_lamp_taxi_amps", "cust/t134/instruments/fuse_lamp_taxi_amps")

Cdr_i("on_off_fuse_lmp_sw", "cust/t134/instruments/on_off_fuse_lmp_sw")
Cdr_i("on_off_wings_lmp_sw", "cust/t134/instruments/on_off_wings_lmp_sw")

dr_f_arr_get("landing_lights_switch_fuse", "sim/cockpit2/switches/generic_lights_switch", 3)
dr_f_arr_get("landing_lights_switch_wing", "sim/cockpit2/switches/generic_lights_switch", 2)
dr_f_arr_get("fuse_land_lt_brt_ratio", "sim/flightmodel2/lights/generic_lights_brightness_ratio", 3)
dr_f_arr_get("wings_land_lt_brt_ratio", "sim/flightmodel2/lights/generic_lights_brightness_ratio", 2)

wings_RHlamp_param_full = globalPropertyfa ("cust134/lights/wings_RHlamp_param")
wings_LHlamp_param_full = globalPropertyfa ("cust134/lights/wings_LHlamp_param")
fuse_RHlamp_param_full = globalPropertyfa ("cust134/lights/fuse_RHlamp_param")
fuse_LHlamp_param_full = globalPropertyfa ("cust134/lights/fuse_LHlamp_param")

------------------- beacon ------------------
Cdref("becn_flsh_tm", "cust/t134/times/becn_flsh_tm")
--dr_i("beacon_on", "sim/cockpit2/switches/beacon_on")  -- in electro_syst.lua
dr_f("total_running_time_sec", "sim/time/total_running_time_sec")
dr_i("navigation_lights_on", "sim/cockpit2/switches/navigation_lights_on")
dr_i("override_beacons_and_strobes", "sim/flightmodel2/lights/override_beacons_and_strobes")
--dr_i("strobe_lights_on", "sim/cockpit2/switches/strobe_lights_on")
dr_f_arr_get("beacon_brt_ratio_1", "sim/flightmodel2/lights/beacon_brightness_ratio", 1)
dr_f_arr_get("beacon_brt_ratio_2", "sim/flightmodel2/lights/beacon_brightness_ratio", 2)
dr_f_arr_get("nav_lights_brightness_ratio", "sim/flightmodel2/lights/nav_lights_brightness_ratio", 1)
------------- Nav Light ----------------------
dr_i("nav_lights_on", "sim/cockpit/electrical/nav_lights_on")
                                                  --  R    G   B    brt   dist cone X  Y   Z
createGlobalPropertyfa("cust134/lights/nav_light_left",   {1, 0, 0, 0.4, 4.5, 0.2, 0, -1, 0})
createGlobalPropertyfa("cust134/lights/nav_light_right",  {0, 1, 0, 0.4, 4.5, 0.2, 0, -1, 0})
dr_f_arr_get("nav_light_left_brt", "cust134/lights/nav_light_left", 4)
dr_f_arr_get("nav_light_right_brt", "cust134/lights/nav_light_right", 4)
------------- take roll/ take pitch ----------
--Cdr_i("inop_roll_lmp", "cust/t134/instruments/inop_roll_lmp")
--Cdr_i("inop_pitch_lmp", "cust/t134/instruments/inop_pitch_lmp")
--Cdr_i("anop_AT_lmp", "cust/t134/instruments/anop_AT_lmp")

--------------- Instruments lights -----------
Cdref("instr_lights_cap", "cust134/lights/instr_lights_cap")
Cdref("instr_lights_mdl", "cust134/lights/instr_lights_mdl")
Cdref("instr_lights_copil", "cust134/lights/instr_lights_copil")
Cdref("bm_panel_lights", "cust134/lights/bm_panel_lights")
Cdref("center", "cust134/lights/center") -- MINE
Cdref("oh", "cust134/lights/oh") -- MINE
Cdref("red", "cust134/lights/red") -- MINE


-------------- PP_75 Lights ----------------
                                                    --  R    G   B    brt dist cone   X      Y       Z
createGlobalPropertyfa("cust134/lights/pp75_light_1",  {1, 0.77, 0.53, 2, 0.1, 0.1, 0.512,   0.00,   -0.98})
createGlobalPropertyfa("cust134/lights/pp75_light_2",  {1, 0.77, 0.53, 2, 0.1, 0.1, -1,  -0.02,   0.00 })
createGlobalPropertyfa("cust134/lights/pp75_light_3",  {1, 0.77, 0.53, 2, 0.15, 0.5, 0.00, -0.98, -0.17})
createGlobalPropertyfa("cust134/lights/pp75_light_4",  {1, 0.77, 0.53, 2, 0.1, 0.1, 0.512,   0.00,   -0.98})
createGlobalPropertyfa("cust134/lights/pp75_light_5",  {1, 0.77, 0.53, 2, 0.1, 0.1, -1,  -0.02,   0.00 })
createGlobalPropertyfa("cust134/lights/pp75_light_6",  {1, 0.77, 0.53, 2, 0.15, 0.5, 0.00, -0.98, -0.17})
dr_f_arr_get("pp75_light_1", "cust134/lights/pp75_light_1", 4)
dr_f_arr_get("pp75_light_2", "cust134/lights/pp75_light_2", 4)
dr_f_arr_get("pp75_light_3", "cust134/lights/pp75_light_3", 4)
dr_f_arr_get("pp75_light_4", "cust134/lights/pp75_light_4", 4)
dr_f_arr_get("pp75_light_5", "cust134/lights/pp75_light_5", 4)
dr_f_arr_get("pp75_light_6", "cust134/lights/pp75_light_6", 4)
------------- AP lights ------------------
createGlobalPropertyfa("cust134/lights/ap_lights_vars",  {10.00, 5.25, 1.75, 0.1, 0.3, 0.3, 0,   -1,   0})
dr_f_arr_get("ap_lights_brt", "cust134/lights/ap_lights_vars", 4)
----------- BM_azs_panel ----------------
createGlobalPropertyfa("cust134/lights/bm_azs_panel_1",  {1, 0.77, 0.53, 5, 0.2, 0.7, 0.49, -0.645, 0.587})
createGlobalPropertyfa("cust134/lights/bm_azs_panel_2",  {1, 0.77, 0.53, 4, 0.3, 0.7, 0, -1, 0})
createGlobalPropertyfa("cust134/lights/bm_azs_panel_2_ush",  {1, 0.77, 0.53, 5, 0.3, 0.7, 0, -1, 0})
createGlobalPropertyfa("cust134/lights/bm_azs_panel_3",  {1, 0.77, 0.53, 5, 0.6, 0.7, 0, -1, 0})

dr_f_arr_get("bm_azs_panel_1_brt", "cust134/lights/bm_azs_panel_1", 4) -- 4
dr_f_arr_get("bm_azs_panel_2_brt", "cust134/lights/bm_azs_panel_2", 4) -- 4
dr_f_arr_get("bm_azs_panel_2_ush_brt", "cust134/lights/bm_azs_panel_2_ush", 4) -- 4
dr_f_arr_get("bm_azs_panel_3_brt", "cust134/lights/bm_azs_panel_3", 4) -- 5

Cdr_i("bm_azs_panel_brt", "cust134/lights/bm_azs_panel_brt")
Cdref("ush_km_brt", "cust134/lights/ush_km_brt")
-------------Cabin flood light --------------
createGlobalPropertyfa("cust134/lights/cabin_flood_lght",  {10.00, 5.25, 1.75, 0.16, 5, 0, 0, -1, 0}) -- 2.53 2.44 2.20 0.16 4.25 0.00 -2.50 0.00 0.00
dr_f_arr_get("cabin_flood_lght_brt", "cust134/lights/cabin_flood_lght", 4) -- 4
Cdr_i("cabin_flood_light", "cust134/lights/cabin_flood_light")
createGlobalPropertyfa("cust134/lights/cabin_flood_lght_2", {10.00, 5.25, 1.75, 0.16, 5, 0, 0, -1, 0})
dr_f_arr_get("cabin_flood_lght_brt_2", "cust134/lights/cabin_flood_lght_2", 4) -- 4
Cdr_i("cabin_flood_light_2", "cust134/lights/cabin_flood_light_2")
createGlobalPropertyfa("cust134/lights/cabin_flood_lght_3", {2.53, 2.44, 2.20, 0.16, 5, 0, 0, -1, 0})
dr_f_arr_get("cabin_flood_lght_brt_3", "cust134/lights/cabin_flood_lght_3", 4) -- 4
Cdr_i("cabin_flood_light_3", "cust134/lights/cabin_flood_light_3")
createGlobalPropertyfa("cust134/lights/cabin_flood_lght_4", {2.53, 2.44, 2.20, 0.16, 5, 0, 0, -1, 0})
dr_f_arr_get("cabin_flood_lght_brt_4", "cust134/lights/cabin_flood_lght_4", 4) -- 4
Cdr_i("cabin_flood_light_4", "cust134/lights/cabin_flood_light_4")
-------------Motor_panel-------------------------------
createGlobalPropertyfa("cust134/lights/motor_panel_lght",  {1, 0.77, 0.53, 4, 0.1, 0.3, 0, -1, 0})
Cdref("electro_deice_panel_lght", "cust134/lights/electro_deice_panel_lght")
Cdref("pressure_motor_panel_lght", "cust134/lights/pressure_motor_panel_lght")
----------------- Reostat -----------
Cdref("ush_km_brt_sw", "cust134/lights/ush_km_brt_sw")
Cdref("instr_lights_copil_sw", "cust134/lights/instr_lights_copil_sw")
Cdref("console_light_brt_sw", "cust134/lights/console_light_brt_sw")
Cdref("right_panel_light_brt_sw", "cust134/lights/right_panel_light_brt_sw")
Cdref("left_panel_light_brt_sw", "cust134/lights/left_panel_light_brt_sw")
Cdref("instr_lights_cap_sw", "cust134/lights/instr_lights_cap_sw")
Cdref("instr_lights_mdl_sw", "cust134/lights/instr_lights_mdl_sw")
Cdref("ap_light_on_off_sw", "cust/t134/instruments/ap_light_on_off_sw")
Cdr_i("cabin_flood_light_sw", "cust134/lights/cabin_flood_light_sw")
Cdr_i("cabin_flood_light_sw_2", "cust134/lights/cabin_flood_light_sw_2")
Cdref("cabin_flood_light_sw_3", "cust134/lights/cabin_flood_light_sw_3")
Cdr_i("cabin_flood_light_sw_4", "cust134/lights/cabin_flood_light_sw_4")
Cdref("electro_deice_panel_lght_sw", "cust134/lights/electro_deice_panel_lght_sw")
Cdref("pressure_motor_panel_lght_sw", "cust134/lights/pressure_motor_panel_lght_sw")
Cdref("center_sw", "cust134/lights/center_sw") -- MINE
Cdref("oh_sw", "cust134/lights/oh_sw") -- MINE
Cdref("red_sw", "cust134/lights/red_sw") -- MINE

----------------------- Go-around ---------------
Cdr_i("go_around_light", "cust134/lights/go_around_light")
-------------------------------------------------
-- Cdr_i("lamp_check_knob", "cust134/lights/lamp_check_knob") -- in electro_syst.lua

dr_i_arr_get("left_engine_fire", "sim/cockpit2/annunciators/engine_fires", 1)
dr_i_arr_get("right_engine_fire", "sim/cockpit2/annunciators/engine_fires", 2)
dr_i("chip_detect", "sim/cockpit2/annunciators/chip_detect")
Cdr_i("fuel_filt_of_lh", "cust/t134/instruments/fuel_filt_of_lh")
Cdr_i("fuel_filt_of_rh", "cust/t134/instruments/fuel_filt_of_rh")
Cdr_i("tsa_inop_tab", "cust/t134/instruments/tsa_inop_tab")

local start_tm_var = 0
local cnt_tm_var = 0

local time_start = 0
-- TODO выключить оверрайды в onModuleDone()  !!!!!!!!!!!!!!
local strobe_time = 1.0
--local strobe_offset = 1
local beacons1 = 0   
local beacons2 = 0
--local strobe_offset = 0.2 -- 0.2 

--local init_lag_beac_strb = 0

local gear_pos_flg = 0
local warn_gear_flg = 0
local gear_tmr = 0
local flash_mark = 0

local APU_caution_tab_flg = 0
local caution_lght_count = 0

----------------- APU -----------------------
Cdr_i("APU_on_mode", "cust/t134/instruments/APU_on_mode")
Cdr_i("APU_oil_prs_low_tab", "cust/t134/instruments/APU_oil_prs_low_tab")
--Cdr_i("APU_temp_high_tab", "cust/t134/instruments/APU_temp_high_tab") -- in electro_sys.lua 
dr_i("rel_apu_fire", "sim/operation/failures/rel_apu_fire")
Cdr_i("apu_fire_lamp", "cust134/lights/apu_fire_lamp")
Cdr_i("apu_rot_high_tab", "cust134/lights/apu_rot_high_tab")
--------------- ENGN tabs ---------------
Cdr_i("left_ENGN_oil_prs_low_tab", "cust/t134/instruments/left_ENGN_oil_prs_low_tab")
Cdr_i("right_ENGN_oil_prs_low_tab", "cust/t134/instruments/right_ENGN_oil_prs_low_tab")
Cdr_i("check_left_engn_lmp", "cust/t134/instruments/check_left_engn_lmp")
Cdr_i("check_right_engn_lmp", "cust/t134/instruments/check_right_engn_lmp")
Cdr_i("rotation_starter_high_LH", "cust134/lights/rotation_starter_high_LH")
Cdr_i("rotation_starter_high_RH", "cust134/lights/rotation_starter_high_RH")

--------------- Caution light button ------------
Cdr_i("caution_mdl_lmp", "cust/t134/instruments/caution_mdl_lmp")
Cdr_i("caution_mdl_btn", "cust/t134/instruments/caution_mdl_btn")

Cdr_i("engn_fire_left_lght", "cust/t134/instruments/engn_fire_left_lght")
Cdr_i("engn_fire_right_lght", "cust/t134/instruments/engn_fire_right_lght")
Cdr_i("apu_fire_lght", "cust/t134/instruments/apu_fire_lght")


--Cdr_i("ssos_lmp", "cust/t134/instruments/ssos_lmp") -- in systems.lua

Cdr_i("caution_lamp_state", "cust/t134/instruments/caution_lamp_state")

Cdr_i("overforse_lamp", "cust/t134/instruments/overforse_lamp")


local caution_lmp_define = 0


------------- Comands------------

sasl.createCommand("SCS/t134/commands/caution_button_off", "Caution button off")
caution_button_off = sasl.findCommand("SCS/t134/commands/caution_button_off")
function caut_but_off(phase)
  if phase == SASL_COMMAND_BEGIN then
  end 
  if phase == SASL_COMMAND_CONTINUE then
    set(caution_mdl_btn, 1)
  end
  if phase == SASL_COMMAND_END then
    set(caution_mdl_btn, 0)
    set(caution_but_flg, 1)
    set(caution_mdl_lmp, 0)

    set(caution_lamp_state, get(cross_tie_lamp) + get(fuel_limit__lmp) + get(v_500_light) + get(engn_fire_left_lght) + 
    get(engn_fire_right_lght) + get(apu_fire_lght) + get(overspeed_pilot) + get(check_left_engn_lmp) +
    get(check_right_engn_lmp) + get(ssos_lmp) + get(ice_detected_lhtboard) +
    get(desc_hight_lmp) + get(lost_contr_AGD_tab) )
  end
  return 1 
end
sasl.registerCommandHandler(caution_button_off, 1, caut_but_off)

      ------ all fold/relis ---------
sasl.createCommand("SCS/t134/commands/all_headlights_release", "all headlights release")
all_headlights_release = sasl.findCommand("SCS/t134/commands/all_headlights_release")
slider_22 = sasl.findCommand("sim/operation/slider_22")
slider_21 = sasl.findCommand("sim/operation/slider_21")

function all_lt_rel(phase)
    if phase == SASL_COMMAND_BEGIN then
        if get(dply_fs_lmp_sw) == 0 then
            set(dply_fs_lmp_sw, 2)
        elseif get(dply_fs_lmp_sw) == 2 then 
            set(dply_fs_lmp_sw, 0) end

        if get(dply_wing_lmp_sw) == 0 then
            set(dply_wing_lmp_sw, 2) 
        elseif get(dply_wing_lmp_sw) == 2 then
            set(dply_wing_lmp_sw, 0)  end
    end 
    if phase == SASL_COMMAND_END then
        if get(electro_main_network_flag) == 1 then 
            if get(dply_fs_lmp_sw) == 2 then
                set(custom_slider_on_22, 0)
            end
            if get(dply_wing_lmp_sw) == 2 then
                set(custom_slider_on_21, 0) 
            end
        end
    end
    return 1
end
sasl.registerCommandHandler(all_headlights_release, 1, all_lt_rel)

sasl.createCommand("SCS/t134/commands/all_headlights_fold", "all headlights fold")
all_headlights_fold = sasl.findCommand("SCS/t134/commands/all_headlights_fold")
function all_lt_fold(phase)
    if phase == SASL_COMMAND_BEGIN then
        if get(dply_fs_lmp_sw) == 0 then
            set(dply_fs_lmp_sw, 1)
        elseif get(dply_fs_lmp_sw) == 1 then
            set(dply_fs_lmp_sw, 0) end

        if get(dply_wing_lmp_sw) == 0 then
            set(dply_wing_lmp_sw, 1)
        elseif get(dply_wing_lmp_sw) == 1 then
            set(dply_wing_lmp_sw, 0) end
    end 
    if phase == SASL_COMMAND_END then
        if get(electro_main_network_flag) == 1 then     
            if get(dply_fs_lmp_sw) == 1 then
                set(custom_slider_on_22, 1)
            end
            if get(dply_wing_lmp_sw) == 1 then
                set(custom_slider_on_21, 1)
            end
        end
    end
    return 1
end
sasl.registerCommandHandler(all_headlights_fold, 1, all_lt_fold)

sasl.createCommand("SCS/t134/commands/fuse_lght_release", "fuse light release")
fuse_lght_release = sasl.findCommand("SCS/t134/commands/fuse_lght_release")
--slider_22 = sasl.findCommand("sim/operation/slider_22")
function fs_lt_depl(phase)
	if phase == SASL_COMMAND_BEGIN then
		if get(dply_fs_lmp_sw) == 0 then
			set(dply_fs_lmp_sw, 2) end
		if get(dply_fs_lmp_sw) == 1 then
			set(dply_fs_lmp_sw, 0) end
	end 
	if phase == SASL_COMMAND_END then
		if get(electro_main_network_flag) == 1 then	
			if get(dply_fs_lmp_sw) == 2 then
				set(custom_slider_on_22, 0)
            
			end
		end
	end
	return 1 
end
sasl.registerCommandHandler(fuse_lght_release, 1, fs_lt_depl)

sasl.createCommand("SCS/t134/commands/fuse_lght_fold", "fuse light fold")
fuse_lght_fold = sasl.findCommand("SCS/t134/commands/fuse_lght_fold")
function fs_lt_fold(phase)
	if phase == SASL_COMMAND_BEGIN then
		if get(dply_fs_lmp_sw) == 0 then
			set(dply_fs_lmp_sw, 1) end
		if get(dply_fs_lmp_sw) == 2 then
			set(dply_fs_lmp_sw, 0) end
	end 
	if phase == SASL_COMMAND_END then
		if get(electro_main_network_flag) == 1 then		
			if get(dply_fs_lmp_sw) == 1 then
				set(custom_slider_on_22, 1)
                --commandOnce(slider_22) 
			end
		end
	end
	return 1 
end
sasl.registerCommandHandler(fuse_lght_fold, 1, fs_lt_fold)

sasl.createCommand("SCS/t134/commands/wings_lght_release", "wings lght release")
wings_lght_release = sasl.findCommand("SCS/t134/commands/wings_lght_release")
--slider_21 = sasl.findCommand("sim/operation/slider_21")
function wing_lt_depl(phase)
	if phase == SASL_COMMAND_BEGIN then
		if get(dply_wing_lmp_sw) == 0 then
			set(dply_wing_lmp_sw, 2)
        end
		if get(dply_wing_lmp_sw) == 1 then
			set(dply_wing_lmp_sw, 0) 
		end
	end 
	if phase == SASL_COMMAND_END then
		if get(electro_main_network_flag) == 1 then		
			if get(dply_wing_lmp_sw) == 2 then
				set(custom_slider_on_21, 0)
                --commandOnce(slider_21) 
			end
		end
	end
	return 1 
end
sasl.registerCommandHandler(wings_lght_release, 1, wing_lt_depl)

sasl.createCommand("SCS/t134/commands/wings_lght_fold", "wings lght fold")
wings_lght_fold = sasl.findCommand("SCS/t134/commands/wings_lght_fold")
function wing_lt_fold(phase)
	if phase == SASL_COMMAND_BEGIN then
		if get(dply_wing_lmp_sw) == 0 then
			set(dply_wing_lmp_sw, 1) 
		end
		if get(dply_wing_lmp_sw) == 2 then
			set(dply_wing_lmp_sw, 0) 
		end
	end 
	if phase == SASL_COMMAND_END then
		if get(electro_main_network_flag) == 1 then		
			if get(dply_wing_lmp_sw) == 1 then
				set(custom_slider_on_21, 1)
                --commandOnce(slider_21) 
			end
		end
	end
	return 1 
end
sasl.registerCommandHandler(wings_lght_fold, 1, wing_lt_fold)

sasl.createCommand("SCS/t134/commands/taxi_headlights_on_of", "taxi - all headlights on/of toggle")
taxi_headlights_on_of = sasl.findCommand("SCS/t134/commands/taxi_headlights_on_of")
function taxi_hdlights_on_of(phase)
    if phase == SASL_COMMAND_BEGIN then
        if get(on_off_fuse_lmp_sw) == 0 then
            set(on_off_fuse_lmp_sw, 1)
        else set(on_off_fuse_lmp_sw, 0)
        end
        if get(on_off_wings_lmp_sw) == 0 then
            set(on_off_wings_lmp_sw, 1)
        else set(on_off_wings_lmp_sw, 0)
        end
    end 
    if phase == SASL_COMMAND_END then
        if get(electro_main_network_flag) == 1 then
        end
    end
    return 1 
end
sasl.registerCommandHandler(taxi_headlights_on_of, 1, taxi_hdlights_on_of)

sasl.createCommand("SCS/t134/commands/tof_headlights_on_of", "takeoff - all headlights on/of toggle")
tof_headlights_on_of = sasl.findCommand("SCS/t134/commands/tof_headlights_on_of")
function tof_hdlights_on_of(phase)
    if phase == SASL_COMMAND_BEGIN then
        if get(on_off_fuse_lmp_sw) == 0 then
            set(on_off_fuse_lmp_sw, -1)
        else set(on_off_fuse_lmp_sw, 0)
        end
        if get(on_off_wings_lmp_sw) == 0 then
            set(on_off_wings_lmp_sw, -1)
        else set(on_off_wings_lmp_sw, 0)
        end
    end 
    if phase == SASL_COMMAND_END then
        if get(electro_main_network_flag) == 1 then
        end
    end
    return 1 
end
sasl.registerCommandHandler(tof_headlights_on_of, 1, tof_hdlights_on_of)

----------------------------------------------------------

flag_lamp_state = false
gs_mode_auto_flag = 0


function update()
    --------- some check lamps -------------
    if get(electro_emergency_network_flag) == 1 then
        if (get(lamp_check_knob) == 1 or get(lamp_check_knob_RH) == 1) then
            if get(anop_AT_lmp) == 0 then
                set(anop_AT_lmp, 1)
            end
            if get(take_roll_lmp) == 0 then
                set(take_roll_lmp, 1)
            end
            if get(take_bank_lmp) == 0 then
                set(take_bank_lmp, 1)
            end
            if get(go_around_light) == 0 then
                set(go_around_light, 1)
            end
            if get(fly_manual) == 0 then
                set(fly_manual, 1)
            end
            if get(desc_hight_lmp) == 0 then
                set(desc_hight_lmp, 1)
            end
            if get(desc_hight_lmp_cp) == 0 then
                set(desc_hight_lmp_cp, 1)
            end
            if get(iso_lamp) == 0 then
                set(iso_lamp, 1)
            end
            if get(inn_marker_lamp) == 0 then
                set(inn_marker_lamp, 1)
            end
            if get(mid_marker_lamp) == 0 then
                set(mid_marker_lamp, 1)
            end
            if get(out_marker_lamp) == 0 then
                set(out_marker_lamp, 1)
            end
            if get(stab_dice_lhtboard) == 0 then
                set(stab_dice_lhtboard, 1)
            end
            if get(ice_detected_lhtboard) == 0 then
            end
            if get(wx_400_lamp) == 0 then
                set(wx_400_lamp, 1)
            end
            if get(rn_5_lamp) == 0 then
                set(rn_5_lamp, 1)
            end
            if get(overforse_lamp) == 0 then
                set(overforse_lamp, 1)
            end
            if get(ssos_lmp) == 0 then
                set(ssos_lmp, 1)
            end

        end
    end

    if get(electro_emergency_network_flag) == 1 then
        if get(g_limit) >= 2 then
            set(overforse_lamp, 1)
        else
            set(overforse_lamp, 0)
        end
    else
       set(overforse_lamp, 0)
    end

    if get(electro_onboard_flag) == 1 then
        if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then    
            set(out_marker_lamp, get(outer_marker_lit))
            set(mid_marker_lamp, get(middle_marker_lit))
            set(inn_marker_lamp, get(inner_marker_lit))
        end
    end

      ----------- Cautoin button --------
    if get(electro_onboard_flag) == 1 then
      --[[if (get(cross_tie_lamp) == 1 or get(fuel_limit__lmp) == 1 
        or get(v_500_light) == 1 or get(engn_fire_left_lght) == 1 or get(engn_fire_right_lght) == 1 
        or get(apu_fire_lght) == 1 or get(overspeed_pilot) == 1 or get(check_left_engn_lmp) == 1
        or get(check_right_engn_lmp) == 1 or get(ssos_lmp) == 1 or get(ice_detected_lhtboard) == 1
        or get(desc_hight_lmp) == 1 or get(lost_contr_AGD_tab) == 1)  then--]]
        if get(TOGA_status) == 2 and get(autopilot_mode) == 2 then
            set(go_around_light, 1)
        else set(go_around_light, 0)
        end

        ----------- bleed air on/off ------
        if get(bleed_air_mode) > 0 then
            set(bleed_air_on_off, 1)
            set(bleed_off_lamp, 0)
        else set(bleed_air_on_off, 0)
            set(bleed_off_lamp, 1)
        end
        --------- fire engn ---------
        if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then
            if get(left_engine_fire) == 1 then
                set(engn_fire_left_lght, 1)
            else
                set(engn_fire_left_lght, 0)
            end
            if get(right_engine_fire) == 1 then
                set(engn_fire_right_lght, 1)
            else
                set(engn_fire_right_lght, 0)
            end

            if get(rel_apu_fire) == 6 then 
                set(apu_fire_lamp, 1)
            else
                set(apu_fire_lamp, 0)
            end
            set(rotation_starter_high_LH, 0)
            set(rotation_starter_high_RH, 0)
        else
            set(engn_fire_left_lght, 1)
            set(engn_fire_right_lght, 1)
            set(apu_fire_lamp, 1)
            set(rotation_starter_high_LH, 1)
            set(rotation_starter_high_RH, 1) 
        end

        ----------- check_engn_lmp -------
        if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then
            if get(left_ENGN_oil_prs_low_tab) == 1 or get(left_vib_high_tab) == 1 or
                get(left_engn_chips_inoil_lmp) == 1 then
                set(check_left_engn_lmp, 1)
            else set(check_left_engn_lmp, 0)
            end

            if get(right_ENGN_oil_prs_low_tab) == 1 or get(right_vib_high_tab) == 1 or
                get(right_engn_chips_inoil_lmp) == 1 then
                set(check_right_engn_lmp, 1)
            else set(check_right_engn_lmp, 0)
            end
        else
            set(check_left_engn_lmp, 1)
            set(check_right_engn_lmp, 1)
        end
         -----------------------------right
        caution_lmp_define = get(cross_tie_lamp) + get(fuel_limit__lmp) + get(v_500_light) + get(engn_fire_left_lght) + 
          get(engn_fire_right_lght) + get(apu_fire_lght) + get(overspeed_pilot) + get(check_left_engn_lmp) +
          get(check_right_engn_lmp) + get(ssos_lmp) + get(ice_detected_lhtboard) +
          get(desc_hight_lmp) + get(lost_contr_AGD_tab) + get(lamp_check_knob) + 
          get(lamp_check_knob_RH) + get(AoA_tesing_flg)

        if caution_lmp_define > get(caution_lamp_state) then
           set(caution_but_flg, 0)
            if get(caution_but_flg) == 0 then    
                if caution_lght_count <= 31 then
                    caution_lght_count = caution_lght_count + 1
                    if caution_lght_count > 0 and caution_lght_count <= 15 then
                        set(caution_mdl_lmp, 1)
                    else set(caution_mdl_lmp, 0)
                    end
                else caution_lght_count = 0
                end
            end
        else set(caution_mdl_lmp, 0)
        end
        if caution_lmp_define == 0  then
            set(caution_lamp_state, 0)
            set(caution_mdl_lmp, 0)
            set(caution_but_flg, 0)
        end
--[[sasl.logInfo("++++++++++++++ caution_lght_count :"..caution_lght_count)
sasl.logInfo("++++++++++++++ caution_but_flg :"..get(caution_but_flg))--]]
    else set(caution_mdl_lmp, 0)
        set(bleed_air_on_off, 0)
        set(bleed_off_lamp, 0)
        set(apu_fire_lamp, 0)
        set(rotation_starter_high_LH, 0)
        set(rotation_starter_high_RH, 0)
    end

        if get(nav_lights_on) == 1 then
           set(nav_light_right_brt, 0.6)
           set(nav_light_left_brt, 0.6)
        else set(nav_light_right_brt, 0)
           set(nav_light_left_brt, 0)
        end

        if get(electro_onboard_flag) == 1 then
            if get(cabin_flood_light_sw) == 1 then
            set(cabin_flood_lght_brt, 0.16)
            set(cabin_flood_light, 1)
            else set(cabin_flood_lght_brt, 0)
                set(cabin_flood_light, 0)
            end 
        if get(electro_onboard_flag) == 1 then
            if get(cabin_flood_light_sw_2) == 1 then
            set(cabin_flood_lght_brt_2, 0.16)
            set(cabin_flood_light_2, 1)
            else set(cabin_flood_lght_brt_2, 0)
                set(cabin_flood_light_2, 0)
            end		
	    if get(electro_onboard_flag) == 1 then
            if get(cabin_flood_light_sw_3) == 1 then
            set(cabin_flood_lght_brt_3, 0.16)
            set(cabin_flood_light_3, 1)
            else set(cabin_flood_lght_brt_3, 0)
                set(cabin_flood_light_3, 0)
            end 
			end
	    if get(electro_onboard_flag) == 1 then
            if get(cabin_flood_light_sw_4) == 1 then
            set(cabin_flood_lght_brt_4, 0.16)
            set(cabin_flood_light_4, 1)
            else set(cabin_flood_lght_brt_4, 0)
                set(cabin_flood_light_4, 0)
            end 
            end
		end

            if get(bm_azs_panel_brt) == 1 then
                set(bm_azs_panel_2_brt, 4)
                set(bm_azs_panel_3_brt, 5)
            else set(bm_azs_panel_2_brt, 0)
                set(bm_azs_panel_3_brt, 0)
            end

            set(ush_km_brt, get(ush_km_brt_sw))
            set(instr_lights_copil, get(instr_lights_copil_sw))
            set(console_light_brt, get(console_light_brt_sw))
            set(right_panel_light_brt, get(right_panel_light_brt_sw))
            set(left_panel_light_brt, get(left_panel_light_brt_sw))
            set(instr_lights_cap, get(instr_lights_cap_sw))
			set(center, get(center_sw)) --MINE
			set(oh, get(oh_sw)) --MINE
			set(red, get(red_sw)) --MINE
            set(instr_lights_mdl, get(instr_lights_mdl_sw))
            set(ap_light_on_off, get(ap_light_on_off_sw))
            set(cabin_flood_light, get(cabin_flood_light_sw))
			set(cabin_flood_light_2, get(cabin_flood_light_sw_2))
			set(cabin_flood_light_3, get(cabin_flood_light_sw_3))
			set(cabin_flood_light_4, get(cabin_flood_light_sw_4))
            set(electro_deice_panel_lght, get(electro_deice_panel_lght_sw))
            set(pressure_motor_panel_lght, get(pressure_motor_panel_lght_sw))

            set(bm_azs_panel_2_ush_brt, get(ush_km_brt) * 4)
            set(bm_azs_panel_1_brt, get(ush_km_brt) * 4)

            set(ovehead_1_brt, get(overh_radiopanel_brt) * 4)
            set(ovehead_2_brt, get(overh_radiopanel_brt) * 4)
            set(ovehead_3_brt, get(overh_radiopanel_brt) * 4)
            set(ovehead_4_brt, get(overh_radiopanel_brt) * 2)
            set(ovehead_5_brt, get(overh_radiopanel_brt) * 2)
            set(ovehead_6_brt, get(overh_radiopanel_brt) * 2)
            set(radiopanel_KS_1_brt, get(overh_radiopanel_brt) * 4)
            set(radiopanel_KS_2_brt, get(overh_radiopanel_brt) * 4) 
            set(radiopanel_AZS_1_brt, get(overh_radiopanel_brt) * 4)
            set(radiopanel_AZS_2_brt, get(overh_radiopanel_brt) * 4)
            set(radiopanel_AZS_3_brt, get(overh_radiopanel_brt) * 4)
        
        
            set(toppanel_1_brt, get(toppanel_brt) * 5)
            set(toppanel_2_brt, get(toppanel_brt) * 5)
            set(toppanel_3_brt, get(toppanel_brt) * 5)
        
            set(console_light_1_brt, get(console_light_brt) * 1)
            set(console_light_2_brt, get(console_light_brt) * 12)
            set(console_light_3_brt, get(console_light_brt) * 12)
            set(console_light_7_brt, get(console_light_brt) * 8)
            set(console_light_8_brt, get(console_light_brt) * 8)
            set(console_light_9_brt, get(console_light_brt) * 1)
            set(console_light_10_brt, get(console_light_brt) * 8)
            set(console_light_11_brt, get(console_light_brt) * 5) -- 3  
            set(console_light_at_1_brt, get(console_light_brt) * 4)
            set(console_light_at_2_brt, get(console_light_brt) * 4) -- 8
        
            set(panel_left_light_1_brt, get(left_panel_light_brt) * 1)
            set(panel_right_light_1_brt, get(right_panel_light_brt) * 1)
        
	       set(panel_top_light_3_brt_cap, get(panel_top_light_1_brt_cap))
	       set(panel_top_light_2_brt_cap, get(panel_top_light_1_brt_cap))
	       set(panel_top_light_1_brt_cap, get(instr_lights_cap) * 1)
		   
		   set(center_brt, get(center) * 1) --MINE
		   
		   set(oh_brt, get(oh) * 1) --MINE
		   
		   set(red_brt, get(red) * 4) --MINE
        
            set(panel_top_light_2_brt_mdl, get(instr_lights_mdl) * 8)
        
            set(panel_top_light_1_brt_cplt, get(instr_lights_copil) * 1)
            set(panel_top_light_2_brt_cplt, get(instr_lights_copil) * 1)
        
	       set(pp75_light_1, get(instr_lights_cap) * 2)
	       set(pp75_light_2, get(instr_lights_cap) * 2)
	       set(pp75_light_3, get(instr_lights_cap) * 2)
        
	       set(pp75_light_4, get(instr_lights_copil) * 2)
	       set(pp75_light_5, get(instr_lights_copil) * 2)
	       set(pp75_light_6, get(instr_lights_copil) * 2)
        
	       set(ap_lights_brt, get(ap_light_on_off) * 0.2) -- AP lights
       else set(cabin_flood_lght_brt, 0)
			set(cabin_flood_lght_brt_2, 0)
			set(cabin_flood_lght_brt_3, 0)
			set(cabin_flood_lght_brt_4, 0)
            set(bm_azs_panel_2_brt, 0)
            set(bm_azs_panel_3_brt, 0)
            set(bm_azs_panel_2_ush_brt, 0)
            set(bm_azs_panel_1_brt, 0)
            set(ovehead_1_brt, 0)
            set(ovehead_2_brt, 0)
            set(ovehead_3_brt, 0)
            set(ovehead_4_brt, 0)
            set(ovehead_5_brt, 0)
            set(ovehead_6_brt, 0)
            set(radiopanel_KS_1_brt, 0)
            set(radiopanel_KS_2_brt, 0) 
            set(radiopanel_AZS_1_brt, 0)
            set(radiopanel_AZS_2_brt, 0)
            set(radiopanel_AZS_3_brt, 0)
        
            set(toppanel_1_brt, 0)
            set(toppanel_2_brt, 0)
            set(toppanel_3_brt, 0)
        
            set(console_light_1_brt, 0)
            set(console_light_2_brt, 0)
            set(console_light_3_brt, 0)
            set(console_light_7_brt, 0)
            set(console_light_8_brt, 0)
            set(console_light_9_brt, 0)
            set(console_light_10_brt, 0)
            set(console_light_11_brt, 0) -- 3  
            set(console_light_at_1_brt, 0)
            set(console_light_at_2_brt, 0) -- 8
        
            set(panel_left_light_1_brt, 0)
            set(panel_right_light_1_brt, 0)
        
           set(panel_top_light_3_brt_cap, 0)
           set(panel_top_light_2_brt_cap, 0)
           set(panel_top_light_1_brt_cap, 0)
        
            set(panel_top_light_2_brt_mdl, 0)
        
            set(panel_top_light_1_brt_cplt, 0)
            set(panel_top_light_2_brt_cplt, 0)
        
           set(pp75_light_1, 0)
           set(pp75_light_2, 0)
           set(pp75_light_3, 0)
        
           set(pp75_light_4, 0)
           set(pp75_light_5, 0)
           set(pp75_light_6, 0)
        
           set(ap_lights_brt, 0) -- AP lights

           set(instr_lights_mdl, 0)
           set(instr_lights_cap, 0)
		   set(center,0) -- MINE
		   set(center_brt,0) -- MINE
		   set(oh,0) -- MINE
		   set(oh_brt,0) -- MINE
		   set(red,0) -- MINE
		   set(red_brt,0) -- MINE
		  
           set(instr_lights_copil, 0)
           set(bm_panel_lights, 0)
           set(cabin_flood_light, 0)
		   set(cabin_flood_light_2, 0)
		   set(cabin_flood_light_3, 0)
		   set(cabin_flood_light_4, 0)
           set(console_light_brt, 0)
           set(left_panel_light_brt, 0)
           set(right_panel_light_brt, 0)
           set(ush_km_brt, 0)
           set(ap_light_on_off, 0)
           set(electro_deice_panel_lght, 0)
           set(pressure_motor_panel_lght, 0)
       end
	------- APU oil press ----------
	if get(electro_emergency_network_flag) == 1 then
		--[[if get(APU_N1) < 26 and get(APU_main_sw) == 1 then
			set(APU_oil_prs_low_tab, 1)
		else set(APU_oil_prs_low_tab, 0)
		end--]]
        if get(lamp_control_MP_knob) == 0 then
            set(fuel_filt_of_lh, 0)
            set(fuel_filt_of_rh, 0)
            set(tsa_inop_tab, 0)
            set(APU_oil_prs_low_tab, 0)
            set(apu_rot_high_tab, 0)
    		if get(oil_prs_lh) < 2.5 then
    			set(left_ENGN_oil_prs_low_tab, 1)
    		else set(left_ENGN_oil_prs_low_tab, 0)
    		end
    		if get(oil_prs_rh) < 2.5 then
    			set(right_ENGN_oil_prs_low_tab, 1)
    		else set(right_ENGN_oil_prs_low_tab, 0)
    		end
            if get(chip_detect) == 1 then
                set(left_engn_chips_inoil_lmp, 1)
                set(right_engn_chips_inoil_lmp, 1)
            else
                set(left_engn_chips_inoil_lmp, 0)
                set(right_engn_chips_inoil_lmp, 0)
            end
        else
            set(left_ENGN_oil_prs_low_tab, 1)
            set(right_ENGN_oil_prs_low_tab, 1)
            set(left_engn_chips_inoil_lmp, 1)
            set(right_engn_chips_inoil_lmp, 1)
            set(APU_oil_prs_low_tab, 1)
            set(fuel_filt_of_lh, 1)
            set(fuel_filt_of_rh, 1)
            set(tsa_inop_tab, 1)
            set(apu_rot_high_tab, 1)
        end
	else set(APU_oil_prs_low_tab, 0) set(left_ENGN_oil_prs_low_tab, 0) set(right_ENGN_oil_prs_low_tab, 0)
	end
-------------------------------------------------
    if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then	
        if  get(ap_onoff) == 1 and get(electro_emergency_network_flag) == 1 then -- get(autopilot_mode) > 0 and
    		if (get(pt_1500c_volt) < 36 or get(stu_on) == 0) and get(test_SVK_flag) == 0 then --get(rel_servo_elev) == 6 or
                set(inop_pitch_lmp, 1)
    		elseif (get(pt_1500c_volt) >= 36 or get(stu_on) == 1) and get(test_SVK_flag) == 0 then --get(rel_servo_elev) == 0 or
                if get(rel_servo_elev) == 6 then
                    set(inop_pitch_lmp, 1)
                else
                    set(inop_pitch_lmp, 0)
                end
    		end
    	else set(inop_pitch_lmp, 0)
    	end
   	
        if get(ap_onoff) == 1 and get(electro_emergency_network_flag) == 1 then -- get(autopilot_mode) > 0 and
    		if (get(pt_1500c_volt) < 36 or get(stu_on) == 0) and get(test_SVK_flag) == 0 then --get(rel_servo_ailn) == 6 or
                set(inop_roll_lmp, 1)
    		elseif (get(pt_1500c_volt) >= 36 or get(stu_on) == 1) and get(test_SVK_flag) == 0 then --get(rel_servo_ailn) == 0 or
                if get(rel_servo_ailn) == 6 or get(rel_servo_rudd) == 6 then
                    set(inop_roll_lmp, 1)
                else
                    set(inop_roll_lmp, 0)
                end
    		end
    	else set(inop_roll_lmp, 0)
    	end
    elseif get(electro_emergency_network_flag) == 1 and (get(lamp_check_knob) == 1 or get(lamp_check_knob_RH) == 1) then
        set(inop_roll_lmp, 1)
        set(inop_pitch_lmp, 1)
    end
	--[[if get(at_power) == 1 and get(at_spd_set_failure_flag) == 1 then
		set(anop_AT_lmp, 1)
	else set(anop_AT_lmp, 0)
	end--]]


		-------------- APU -----------------------
		if get(electro_onboard_flag) == 1 then
    		if get(lamp_control_MP_knob) == 0 then    	
                if get(APU_N1_percent) > 94 then
    				set(APU_on_mode, 1)
    			else set(APU_on_mode, 0) 
    			end
            else
                set(APU_on_mode, 1)
            end
		else set(APU_on_mode, 0)
		end

        if get(APU_temp_set) > 745 then
            APU_caution_tab_flg = APU_caution_tab_flg + 1
            if APU_caution_tab_flg > 15 then
                set(APU_temp_high_tab, 1)
                APU_caution_tab_flg = 0
            end
        end
	--------------- V 500 kg --------------------------
	if get(electro_emergency_network_flag) == 1 then
    	if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then	
            if get(fuel_tank_7_kg) + get(fuel_tank_6_kg) > 320 then
    			set(v_500_light, 1)
    		else set(v_500_light, 0)
    		end
        else
            set(v_500_light, 1)
        end
	else set(v_500_light, 0) 
	end
	---------------- AP chanel lights -------------------
	if get(pt_1500c_volt) > 35 then	
		if get(ap_onoff) == 1 and get(rel_servo_elev) ~= 6 and get(autopilot_mode) == 2 then
			set(ap_longl_chl_light, 1)
		else set(ap_longl_chl_light, 0)
		end
		if get(ap_onoff) == 1 and get(rel_servo_ailn) ~= 6 and 
        get(rel_servo_rudd) ~= 6 and get(autopilot_mode) == 2 then
			set(ap_side_chl_light, 1)
		else set(ap_side_chl_light, 0)
		end
	else set(ap_longl_chl_light, 0) set(ap_side_chl_light, 0)
	end
	---------------- ISO light --------------------------
    	if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then
        	if 	get(ap_onoff) == 1 then
    			if get(pt_1500c_volt) > 35 then
    				if get(radio_altimeter_height_ft_pilot) <= 196.85 and (get(take_bank_lmp) == 1 or get(take_roll_lmp) == 1 
    				or get(rel_servo_ailn) == 6 or get(rel_servo_elev) == 6 or get(stu_on) == 0) and get(test_SVK_flag) == 0  then
    					flash_mark = flash_mark + 1 
                        if flash_mark > 0 and flash_mark <= 34 then
    						set(iso_lamp, 1)
    					elseif flash_mark > 34 and flash_mark <= 68 then
    						set(iso_lamp, 0)
    					end
    					if flash_mark > 68 then
    						flash_mark = 0
    					end
    				elseif get(radio_altimeter_height_ft_pilot) > 196.85 and (get(take_bank_lmp) == 0 or get(take_roll_lmp) == 0 
                    or get(rel_servo_ailn) == 0 or get(rel_servo_elev) == 0 or get(stu_on) == 1) and get(test_SVK_flag) == 0  then
                        set(iso_lamp, 0)
    				end
    			else set(iso_lamp, 0)
    			end
    		else set(iso_lamp, 0)
    		end
        end

	--------------- landing light --------------------------
			if get(electro_main_network_flag) == 1 then
				if get(dply_fs_lmp_sw) == 0 then
					set(dply_fs_motor_amps, 0)
				else set(dply_fs_motor_amps, 5.2)
				end
				if get(dply_wing_lmp_sw) == 0 then
					set(dply_wing_motor_amps, 0)
				else set(dply_wing_motor_amps, 5.2)
				end
			else set(dply_fs_motor_amps, 0) set(dply_wing_motor_amps, 0)
			end

			if get(electro_main_network_flag) == 1 then
				if get(on_off_wings_lmp_sw) == 0 then
					set(landing_lights_switch_wing, 0)
					set(wings_RHlamp_brt, get(wings_land_lt_brt_ratio) * 1) -- * 0
					set(wings_LHlamp_brt, get(wings_land_lt_brt_ratio) * 1) -- * 0
					set(wings_lamp_land_amps, 0)
				elseif get(on_off_wings_lmp_sw) == -1 then
				    set(landing_lights_switch_wing, 1)
				    set(wings_RHlamp_brt, get(wings_land_lt_brt_ratio) * 1)
					set(wings_LHlamp_brt, get(wings_land_lt_brt_ratio) * 1)
				    set(wings_RHlamp_param_full, {30, 18, 5, 0.3, 556, 0.989, -0.08, -0.08, -0.89}, 1, 9)
  					set(wings_LHlamp_param_full, {30, 18, 5, 0.3, 556, 0.989, 0.08, -0.08, -0.89}, 1, 9)
  					set(wings_lamp_land_amps, 23)
				end		
	
				if get(on_off_fuse_lmp_sw) == 0 then
					set(landing_lights_switch_fuse, 0)
					set(fuse_RHlamp_brt, get(fuse_land_lt_brt_ratio) * 1)
				    set(fuse_LHlamp_brt, get(fuse_land_lt_brt_ratio) * 1)
				    set(fuse_lamp_land_amps, 0)
				elseif get(on_off_fuse_lmp_sw) == -1 then 
					set(landing_lights_switch_fuse, 1)
					set(fuse_RHlamp_brt, get(fuse_land_lt_brt_ratio) * 1)
				    set(fuse_LHlamp_brt, get(fuse_land_lt_brt_ratio) * 1)
					set(fuse_RHlamp_param_full, {30, 18, 5, 0.3, 556, 0.989, -0.08, -0.08, -0.89}, 1, 9) -- -0.13
  					set(fuse_LHlamp_param_full, {30, 18, 5, 0.3, 556, 0.989, 0.08, -0.08, -0.89}, 1, 9)  -- 0.13
  					set(fuse_lamp_land_amps, 23)
				end
			
	--------------- taxi light ----------------------------
  				if get(on_off_wings_lmp_sw) == 0 then
  					set(landing_lights_switch_wing, 0)
  					set(wings_RHlamp_brt, get(wings_land_lt_brt_ratio) * 1)
					set(wings_LHlamp_brt, get(wings_land_lt_brt_ratio) * 1)
					set(wings_lamp_taxi_amps, 0)
  				elseif get(on_off_wings_lmp_sw) == 1 then
  					 set(landing_lights_switch_wing, 1)
  					 set(wings_RHlamp_brt, get(wings_land_lt_brt_ratio) * 1)
					 set(wings_LHlamp_brt, get(wings_land_lt_brt_ratio) * 1)
  					 set(wings_RHlamp_param_full, {8, 7, 4, 0.1, 350, 0.96592, -0.13, -0.08, -0.89}, 1, 9)
  					 set(wings_LHlamp_param_full, {8, 7, 4, 0.1, 350, 0.96592,  0.13, -0.08, -0.89}, 1, 9)
  					 set(wings_lamp_taxi_amps, 13)
				end
				if get(on_off_fuse_lmp_sw) == 0 then
  					 set(landing_lights_switch_fuse, 0)
  					 set(fuse_RHlamp_brt, get(fuse_land_lt_brt_ratio) * 1)
				     set(fuse_LHlamp_brt, get(fuse_land_lt_brt_ratio) * 1)
				     set(fuse_lamp_taxi_amps, 0)
  				elseif get(on_off_fuse_lmp_sw) == 1 then 
  					 set(landing_lights_switch_fuse, 1)
  					 set(fuse_RHlamp_brt, get(fuse_land_lt_brt_ratio) * 1)
				     set(fuse_LHlamp_brt, get(fuse_land_lt_brt_ratio) * 1)
  					 set(fuse_RHlamp_param_full, {8, 7, 4, 0.1, 350, 0.96592, -0.13, -0.08, -0.89}, 1, 9)
  					 set(fuse_LHlamp_param_full, {8, 7, 4, 0.1, 350, 0.96592,  0.13, -0.08, -0.89}, 1, 9)
  					 set(fuse_lamp_taxi_amps, 13)
				end                                       -- | --     
			else set(fuse_RHlamp_param_full, {30, 18, 5, 0, 556, 0.989, -0.08, -0.08, -0.89}, 1, 9)
  				set(fuse_LHlamp_param_full, {30, 18, 5, 0, 556, 0.989, 0.08, -0.08, -0.89}, 1, 9)
  				set(wings_RHlamp_param_full, {30, 18, 5, 0, 350, 0.96592, -0.13, -0.08, -0.89}, 1, 9)
  				set(wings_LHlamp_param_full, {30, 18, 5, 0, 350, 0.96592,  0.13, -0.08, -0.89}, 1, 9)
  				set(wings_lamp_land_amps, 0) set(fuse_lamp_land_amps, 0) 
  				set(wings_lamp_taxi_amps, 0) set(fuse_lamp_taxi_amps, 0)
			end
----------------------beacon-----------------
            if get(beacon_on) == 0 then
	            start_tm_var = get(total_running_time_sec)
	            set(becn_flsh_tm, 0)
            elseif get(beacon_on) == 1 then
              cnt_tm_var = get(total_running_time_sec)
	            set(becn_flsh_tm, cnt_tm_var - start_tm_var)
	            if get(becn_flsh_tm) > 2.0 then --2.5
	            set(becn_flsh_tm, 0)
	            start_tm_var = get(total_running_time_sec)
            	end	
            end

			set(override_beacons_and_strobes, 1)

			if get(beacon_on) ==1 then
				beacons1 = math.cos(get(total_running_time_sec) * 51) -- 1.5  -- скорость набора яркости
				beacons2 = math.cos(get(total_running_time_sec) * 51) -- 50! -- 63
			end

	 		if get(becn_flsh_tm) > 1.9 and get(becn_flsh_tm) < 2 then
	 			set(beacon_brt_ratio_1, beacons1)  
			else set(beacon_brt_ratio_1, 0)  
			end

			if get(becn_flsh_tm) > 0.9 and get(becn_flsh_tm) < 1   then  
				set(beacon_brt_ratio_2, beacons2)
			else set(beacon_brt_ratio_2, 0)
			end
	
        ---------------nav Lt---------------------
 			set(nav_lights_brightness_ratio, 0.5)

			       --------- lights -------
			set(deploy_fuse_lmp, get(custom_slider_ratio_22))
			set(deploy_wing_lmp, get(custom_slider_ratio_21))

					--------- revers -----------
			if get(electro_emergency_network_flag) == 1 then 
    			if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then	
                    if get(reverse_on_LH) > 0 then set(light_rev_LH_in_use, 1)
    				else set(light_rev_LH_in_use, 0) 
    				end
    				if get(reverse_on_RH) > 0 then set(light_rev_RH_in_use, 1) 
    				else set(light_rev_RH_in_use, 0) 
    				end
	
    				if get(throttle_jet_rev_ratio_LH) < -0.05 then set(light_rev_LH_ratio, 1) 
    				else	set(light_rev_LH_ratio, 0) 
    				end
    				if get(throttle_jet_rev_ratio_RH) < -0.05 then set(light_rev_RH_ratio, 1) 
    				else	set(light_rev_RH_ratio, 0) 
    				end
                else
                    set(light_rev_LH_in_use, 1)
                    set(light_rev_RH_in_use, 1)
                    set(light_rev_LH_ratio, 1)
                    set(light_rev_RH_ratio, 1)
                end

						--------- gear light PPS -----------
			
				if get(deploy_ratio_n) > 0.1 and get(deploy_ratio_n) < 0.95 then
				 set(deploy_nose_greenlight, 0) set(deploy_nose_redlight, 1)
				else set(deploy_nose_redlight, 0) 
				end
				if get(deploy_ratio_n) == 1 then 
					set(deploy_nose_greenlight, 1)
					else set(deploy_nose_greenlight, 0)
				end
	
				if get(deploy_ratio_1) > 0.08 and get(deploy_ratio_1) < 0.9 then
				 set(deploy_LH_greenlight, 0) set(deploy_LH_redlight, 1)
				else set(deploy_LH_redlight, 0) 
				end
				if get(deploy_ratio_1) == 1 then 
					set(deploy_LH_greenlight, 1) set(deploy_LH_redlight, 0) 
					else set(deploy_LH_greenlight, 0)
				end
	
				if get(deploy_ratio_2) > 0.1 and get(deploy_ratio_2) < 0.85 then
				 set(deploy_RH_greenlight, 0) set(deploy_RH_redlight, 1)
				else set(deploy_RH_redlight, 0) 
				end
				if get(deploy_ratio_1) == 1 then 
					set(deploy_RH_greenlight, 1) set(deploy_RH_redlight, 0) 
					else set(deploy_RH_greenlight, 0)
				end
			else set(light_rev_LH_in_use, 0) set(light_rev_RH_in_use, 0) set(light_rev_LH_ratio, 0) set(light_rev_RH_ratio, 0)
				set(deploy_nose_redlight, 0) set(deploy_nose_greenlight, 0) set(deploy_LH_redlight, 0) set(deploy_LH_greenlight, 0)
				set(deploy_RH_redlight, 0) set(deploy_RH_greenlight, 0)
			end


						------------- roll warning -------------
			--[[if get(airspeed_kts_pilot) > 153.89 then  
				if get(roll_electric_deg_pilot) > 33 then set(right_roll_warn, 1) else  set(right_roll_warn, 0) end
				if get(roll_electric_deg_pilot) < -33 then set(left_roll_warn, 1) else  set(left_roll_warn, 0) end
			else 				                                                                                  -- in ag_giro.lua
				if get(roll_electric_deg_pilot) > 15 then set(right_roll_warn, 1) else  set(right_roll_warn, 0) end
				if get(roll_electric_deg_pilot) < -15 then set(left_roll_warn, 1) else  set(left_roll_warn, 0) end	
			end--]]

						------------ compressor vent. -------------
			if get(electro_main_network_flag) == 1 then		
			     if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then
                	if get(N2_percent_LH) < 77 and get(N2_percent_LH) > 9 then set(LH_compres_vent_10, 1) else set(LH_compres_vent_10, 0) end
    				if get(N2_percent_RH) < 77 and get(N2_percent_RH) > 9 then set(RH_compres_vent_10, 1) else set(RH_compres_vent_10, 0) end
			     else
                    set(LH_compres_vent_10, 1)
                    set(RH_compres_vent_10, 1)
                 end
            else set(RH_compres_vent_10, 0) set(LH_compres_vent_10, 0)
			end

			            ------------ nav_gs VOR ------------------
    		if get(ap_test_mode) == 0 then	
                if get(autopilot_mode) == 2 and get(nav_status) == 2 then 
    			 if get(vor_ils_sp50_selector) == 0 or get(vor_ils_sp50_selector) == 1 then
    			 	if get(nav1_reseive) == 1 then 
                        if get(rel_servo_ailn) == 6 then
                            set(nav_mode_light, 0)
                        else
                            set(nav_mode_light, 1)
                        end 
    				else set(nav_mode_light, 0)
    				end 
    				if get(nav1_reseive) == 0 then set(vor_mode_light, 1)
    				else set(vor_mode_light, 0)
    				end
    			 elseif get(vor_ils_sp50_selector) == 2 then
    			 	if get(nav2_reseive) == 1 then set(nav_mode_light, 1) 
    				else set(nav_mode_light, 0)
    				end 
    				if get(nav2_reseive) == 0 then set(vor_mode_light, 1)
    				else set(vor_mode_light, 0)
    				end
    			 end
    			else set(vor_mode_light, 0) set(nav_mode_light, 0)
    			end
    			
    			if get(autopilot_mode) == 1 and get(rel_servo_elev) == 0 then
    				if get(gs_mode_light) == 1 then 
                        time_start = time_start + 0.1 end 
    				if get(glideslope_status) == 2 and gs_mode_auto_flag == 0 then 
    					if time_start < 50  then 
                            set(gs_mode_light, 1)
    					else set(gs_mode_light, 0) 
    					end
                    elseif gs_mode_auto_flag == 1 then
                            set(gs_mode_light, 0)
    				else time_start = 0
    				end
    			elseif get(autopilot_mode) == 2 and get(glideslope_status) == 2 and get(rel_servo_elev) == 0 then
                        gs_mode_auto_flag = 1
    				   set(gs_mode_light, 1)
                elseif get(rel_servo_elev) == 6 then
                    set(gs_mode_light, 0)
                    gs_mode_auto_flag = 0
    			else set(gs_mode_light, 0)  
                        gs_mode_auto_flag = 0
    			end

                if get(autopilot_mode) <= 1 and get(glideslope_status) < 2 then
                    set(gs_mode_light, 0)
                end
            end

			-------------------------- ZK --------------------------

			if get(autopilot_mode) == 2 and get(heading_status) == 2 and get(ap_anu_status) == 0 then
				set(zk_mode_light, 1)
			else set(zk_mode_light, 0)
			end

            -------------------- AP+ANU ---------------------------
            if get(autopilot_mode) == 2 and get(heading_status) == 2 and get(ap_anu_status) == 1 then
                set(ap_anu_mode_light, 1)
			elseif get(autopilot_mode) == 2 and get(nav_status) > 0 and get(vor_ils_sp50_selector) < 0 and get(ap_zkspvor_mode) == 1 then
                set(ap_anu_mode_light, 1)
            else set(ap_anu_mode_light, 0)
            end 
            -------------------- AT on ----------------------------

            if get(autothrottle_enabled) >= 1 and get(autothrottle_enabled) < 4 then set(at_on_light, 1)
            else set(at_on_light, 0)
            end

            ------------------ ALT hold --------------------------

            if get(altitude_hold_status) == 2 and get(ap_onoff) == 1 then set(alt_hold_light, 1)
            else set(alt_hold_light, 0)
            end

            ----------------- take roll/take pitch --------------------
            if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then    
                if get(stu_on) == 1 then
                	if get(radio_alt_ht_pilot) <= 328.08 then
                		if get(hsi_hdef_dots_pilot) > 0.6 or get(hsi_hdef_dots_pilot) < -0.6 then
                			set(take_roll_lmp, 1)
                		else set(take_roll_lmp, 0)
                		end 
                		if get(hsi_vdef_dots_pilot) > 1.6 or get(hsi_vdef_dots_pilot) < -1.6 then
                			set(take_bank_lmp, 1)
                		else set(take_bank_lmp, 0)
                		end 
                	else set(take_roll_lmp, 0) set(take_bank_lmp, 0)
                	end
                else set(take_roll_lmp, 0) set(take_bank_lmp, 0)	
                end
            end
            ----------------- "H" lamp ----------------------------
            if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then	
                if get(pt_1500c_volt) > 35 then	
            		if get(ra_pwr_pil) ==1 then    
                        if get(radio_altimeter_height_ft_pilot) > 1.99 then
            		        if get(dh_lt_pilot) == 1 then
            		           set(desc_hight_lmp, 1)
            		        elseif get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 and get(dh_lt_pilot) == 0 then
                                set(desc_hight_lmp, 0)
            		        end
                        end
            		else set(desc_hight_lmp, 0) 
            		end
                    if get(ra_pwr_copil) ==1 then    
                        if get(radio_altimeter_height_ft_pilot) > 1.99 then
                            if get(dh_lt_copilot) == 1 then
                               set(desc_hight_lmp_cp, 1)
                            elseif get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 and get(dh_lt_copilot) == 0 then
                                set(desc_hight_lmp_cp, 0)
                          end
                        end
                    else set(desc_hight_lmp_cp, 0) 
                    end
            	else set(desc_hight_lmp, 0) set(desc_hight_lmp_cp, 0)
            	end
            end
            ---------------- fuel limit 2400 ---------------------
            if get(electro_emergency_network_flag) == 1 then
                if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then
                    if get(m_fuel_total) < 2400 then
                    	set(fuel_limit__lmp, 1)
                    else set(fuel_limit__lmp, 0)
                    end
                else
                    set(fuel_limit__lmp, 1)
                end
            else
                set(fuel_limit__lmp, 0)
            end
          	--------------- V high/overspeed ----------------------
            if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then  	
                if get(ind_airspeed_kph_pil) > 600 or get(mach_pilot) > 0.82 then
              		set(overspeed_pilot, 1)
              	else set(overspeed_pilot, 0)
              	end
              elseif get(electro_emergency_network_flag) == 1 and (get(lamp_check_knob) == 1 or get(lamp_check_knob_RH) == 1) then
                set(overspeed_pilot, 1)
              end
          	-------------- Gear warning ----------------
          	local all_gear_depl = get(deploy_ratio_n) + get(deploy_ratio_1) + get(deploy_ratio_2) -- all gear pos: 0 or 3 - full

          	if all_gear_depl == 3 then
          		gear_pos_flg = get(flap_handle_deploy_ratio)
          	end

          	if all_gear_depl == 0 then
          		if get(flap_handle_deploy_ratio) == 0 then
          			gear_pos_flg = 0
          		end
          		if get(flap_handle_deploy_ratio) > 0.33000 and get(flap_handle_deploy_ratio) < 0.333333 then
          			gear_pos_flg = 0.333333
          		end
          		if get(flap_handle_deploy_ratio)> 0.66000 and get(flap_handle_deploy_ratio) < 0.666667 then
          			gear_pos_flg = 0.666667
          		end
          		if get(flap_handle_deploy_ratio) == 1 then
          			gear_pos_flg = 1
          		end
          	end

          	if all_gear_depl == 0 then
          		a = gear_pos_flg - get(flap_handle_deploy_ratio)
          		if a <= 0.001 and a >= -0.007 then  -- 0.008 ??? 
          			set(ext_gear_warn, 0)
          		else set(ext_gear_warn, 1)
          		end
          		if a > 0.001 then   -- 0.008 ?????
          		 set(ext_gear_warn, 0)
          		end
            elseif all_gear_depl == 1 then
                set(ext_gear_warn, 0)
          	end

          	if all_gear_depl == 0 then
          	gear_tmr = gear_tmr + 1 
          		if gear_tmr > 50 then
          			gear_tmr = 0
          		end
          	end

          	if get(gear_warn_off_cup) == 0 then
          		set(gear_warn_off, 0)
          	end

          	if get(airspeed_kts_pilot) < 183.6 and all_gear_depl == 0 and (get(N2_percent_1) < 90 or get(N2_percent_2) < 90) then
          		if get(ext_gear_warn) == 0 then
          		set(ext_gear_warn_low_speed, 1)
          		else set(ext_gear_warn_low_speed, 0)
          		end 
          	else set(ext_gear_warn_low_speed, 0)
          	end

          	if gear_tmr < 25 and (get(ext_gear_warn) == 1 or get(ext_gear_warn_low_speed) == 1) and
          	 get(electro_emergency_network_flag) == 1 then
          		set(deploy_gear_now_light, 1)
          	else set(deploy_gear_now_light, 0)
          	end


          	-------------- Flaps warning ----------------
        if get(electro_emergency_network_flag) == 1 then
          	if get(onground_any) == 1 and get(flap_handle_deploy_ratio) < 0.333333 and  (get(N2_percent_1) > 95 or get(N2_percent_2) > 95) then
          		set(deploy_flaps_now_light, 1)
          	else set(deploy_flaps_now_light, 0)
          	end
            -------------- interceptors -----------------
         	if get(fm_speedbrake_ratio) > 0 and get(fm_speedbrake_ratio) < 0.1 then
         		set(interc_lght, 0)
         	elseif get(fm_speedbrake_ratio) >= 1 then
         		set(interc_lght, 1)
         	end
        else set(deploy_flaps_now_light, 0) set(interc_lght, 0)
		
		if get(electro_onboard_flag) == 0 then
		set(ap_light_on_off_sw, 0)
		end
		
		if get(electro_onboard_flag) == 0 then
		set(pass_light_sw, 0)
		end
		
        end



    function onModuleDone()
    	set(override_beacons_and_strobes, 0)
    end
end
function onAirportLoaded()
    if get(custom_slider_ratio_22) == 0 then
	       set(custom_slider_on_21, 1)
	       set(custom_slider_on_22, 1)
    end

	if get(startup_running) == 1 then
		set(beacon_on, 1)
		set(navigation_lights_on, 1)
	else set(beacon_on, 0)
		set(navigation_lights_on, 0)
	end

end