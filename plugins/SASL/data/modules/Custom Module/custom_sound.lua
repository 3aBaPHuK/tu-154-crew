addSearchPath (moduleDirectory.. "/sounds/")
dr_i("has_sound", "sim/operation/sound/has_sound")

msrp_night_day = createGlobalPropertyi("cust/t134/msrp/msrp_night_day")
lamp_test_msrp = createGlobalPropertyf("cust/t134/msrp/lamp_test_msrp")

dr_i("gps2_power", "sim/cockpit2/radios/actuators/gps2_power")

rudder_trim_center = sasl.findCommand("sim/flight_controls/rudder_trim_center")
aileron_trim_center = sasl.findCommand("sim/flight_controls/aileron_trim_center")

rsbn_orbit_selector = createGlobalPropertyf("cust/t134/rsbn/rsbn_orbit_selector")
rsbn_targetdistance_selector = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetdistance_selector")
rsbn_zpu_selector = createGlobalPropertyf("cust/t134/rsbn/rsbn_zpu_selector")
rsbn_targetangle_selector = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetangle_selector")
rsbn_azimut_selector = createGlobalPropertyf("cust/t134/rsbn/rsbn_azimut_selector")

rsbn_azimut_selector_lock = createGlobalPropertyi("cust/t134/rsbn/rsbn_azimut_selector_lock")
rsbn_orbit_selector_lock = createGlobalPropertyi("cust/t134/rsbn/rsbn_orbit_selector_lock")
rsbn_zpu_selector_lock = createGlobalPropertyi("cust/t134/rsbn/rsbn_zpu_selector_lock")
rsbn_targetangle_selector_lock = createGlobalPropertyi("cust/t134/rsbn/rsbn_targetangle_selector_lock")
rsbn_targetdistance_selector_lock = createGlobalPropertyi("cust/t134/rsbn/rsbn_targetdistance_selector_lock")

Cdr_i("rotate_state_flag", "cust/t134/controls/rotate_state_flag")
Cdr_i("app_state_flag", "cust/t134/controls/app_state_flag")
Cdr_i("after60_takeoff_flag", "cust/t134/controls/after60_takeoff_flag")
Cdr_i("befor60_takeoff_flag", "cust/t134/controls/befor60_takeoff_flag")
Cdr_i("landing_flag", "cust/t134/controls/landing_flag") 
--Cdr_i("hight_count", "cust/t134/controls/hight_count")
defineProperty ("switch_sound_flags", globalPropertyiae("cust134/sounds/switch_sound_flags"))

dr_f("radio_altimeter_height_ft_pilot", "sim/cockpit2/gauges/indicators/radio_altimeter_height_ft_pilot")	
dr_f("altitude_ft_pilot", "sim/cockpit2/gauges/indicators/altitude_ft_pilot")
dr_f("vh_ind", "sim/flightmodel/position/vh_ind")
--dr_i_arr_get("switch_sound_flags_9", "cust134/sounds/switch_sound_flags", 9)
dr_i_arr_get("nose_on_ground", "sim/flightmodel2/gear/on_ground", 1)
dr_i_arr_get("lh_on_ground", "sim/flightmodel2/gear/on_ground", 2)  --LH ???
dr_i_arr_get("rh_on_ground", "sim/flightmodel2/gear/on_ground", 3) --???   
dr_i_arr_get("inside_ratio", "sim/operation/sound/inside_ratio", 1)
dr_f("flap_handle_deploy_ratio", "sim/flightmodel2/controls/flap_handle_deploy_ratio")

dr_i_arr_get("reverser_on_LH", "sim/cockpit2/annunciators/reverser_on", 1)
dr_i_arr_get("reverser_on_RH", "sim/cockpit2/annunciators/reverser_on", 2)
Cdref("revers_sound_LH", "cust/t134/engine_sys/revers_sound_LH")
Cdref("revers_sound_RH", "cust/t134/engine_sys/revers_sound_RH")
Cdref("diss_sound_handl", "cust/t134/instruments/diss_sound_handl")
Cdref("pt1500_sound_handl", "cust/t134/instruments/pt1500_sound_handl")

leveler = sasl.al.loadSample ("sounds/leveler.wav")
button2 = sasl.al.loadSample ("sounds/button2.wav")
tumbler = sasl.al.loadSample ("sounds/tumbler.wav")
cup = sasl.al.loadSample ("sounds/cup.wav")
button = sasl.al.loadSample ("sounds/button.wav")
m250 = sasl.al.loadSample ("sounds/M250.wav")
m200 = sasl.al.loadSample ("sounds/M200.wav")
m150 = sasl.al.loadSample ("sounds/M150.wav")
m100 = sasl.al.loadSample ("sounds/M100.wav")
decision = sasl.al.loadSample ("sounds/decision.wav")
metal_switch = sasl.al.loadSample ("sounds/metal_switch.wav")
autopilot_disco = sasl.al.loadSample ("sounds/autopilot_disco.wav", true)
N060 = sasl.al.loadSample ("sounds/N060.wav")
N050 = sasl.al.loadSample ("sounds/N050.wav")
N040 = sasl.al.loadSample ("sounds/N040.wav")
N030 = sasl.al.loadSample ("sounds/N030.wav")
N020 = sasl.al.loadSample ("sounds/N020.wav")
N015 = sasl.al.loadSample ("sounds/N015.wav")
N010 = sasl.al.loadSample ("sounds/N010.wav")
N007 = sasl.al.loadSample ("sounds/N007.wav")
N005 = sasl.al.loadSample ("sounds/N005.wav")
N004 = sasl.al.loadSample ("sounds/N004.wav")
N003 = sasl.al.loadSample ("sounds/N003.wav")
N002 = sasl.al.loadSample ("sounds/N002.wav")
N001 = sasl.al.loadSample ("sounds/N001.wav")
SpeedInc = sasl.al.loadSample ("sounds/SpeedInc.wav")
N150 = sasl.al.loadSample ("sounds/N150.wav")
N170 = sasl.al.loadSample ("sounds/N170.wav")
N190 = sasl.al.loadSample ("sounds/N190.wav")
N210 = sasl.al.loadSample ("sounds/N210.wav")
DecisionSpeed = sasl.al.loadSample ("sounds/DecisionSpeed.wav")
RotationSpeed = sasl.al.loadSample ("sounds/RotationSpeed.wav")
G_warn = sasl.al.loadSample ("sounds/g_warn.wav")
g_warn = sasl.al.loadSample ("sounds/g_warn.wav")
g_warn_low_spd = sasl.al.loadSample ("sounds/g_warn.wav")
gear_up = sasl.al.loadSample ("sounds/gear_up.wav")
gear_down = sasl.al.loadSample ("sounds/gear_down.wav")
galet = sasl.al.loadSample ("sounds/galet.wav") 
ssos = sasl.al.loadSample ("sounds/ssos.wav")
overspeed = sasl.al.loadSample ("sounds/overspeed.wav")
oxy_warn = sasl.al.loadSample ("sounds/overspeed.wav")
flaps_move = sasl.al.loadSample ("sounds/FLAPS_move.WAV")
sw_gear = sasl.al.loadSample ("sounds/SW_Gear.wav") 
rot_click = sasl.al.loadSample ("sounds/rot_click.wav") 
park_brk = sasl.al.loadSample ("sounds/park.wav")
inverts = sasl.al.loadSample ("sounds/inverts.wav")
plastic_btn = sasl.al.loadSample ("sounds/plastic_btn.wav")
trim_sw = sasl.al.loadSample ("sounds/trim_sw.wav")
TakeoffSpeed = sasl.al.loadSample ("sounds/TakeoffSpeed.wav") 
SW_FLAPS = sasl.al.loadSample ("sounds/SW_FLAPS.WAV")
acs_tik_tik = sasl.al.loadSample ("sounds/acs_tik_tik.wav")

local ks_state_flag = 0 
local t_off_fl = 0
local gear_lamp_stt = 0 -- 0 off, 1 = green, 2 = red | srat up state

local t_off_speed_flag = 0
--[[if get(onground_any) == 1 then
	gear_lamp_stt = 1
else gear_lamp_stt = 0
end--]]


function onAirportLoaded()
	sasl.al.setMasterGain (0)
end

local x = 0
--local n
--local s = 0
-- sasl.logInfo()
local mx, my = -1, -1



function update()
	--[[function onMouseMove(main, x, y)
	mx = x
  	my = y
	end
	mouse_state = 0

	--sasl.getCSClickDown(MB_RIGHT)
	sasl.logInfo(sasl.getCSClickDown(MB_RIGHT))
	if mouse_state == 1 then
	globX = sasl.getCSMouseXPos()
	globX = sasl.getCSMouseYPos()
	sasl.logInfo("Mouse coordinates is: " .. "X: " .. globX .. " ".. "Y: " .. globX)
	end--]]


	if (get(frame_rate_period) ~= 0 or get(is_in_replay) ~= 1) and get(view_is_external) == 0 then
		if get(has_sound) == 1 then
			x = x + 1
			if x > 3 then
				sasl.al.setMasterGain (1000)
				sasl.al.setSampleGain (metal_switch, 300)
				x = 3
			end
		end

	-- check flight stage
		if get(flap1_deploy_ratio) > 0.2 and get(deploy_ratio_n) == 1 and get(deploy_ratio_1) == 1 and get(deploy_ratio_2) == 1 
		and get(vh_ind) < -1.0 then
			set(landing_flag, 1)
		elseif get(flap1_deploy_ratio) == 0 or get(vh_ind) > 1.0  then
		  set(landing_flag, 0)
		end
		if get(flap1_deploy_ratio) > 0.2 and get(deploy_ratio_n) == 1 and get(deploy_ratio_1) == 1 and get(deploy_ratio_2) == 1 
		and get(vh_ind) > 1.0 then
			set(befor60_takeoff_flag, 1)
		else set(befor60_takeoff_flag, 0)
		end
		if get(flap1_deploy_ratio) > 0.2 and get(deploy_ratio_n) == 0 and get(deploy_ratio_1) == 0 and get(deploy_ratio_2) == 0 
		and get(vh_ind) > 1.0 then
			set(after60_takeoff_flag, 1)
		else set(after60_takeoff_flag, 0)
		end
		if get(nose_on_ground) == 1 and get(lh_on_ground) == 1 and get(rh_on_ground) == 1 then
			set(app_state_flag, 1)
		else set(app_state_flag, 0)
		end
		if get(nose_on_ground) == 0 and get(lh_on_ground) == 1 and get(rh_on_ground) == 1 then
			set(rotate_state_flag, 1)
		else set(rotate_state_flag, 0)
		end 


		---------------fittings_sound_function switch_sound_flags[300]------------------
			sasl.al.setSampleGain (tumbler, 300)
			sasl.al.setSampleGain (plastic_btn, 100)

			fittings_sound_function(nosewheel_steer_on, 1, tumbler, false)
			fittings_sound_function(nweel_str_on, 2, plastic_btn, false)
			fittings_sound_function(dply_fs_lmp_sw, 3, tumbler,false)  
			fittings_sound_function(dply_wing_lmp_sw, 4, tumbler, false)
			fittings_sound_function(on_off_fuse_lmp_sw, 5, tumbler,false)
			fittings_sound_function(on_off_wings_lmp_sw, 6, tumbler,false)
			fittings_sound_function(beacon_on, 7, tumbler, false)
			fittings_sound_function(navigation_lights_on, 8, tumbler, false)
			fittings_sound_function(ap_hor_chnl_off, 9, tumbler, false)
			fittings_sound_function(ap_vert_chnl_off, 10, tumbler, false)
			fittings_sound_function(ap_onoff, 11, tumbler, false) 
			fittings_sound_function(ap_zkspvor_mode, 12, tumbler, false) 
			fittings_sound_function(nav_state_anim, 13, button, false)
			fittings_sound_function(gs_state_anim, 14, button, false)
			fittings_sound_function(a_hld_anim, 15, button, false)
			fittings_sound_function(ap_on_anim, 16, button, false)  -- command "Engage AP"
			fittings_sound_function(turn_knob, 17, button, false)
			fittings_sound_function(adf1_right_is_selected, 18, tumbler, false)
			fittings_sound_function(adf2_right_is_selected, 19, tumbler, false)
			fittings_sound_function(vor_ils_sp50_selector, 20, tumbler, false)
			fittings_sound_function(route_land_selector, 21, tumbler, false)
			fittings_sound_function(at_power, 22, tumbler, false)
			fittings_sound_function(speed_set_pil_copil, 23, tumbler, false)
			fittings_sound_function(stab_up, 24, tumbler, false)
			fittings_sound_function(stab_down, 25, tumbler, false)
			fittings_sound_function(gear_warn_off, 26, tumbler, false)
			fittings_sound_function(gear_warn_off_cup, 27, cup, false)
			fittings_sound_function(ra_pwr_pil, 28, tumbler, false)
			fittings_sound_function(ra_pwr_copil, 29, tumbler, false)
			fittings_sound_function(aoa_sw, 30, tumbler, false)
			fittings_sound_function(diss_pwr, 31, tumbler, false)
			fittings_sound_function(adf_1_pwr, 32, tumbler, false)
			fittings_sound_function(adf_2_pwr, 33, tumbler, false)
			fittings_sound_function(engn_fuel_pump_1_5_LH, 34, tumbler, false)
			fittings_sound_function(engn_fuel_pump_2_6_LH, 35, tumbler, false)
			fittings_sound_function(engn_fuel_pump_1_5_RH, 36, tumbler, false)
			fittings_sound_function(engn_fuel_pump_2_6_RH, 37, tumbler, false)
			fittings_sound_function(fuel_consn_auto_LH, 38, tumbler, false)
			fittings_sound_function(fuel_consn_auto_RH, 39, tumbler, false)
			fittings_sound_function(fuel_transf_manl_turn_I, 40, tumbler, false)
			fittings_sound_function(fuel_transf_manl_turn_III, 41, tumbler, false)
			fittings_sound_function(fuel_transf_auto_manl, 42, tumbler, false)
			fittings_sound_function(fuel_transf_manl_turn_I, 43, tumbler, false)
			fittings_sound_function(fuel_transf_manl_turn_III, 44, tumbler, false)
			fittings_sound_function(PRT_LH, 45, tumbler, false)
			fittings_sound_function(PRT_RH, 46, tumbler, false)
			fittings_sound_function(PRT_LH_cover, 47, cup, false)
			fittings_sound_function(PRT_RH_cover, 48, cup, false)
			fittings_sound_function(gps_azs, 49, tumbler, false)
			fittings_sound_function(battery_on_1, 50, tumbler, false)
			fittings_sound_function(battery_on_2, 51, tumbler, false)
			fittings_sound_function(battery_cup_1, 52, cup, false)
			fittings_sound_function(battery_cup_2, 53, cup, false)
			fittings_sound_function(ks_8_sw, 54, tumbler, false) 
			fittings_sound_function(generator_on_1, 55, tumbler, false)
			fittings_sound_function(generator_on_2, 56, tumbler, false)
			fittings_sound_function(generator_on_3, 57, tumbler, false)
			fittings_sound_function(generator_on_4, 58, tumbler, false)  
			fittings_sound_function(cross_tie, 59, tumbler, false)
			fittings_sound_function(APU_main_sw, 60, tumbler, false)
			fittings_sound_function(apu_gpu_sw, 61, tumbler, false)
			fittings_sound_function(APU_startup_coolspool, 62, tumbler, false)
			fittings_sound_function(APU_bleed_air_sw, 63, tumbler, false)
			fittings_sound_function(APU_start_knob_anim, 64, button, false)
			fittings_sound_function(APU_stop_knob_anim, 65, button, false)
			fittings_sound_function(APU_main_sw_cup, 66, cup, false)
			fittings_sound_function(po_4500_sw_anim, 67, tumbler, false)
			fittings_sound_function(po_500_sw_anim, 68, tumbler, false)
			fittings_sound_function(po_4500_standby_power_on_sw, 69, tumbler, false)
			fittings_sound_function(po_500_LH_sw_anim, 70, tumbler, false) 
			fittings_sound_function(po_4500_volt_sw_knob, 71, button, false)
			fittings_sound_function(agd_cup, 72, cup, false)
			fittings_sound_function(ag_left_cup, 73, cup, false)
			fittings_sound_function(ag_right_cup, 74, cup, false)
			fittings_sound_function(agd_sw, 75, tumbler, false)
			fittings_sound_function(ag_left_sw, 76, tumbler, false)
			fittings_sound_function(ag_right_sw, 77, tumbler, false)
			fittings_sound_function(pt_1500c_sw, 78, tumbler, false)
			fittings_sound_function(bkk_sw, 79, tumbler, false)
			fittings_sound_function(bkk_control_sw, 80, tumbler, false)
			fittings_sound_function(bkk_cup, 81, cup, false)
			fittings_sound_function(bkk_control_cup, 82, cup, false) 
			fittings_sound_function(beacon_on_sw_anim, 83, tumbler, false)
			fittings_sound_function(turn_ind_left_sw, 84, tumbler, false)
			fittings_sound_function(turn_ind_right_sw, 85, tumbler, false)
			fittings_sound_function(turn_ind_left_cup, 86, cup, false)
			fittings_sound_function(turn_ind_right_cup, 87, cup, false)
			fittings_sound_function(kurs_mp_1_sw, 88, tumbler, false)
			fittings_sound_function(kurs_mp_2_sw, 89, tumbler, false)
			fittings_sound_function(uvid_feet_sw, 91, tumbler, false)
			fittings_sound_function(uvid_left_sw, 92, tumbler, false)
			fittings_sound_function(uvid_right_sw, 93, tumbler, false)
			fittings_sound_function(uvid_feet_cup_sw, 94, cup, false)
			fittings_sound_function(uvid_left_cup_sw, 95, cup, false)
			fittings_sound_function(uvid_right_cup_sw, 96, cup, false)
			fittings_sound_function(PRT_LH_cover, 97, cup, false)
			fittings_sound_function(PRT_RH_cover, 98, cup, false)
			fittings_sound_function(PRT_RH, 99, tumbler, false)
			fittings_sound_function(PRT_LH, 100, tumbler, false)
			fittings_sound_function(fire_system_arm_sw, 101, tumbler, false)
			fittings_sound_function(fire_test_lamp, 102, button, false)
			fittings_sound_function(firewall_left_sw, 103, tumbler, false)
			fittings_sound_function(cross_feed_sw, 104, tumbler, false)
			fittings_sound_function(firewall_right_sw, 105, tumbler, false)
			fittings_sound_function(firewall_left_cup, 106, cup, false)
			fittings_sound_function(firewall_right_cup, 107, cup, false)
			fittings_sound_function(cross_feed_cup, 108, cup, false)
			fittings_sound_function(it_2t_sw, 109, tumbler, false)
			fittings_sound_function(transponder_sw, 110, tumbler, false)
			fittings_sound_function(adf_to_nkp_sw, 111, tumbler, false)
			fittings_sound_function(stu_onoff_sw, 112, tumbler, false)
			fittings_sound_function(start_main_sw, 113, tumbler, false)
			fittings_sound_function(right_start_knob, 114, button, false)
			fittings_sound_function(left_start_knob, 115, button, false)
			fittings_sound_function(right_start_type_sw, 116, tumbler, false)
			fittings_sound_function(left_start_type_sw, 117, tumbler, false)
			fittings_sound_function(right_stop_knob, 118, button, false)
			fittings_sound_function(left_stop_knob, 119, button, false) 
			fittings_sound_function(left_air_start_knob, 120, button, false)
			fittings_sound_function(right_air_start_knob, 121, button, false)
			fittings_sound_function(iv_50_test_knob, 122, button, false)
			fittings_sound_function(iv_50_sw, 123, tumbler, false)
		 	fittings_sound_function(ap_light_on_off, 124, tumbler, false)
		 	fittings_sound_function(ukv1_power_sw, 125, tumbler, false)
		 	fittings_sound_function(ukv2_power_sw, 126, tumbler, false)
		 	fittings_sound_function(po_500_LH_sw_anim, 127, tumbler, false)
		 	fittings_sound_function(po_500_pilot_cover, 128, cup, false)
		 	fittings_sound_function(bm_azs_panel_brt, 129, tumbler, false)
		 	fittings_sound_function(cabin_flood_light, 130, tumbler, false)
		 	fittings_sound_function(dme_pwr, 131, plastic_btn, false)
		 	fittings_sound_function(dme_mls_km_sw, 132, tumbler, false)
		 	fittings_sound_function(dme_reserv, 133, tumbler, false)
		 	fittings_sound_function(anti_skid_sw_cup, 134, cup, false)
		 	fittings_sound_function(anti_skid_onoff, 135, tumbler, false)
		 	fittings_sound_function(all_wings_dice, 136, tumbler, false)
		 	fittings_sound_function(stab_dice, 137, tumbler, false)
		 	fittings_sound_function(all_engn_dice, 138, tumbler, false)
		 	fittings_sound_function(deice_detect_RIO_sw, 139, tumbler, false)
		 	fittings_sound_function(ppd_AOA_copilot_heat, 140, tumbler, false)
		 	fittings_sound_function(ppd_AOA_pilot_heat_test_knob, 141, button, false)
		 	fittings_sound_function(ppd_AOA_copilot_heat_test_knob, 142, button, false)
		 	fittings_sound_function(ppd_AOA_pilot_heat, 143, tumbler, false)
		 	fittings_sound_function(copilot_windshld_dice, 144, tumbler, false)
		 	fittings_sound_function(pilot_windshld_dice, 145, tumbler, false)
		 	fittings_sound_function(trspr_power_sw, 146, tumbler, false)
		 	fittings_sound_function(trspr_test_knob, 147, plastic_btn, false) 
		 	fittings_sound_function(contur_power, 148, tumbler, false)
		 	fittings_sound_function(contur_on_off_knob, 149, plastic_btn, false)
		 	fittings_sound_function(autunom_gs_on_sw, 151, tumbler, false)
		 	fittings_sound_function(ruder_boost_gs_on_sw, 152, tumbler, false)
		 	fittings_sound_function(damper_1_on_off, 153, tumbler, false)
		 	fittings_sound_function(damper_2_on_off, 154, tumbler, false)
		 	fittings_sound_function(SPU_sw, 155, tumbler, false)
		 	fittings_sound_function(ks8_heat_sw, 156, tumbler, false)
		 	fittings_sound_function(giro_stab_course_main_sw, 157, tumbler, false)
		 	fittings_sound_function(giro_stab_course_reserv_sw, 158, tumbler, false)
		 	fittings_sound_function(cgv_control_sw, 159, tumbler, false)
		 	fittings_sound_function(RTSV_10_left_sw, 160, tumbler, false)
		 	fittings_sound_function(RTSV_10_right_sw, 161, tumbler, false)
		 	fittings_sound_function(MSRP_sw, 162, tumbler, false)
		 	fittings_sound_function(fasten_sb_sw, 163, tumbler, false)
		 	fittings_sound_function(d_smoke_sw, 164, tumbler, false)
		 	fittings_sound_function(nas_count_on, 165, tumbler, false)
		 	fittings_sound_function(SAU_on, 166, button, false)
		 	fittings_sound_function(MK_GPK_mode, 167, metal_switch, false)
		 	fittings_sound_function(ks_8_zk_correction_anim, 168, tumbler, false)
		 	fittings_sound_function(dg_north_south_sw, 169, tumbler, false)
		 	fittings_sound_function(dg_main_spare_sw, 170, tumbler, false)
		 	fittings_sound_function(ks_8_fast_adj_knob_anim, 171, button, false)
		 	fittings_sound_function(adf1_nav1_sw, 172, tumbler, false)
		 	fittings_sound_function(adf2_nav2_sw, 173, tumbler, false)
		 	fittings_sound_function(brake_gs_pump_manual, 174, tumbler, false)
		 	fittings_sound_function(brake_gs_accum_charg, 175, button, false)
		 	fittings_sound_function(so_121vm_check, 176, tumbler, false)
		 	fittings_sound_function(so_121vm_check_cup, 177, cup, false)
		 	fittings_sound_function(stab_dice_cup, 178, cup, false)
		 	fittings_sound_function(ZK_to_NKP_LhRh, 179, tumbler, false)
		 	fittings_sound_function(test_SVK_knob, 180, plastic_btn, false)
		 	fittings_sound_function(caution_mdl_btn, 181, button, false)
		 	fittings_sound_function(locator_onof, 182, tumbler, false) 
		 	fittings_sound_function(contur_on_off_knob_rh, 183, plastic_btn, false)
		 	fittings_sound_function(rls_btn, 184, plastic_btn, false)
		 	fittings_sound_function(contur_nav_btn, 185, plastic_btn, false)
		 	fittings_sound_function(tcas_btn, 186, plastic_btn, false)
		 	fittings_sound_function(taws_btn, 187, plastic_btn, false)
		 	fittings_sound_function(scale_btn, 188, plastic_btn, false)
		 	fittings_sound_function(scale_minus_btn, 189, plastic_btn, false)
		 	fittings_sound_function(info_button1_btn, 190, plastic_btn, false)
		 	fittings_sound_function(info_button2_btn, 191, plastic_btn, false)
		 	fittings_sound_function(info_button3_btn, 192, plastic_btn, false) 
		 	fittings_sound_function(info_button_rotn_btn, 193, plastic_btn, false)
		 	fittings_sound_function(rls_btn_rh, 194, plastic_btn, false)
		 	fittings_sound_function(contur_nav_btn_rh, 195, plastic_btn, false)
		 	fittings_sound_function(tcas_btn_rh, 196, plastic_btn, false)
		 	fittings_sound_function(taws_btn_rh, 197, plastic_btn, false)
		 	fittings_sound_function(scale_btn_rh, 198, plastic_btn, false)
		 	fittings_sound_function(scale_minus_btn_rh, 199, plastic_btn, false)
		 	fittings_sound_function(info_button1_btn_rh, 200, plastic_btn, false)
		 	fittings_sound_function(info_button2_btn_rh, 201, plastic_btn, false)
		 	fittings_sound_function(info_button3_btn_rh, 202, plastic_btn, false) 
		 	fittings_sound_function(info_button_rotn_btn_rh, 203, plastic_btn, false)
		 	fittings_sound_function(exit_lights_sw, 204, tumbler, false)
		 	fittings_sound_function(salon_lights_sw, 205, tumbler, false)
		 	fittings_sound_function(salon_night_light_sw, 206, tumbler, false)
		 	fittings_sound_function(kitchen_lights_sw, 207, tumbler, false) 
		 	fittings_sound_function(air_press_syst_115_power_sw, 208, tumbler, false)
		 	fittings_sound_function(APU_bleed_air_onground_sw, 209, tumbler, false)
		 	fittings_sound_function(APU_bleed_air_cup, 210, cup, false)
			fittings_sound_function(all_salon_warm_sw, 211, tumbler, false)
			fittings_sound_function(cockpit_glass_warm_sw, 212, tumbler, false)
			fittings_sound_function(dump_to_altitude_sw, 213, tumbler, false)
			fittings_sound_function(dump_to_altitude_cup, 214, cup, false)
			fittings_sound_function(no_bleed_vent_sw, 215, tumbler, false)
			fittings_sound_function(no_bleed_vent_cup, 216, cup, false)
			fittings_sound_function(puls_siren_sw, 217, tumbler, false)
			fittings_sound_function(spu_net_lh, 218, tumbler, false)
			fittings_sound_function(spu_radio_lh, 219, tumbler, false)
			fittings_sound_function(AoA_test_knob, 220, button, false)
			fittings_sound_function(AoA_test_reset_knob, 221, plastic_btn, false)
			fittings_sound_function(sot_LH_sw, 222, tumbler, false)
			fittings_sound_function(sot_RH_sw, 223, tumbler, false)
			fittings_sound_function(sot_LH_cup, 224, cup, false)
			fittings_sound_function(sot_RH_cup, 225, cup, false)
			fittings_sound_function(booster_cup, 226, cup, false)
			fittings_sound_function(aileron_trim_sw_left, 227, trim_sw, false)
			fittings_sound_function(rudder_trim_sw_left, 228, trim_sw, false)
			fittings_sound_function(aileron_trim_sw_right, 229, trim_sw, false)
			fittings_sound_function(rudder_trim_sw_right, 230, trim_sw, false)
			fittings_sound_function(booster_sw, 231, tumbler, false)
			fittings_sound_function(lamp_check_knob, 232, button, false)
			fittings_sound_function(lamp_check_knob_RH, 233, button, false)
			fittings_sound_function(trspr_ident_knob, 234, plastic_btn, false)
			fittings_sound_function(domestic_bus_sw, 235, tumbler, false)
			fittings_sound_function(work_control_sw, 236, tumbler, false)
			fittings_sound_function(land_sea_sw, 237, tumbler, false)
			fittings_sound_function(SSOS_test_DK, 238, plastic_btn, false)
			fittings_sound_function(SSOS_test_HH, 239, plastic_btn, false)
			fittings_sound_function(SSOS_test_HV, 240, plastic_btn, false)
			fittings_sound_function(dme_control_btn, 241, plastic_btn, false)
			fittings_sound_function(trim_RV_off_cup, 242, cup, false)
			fittings_sound_function(trim_RV_off, 243, tumbler, false)
			fittings_sound_function(RTSV_left_test_knob, 244, button, false)
			fittings_sound_function(RTSV_right_test_knob, 245, button, false)
			fittings_sound_function(acs_tik_tik, 246, button, false)
			fittings_sound_function(vbe_on, 247, tumbler, false)
			fittings_sound_function(vbe_2_on, 248, tumbler, false)
            fittings_sound_function(nweel_stering_sys_arm, 249, tumbler, false)		
            fittings_sound_function(vent_1_sw, 250, tumbler, false)	
            fittings_sound_function(ailstopper, 251, leveler, false)
            fittings_sound_function(engn_cutoff_left, 252, plastic_btn, false)
			fittings_sound_function(engn_cutoff_right, 253, plastic_btn, false)
			fittings_sound_function(rudder_trim_center, 254, button, false)
			fittings_sound_function(aileron_trim_center, 255, button, false)
			fittings_sound_function(it_ctrl_knob_left, 256, button, false)
			fittings_sound_function(it_ctrl_knob_right, 257, button, false)
			fittings_sound_function(sht_b_anim, 258, button, false)
			fittings_sound_function(sht_b_anim_2, 259, button, false)
			fittings_sound_function(ra_test_copilot, 260, button, false)
            fittings_sound_function(NKP_copilot, 261, tumbler, false)
			fittings_sound_function(vent_2_sw, 262, tumbler, false)
            fittings_sound_function(spu_net_rh, 263, tumbler, false)
			fittings_sound_function(spu_radio_rh, 264, tumbler, false)
			fittings_sound_function(cabin_flood_light_sw_2, 265, tumbler, false)
			fittings_sound_function(battery_on_bus_knob, 266, tumbler, false)
			fittings_sound_function(galley_pwr, 267, tumbler, false)
			fittings_sound_function(rsbn_azs_nav, 268, tumbler, false)
			fittings_sound_function(izd20_sw, 269, tumbler, false)
			fittings_sound_function(uvid_feet_sw_nav, 270, tumbler, false)
			fittings_sound_function(vih_v_spu_nav, 271, tumbler, false)
			fittings_sound_function(kppm_mode, 272, tumbler, false)
			fittings_sound_function(stabil_ga_main, 273, tumbler, false)
			fittings_sound_function(stabil_ga_reserv, 274, tumbler, false)
			fittings_sound_function(mars_on, 275, tumbler, false)
			fittings_sound_function(msrp_mlp_1, 276, tumbler, false)
			fittings_sound_function(msrp_mlp_2, 277, tumbler, false)
			fittings_sound_function(msrp_night_day, 278, tumbler, false)
			fittings_sound_function(lamp_test_msrp, 279, button, false)
			fittings_sound_function(adf_vor_USH_1_sw, 280, tumbler, false)
			fittings_sound_function(adf_vor_USH_2_sw, 281, tumbler, false)
			fittings_sound_function(vent_3_sw, 282, tumbler, false)
			fittings_sound_function(navigator_windshld_dice, 283, tumbler, false)
			fittings_sound_function(rsbn_azimut_selector_lock, 284, cup, false)
			fittings_sound_function(rsbn_orbit_selector_lock, 285, cup, false)
			fittings_sound_function(rsbn_targetangle_selector_lock, 286, cup, false)
			fittings_sound_function(rsbn_targetdistance_selector_lock, 287, cup, false)
			fittings_sound_function(rsbn_zpu_selector_lock, 288, cup, false)
			fittings_sound_function(tcas_on, 289, tumbler, false)
			fittings_sound_function(var_on_1, 290, tumbler, false)
			fittings_sound_function(var_on_2, 291, tumbler, false)
			fittings_sound_function(gps_azs, 292, tumbler, false)
			fittings_sound_function(gps2_power, 293, tumbler, false)
			fittings_sound_function(pt200c_agd, 294, tumbler, false)
			fittings_sound_function(pt200c_agleft, 295, tumbler, false)
			fittings_sound_function(gs_accum_cb, 296, tumbler, false)
			fittings_sound_function(LH_arret, 297, button, false)
			fittings_sound_function(RH_arret, 298, button, false)
	
			
	-------------------button_sound_function sound_check_button[20]---------------------
			button_sound_function(adf1_mode, 1, metal_switch, 100)
			button_sound_function(adf2_mode, 2, metal_switch, 100)
			button_sound_function(fuel_indkr_sw, 3, metal_switch, 100) 
			button_sound_function(gear_hdl_pos, 4, sw_gear, 100)
			button_sound_function(pt_1500c_sw, 5, tumbler, 100)
			button_sound_function(voltmetr_num, 6, metal_switch, 100) 
			button_sound_function(pt_voltmetr_select, 7, metal_switch, 100)
			button_sound_function(trspr_mode_sw, 8, galet, 300)
			button_sound_function(trspr_1, 9, rot_click, 400)
			button_sound_function(trspr_10, 10, rot_click, 400)
			button_sound_function(trspr_100, 11, rot_click, 400)
			button_sound_function(trspr_1000, 12, rot_click, 400)
			button_sound_function(anim_parkbrake, 13, park_brk, 150)
			button_sound_function(tx_sw, 14, tumbler, 100)
			button_sound_function(vvr_sw, 15, tumbler, 100)
			button_sound_function(system_temperature_galet, 16, metal_switch, 100)
			button_sound_function(warm_cockpit_sw, 17, tumbler, 100)
			button_sound_function(warm_salon1_sw, 18, tumbler, 100)
			button_sound_function(warm_salon2_sw, 19, tumbler, 100)
			button_sound_function(condn_temp_set_sw, 20, rot_click, 300)
			button_sound_function(salon1_temp_set_sw, 21, rot_click, 300)
			button_sound_function(salon2_temp_set_sw, 22, rot_click, 300)
			button_sound_function(spu_mode_lh, 23, metal_switch, 300)
			button_sound_function(spu_volume_lh, 24, rot_click, 300)
			button_sound_function(flap_ratio, 25, SW_FLAPS, 100)
			button_sound_function(spu_mode_rh, 26, metal_switch, 300)
			button_sound_function(cabin_press_set_ft, 27, metal_switch, 300)
			button_sound_function(trspr_misc_mode, 28, metal_switch, 300)
			button_sound_function(ampregulator_1_sw, 29, rot_click, 300)
			button_sound_function(ampregulator_2_sw, 30, rot_click, 300)
			button_sound_function(ampregulator_3_sw, 31, rot_click, 300)
			button_sound_function(ampregulator_4_sw, 32, rot_click, 300)
			button_sound_function(LBU_needle, 33, rot_click, 300)

			-- button_sound_function(rsbn_zpu_selector, 34, rot_click, 300)
			-- button_sound_function(rsbn_targetangle_selector, 35, rot_click, 300)
			-- button_sound_function(rsbn_targetdistance_selector, 36, rot_click, 300)
			-- button_sound_function(rsbn_azimut_selector, 37, rot_click, 300)
			-- button_sound_function(rsbn_orbit_selector, 38, rot_click, 300)

	------------------systems_sound_function------------------------------------------		
				

		    	-- if get(takeoff_st_flag) == 2 then
			    	-- if t_off_speed_flag == 0 then	
			    		-- if get(airspeed_kts_pilot) > 156.59 and get(airspeed_kts_pilot) < 158 then
			    			-- sasl.al.setSampleGain (TakeoffSpeed, 550)
							-- systems_sound_function(TakeoffSpeed, false)
							-- t_off_speed_flag = 1
			    		-- end
			    	-- end
			    -- elseif get(takeoff_st_flag) == 0 then
			    	-- t_off_speed_flag = 0
		    	-- end
				
				if get(seconds_Clock) > 0 then
				sasl.al.setSampleGain (acs_tik_tik, 550)
				systems_sound_function(acs_tik_tik, false)
				end
		        
		        if get(radio_altimeter_height_ft_pilot) > 200 then
					if get(landing_flag) == 1 and get(altitude_ft_pilot) > 817 and get(altitude_ft_pilot) < 820 then
						sasl.al.setSampleGain (m250, 550)
						systems_sound_function(m250, false)
					end
					if get(landing_flag) == 1 and get(altitude_ft_pilot) > 653 and get(altitude_ft_pilot) < 656 then
						sasl.al.setSampleGain (m200, 550)
						systems_sound_function(m200, false)
					end
					if get(landing_flag) == 1 and get(altitude_ft_pilot) > 489 and get(altitude_ft_pilot) < 492 then
						sasl.al.setSampleGain (m150, 550)
						systems_sound_function(m150, false)
					end
					if get(landing_flag) == 1 and get(altitude_ft_pilot) > 325 and get(altitude_ft_pilot) < 328 then
						sasl.al.setSampleGain (m100, 550)
						systems_sound_function(m100, false)
					end
					if get(landing_flag) == 1 and get(altitude_ft_pilot) > 300 and get(altitude_ft_pilot) < 305 then
						sasl.al.setSampleGain (decision, 550)
						systems_sound_function(decision, false)
					end
				else
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 196 and get(radio_altimeter_height_ft_pilot) < 197 then
						sasl.al.setSampleGain (N060, 550)
						systems_sound_function(N060, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 163 and get(radio_altimeter_height_ft_pilot) < 164 then
						sasl.al.setSampleGain (N050, 550)
						systems_sound_function(N050, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 130 and get(radio_altimeter_height_ft_pilot) < 131 then
						sasl.al.setSampleGain (N040, 550)
						systems_sound_function(N040, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 98 and get(radio_altimeter_height_ft_pilot) < 99 then
						sasl.al.setSampleGain (N030, 550)
						systems_sound_function(N030, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 65 and get(radio_altimeter_height_ft_pilot) < 65.6 then
						sasl.al.setSampleGain (N020, 550)
						systems_sound_function(N020, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 49.3 and get(radio_altimeter_height_ft_pilot) < 49.6 then
						sasl.al.setSampleGain (N015, 550)
						systems_sound_function(N015, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 32.7 and get(radio_altimeter_height_ft_pilot) < 33 then
						sasl.al.setSampleGain (N010, 550)
						systems_sound_function(N010, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 22.67 and get(radio_altimeter_height_ft_pilot) < 22.97 then
						sasl.al.setSampleGain (N007, 550)
						systems_sound_function(N007, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 16.1 and get(radio_altimeter_height_ft_pilot) < 16.4 then
						sasl.al.setSampleGain (N005, 550)
						systems_sound_function(N005, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 12.9 and get(radio_altimeter_height_ft_pilot) < 13.2 then
						sasl.al.setSampleGain (N004, 550)
						systems_sound_function(N004, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 9.54 and get(radio_altimeter_height_ft_pilot) < 9.84 then
						sasl.al.setSampleGain (N003, 550)
						systems_sound_function(N003, false)
					end
					if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 6.26 and get(radio_altimeter_height_ft_pilot) < 6.56 then
						sasl.al.setSampleGain (N002, 550)
						systems_sound_function(N002, false)
					end
						--[[if get(landing_flag) == 1 and get(radio_altimeter_height_ft_pilot) > 0 and get(radio_altimeter_height_ft_pilot) < 3.28 then
							sasl.al.setSampleGain (N001, 550)
							systems_sound_function(N001, false)
						end--]]
		        --end
		    end
			if get(airspeed_kts_pilot) > 51 and get(airspeed_kts_pilot) < 52 then
				t_off_fl = get(airspeed_kts_pilot)
			elseif get(airspeed_kts_pilot) > 55 then
				t_off_fl = 1000
			end
			if get(airspeed_kts_pilot) > 54 and get(airspeed_kts_pilot) < 55 then
				if get(airspeed_kts_pilot) > t_off_fl then
				sasl.al.setSampleGain (SpeedInc, 550)
				systems_sound_function(SpeedInc, false)
				end
			end

			if get(app_state_flag) == 1 and get(airspeed_kts_pilot) > 80 and get(airspeed_kts_pilot) < 81 then
				sasl.al.setSampleGain (N150, 550)
				systems_sound_function(N150, false)
			end
			if get(app_state_flag) == 1 and get(airspeed_kts_pilot) > 91 and get(airspeed_kts_pilot) < 92 then
				sasl.al.setSampleGain (N170, 550)
				systems_sound_function(N170, false)
			end
			if get(app_state_flag) == 1 and get(airspeed_kts_pilot) > 101.5 and get(airspeed_kts_pilot) < 102.5 then
				sasl.al.setSampleGain (N190, 550)
				systems_sound_function(N190, false)
			end
			if get(app_state_flag) == 1 and get(airspeed_kts_pilot) > 112.5 and get(airspeed_kts_pilot) < 113.5 then
				sasl.al.setSampleGain (N210, 550)
				systems_sound_function(N210, false)
			end
			-- if get(app_state_flag) == 1 and get(landing_flag) == 0 and get(airspeed_kts_pilot) > 129 and 
				-- get(airspeed_kts_pilot) < 130 and get(is_in_replay) ~= 1 then
				-- sasl.al.setSampleGain (DecisionSpeed, 550)
				-- systems_sound_function(DecisionSpeed, false)
			-- end
			-- if get(app_state_flag) == 1 and get(landing_flag) == 0 and get(airspeed_kts_pilot) > 140 and 
				-- get(airspeed_kts_pilot) < 141 and get(is_in_replay) ~= 1 then
				-- sasl.al.setSampleGain (RotationSpeed, 550)
				-- systems_sound_function(RotationSpeed, false)
			-- end

			if get(deploy_ratio_1) > 0.4 and get(deploy_ratio_1) < 0.5 then
				gear_lamp_stt = 1
			end
			if get(deploy_nose_greenlight) == 1 and get(deploy_LH_greenlight) == 1 and get(deploy_RH_greenlight) == 1 then
				if gear_lamp_stt == 1 then
					gear_lamp_stt = 0
					sasl.al.setSampleGain (gear_down, 550)
					systems_sound_function(gear_down, false)
				end
			end
			if get(deploy_nose_greenlight) == 0 and get(deploy_LH_greenlight) == 0 and get(deploy_RH_greenlight) == 0 and
			   get(deploy_nose_redlight) == 0 and get(deploy_LH_redlight) == 0 and get(deploy_RH_redlight) == 0 then
				if gear_lamp_stt == 1 then
					gear_lamp_stt = 0
					sasl.al.setSampleGain (gear_up, 550)
					systems_sound_function(gear_up, false)
				end
			end

			--[[if get(autothrottle_enabled) == 1 and get(at_power) == 1 then
              	if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(autopilot_disco) then
            		sasl.al.playSample(autopilot_disco)
            	else sasl.al.pauseSample (autopilot_disco)
              		sasl.al.stopSample(autopilot_disco)
            	end 
          	end--]]

          	if get(gear_warn_off) == 0 then
          		if get(ext_gear_warn) == 1 then
          			sasl.al.setSampleGain (G_warn, 350)
          		 	if not sasl.al.isSamplePlaying (G_warn) and not sasl.al.isSamplePlaying (g_warn_low_spd) and not sasl.al.isSamplePlaying (g_warn) then 
          		 		sasl.al.playSample(G_warn)
                    end              ----------------------!!!!!!!!!!!!!!!!!!!!!!!!!
          		else sasl.al.pauseSample(G_warn)   -- !!!!!!!!!!!!!!!!!
          		sasl.al.stopSample(G_warn) 
          		end
            else sasl.al.pauseSample(G_warn)   -- !!!!!!!!!!!!!!!!!
          		sasl.al.stopSample(G_warn)
          		sasl.al.pauseSample(g_warn_low_spd)   -- !!!!!!!!!!!!!!!!!
          		sasl.al.stopSample(g_warn_low_spd)
          		sasl.al.pauseSample(g_warn)   -- !!!!!!!!!!!!!!!!!
          		sasl.al.stopSample(g_warn) 
            end
            
            if get(gear_warn_off) == 0 then	
            	if 	get(ext_gear_warn_low_speed) == 1 then
            		sasl.al.setSampleGain (g_warn_low_spd, 350)
					if not sasl.al.isSamplePlaying (g_warn_low_spd) and not sasl.al.isSamplePlaying (g_warn) and not sasl.al.isSamplePlaying (G_warn) then 
          		 		sasl.al.playSample(g_warn_low_spd)
                	end-----------------!!!!!!!!!!!!!!!!!!!!!!!!!!
          		else sasl.al.pauseSample(g_warn_low_spd)   -- !!!!!!!!!!!!!!!!!
          			sasl.al.stopSample(g_warn_low_spd) 
          		end 

				if get(deploy_flaps_now_light) == 1 then
          			sasl.al.setSampleGain (g_warn, 350)
          		 	if not sasl.al.isSamplePlaying (g_warn) then 
          		 		sasl.al.playSample(g_warn)
          		 	end  ---------------!!!!!!!!!!!!!!!!!!!
          		else sasl.al.pauseSample(g_warn)   -- !!!!!!!!!!!!!!!!!
          		sasl.al.stopSample(g_warn) 
          		end
          	else sasl.al.pauseSample(G_warn)   -- !!!!!!!!!!!!!!!!!
          		sasl.al.stopSample(G_warn)
          		sasl.al.pauseSample(g_warn_low_spd)   -- !!!!!!!!!!!!!!!!!
          		sasl.al.stopSample(g_warn_low_spd)
          		sasl.al.pauseSample(g_warn)   -- !!!!!!!!!!!!!!!!!
          		sasl.al.stopSample(g_warn)
          	end

          		if get(aoa_alarm_flag) == 1 then
          			if get(AoA_tesing_flg) == 0 then 
	          			sasl.al.setSampleGain (ssos, 1000) 
	          		 	if not sasl.al.isSamplePlaying (ssos) and get(lamp_check_knob) == 0
   							and get(lamp_check_knob_RH) == 0 then 
	          		 		sasl.al.playSample(ssos)
	          		 	end
          		 	end
          		 	if get(AoA_tesing_flg) == 1 then
          		 		if timer_siren_aoa < 1 then
          		 			timer_siren_aoa = timer_siren_aoa + 0.01
          					sasl.al.setSampleGain (ssos, 1000)
          		 			if not sasl.al.isSamplePlaying (ssos) and get(lamp_check_knob) == 0
   							and get(lamp_check_knob_RH) == 0 then 
          		 				sasl.al.playSample(ssos)
          		 			end
          		 		else
          		 			sasl.al.pauseSample(ssos)
          					sasl.al.stopSample(ssos)
          		 			timer_siren_aoa = 1
          		 		end

          		 	end  ---------------!!!!!!!!!!!!!!!!!!!
          		else sasl.al.pauseSample(ssos)   -- !!!!!!!!!!!!!!!!!
          			sasl.al.stopSample(ssos)
          			timer_siren_aoa = 0
          		end

	          	if get(puls_siren_sw) == 1 then	
	          		if get(overspeed_pilot) == 1 then
	          			sasl.al.setSampleGain (overspeed, 350)
	          		 	if not sasl.al.isSamplePlaying (overspeed) and get(lamp_check_knob) == 0 
	          		 	   and get(lamp_check_knob_RH) == 0 then 
	          		 		sasl.al.playSample(overspeed)
	          		 	end
	          		else sasl.al.pauseSample(overspeed)
	          		sasl.al.stopSample(overspeed) 
	          		end
	          		if get(oxy_warn_state) == 1 then
	          			sasl.al.setSampleGain (oxy_warn, 350)
	          		 	if not sasl.al.isSamplePlaying (oxy_warn) then 
	          		 		sasl.al.playSample(oxy_warn)
	          		 	end
	          		else sasl.al.pauseSample(oxy_warn)
	          		sasl.al.stopSample(oxy_warn) 
	          		end
	          	else sasl.al.pauseSample(overspeed)
	          		sasl.al.stopSample(overspeed)
	          		sasl.al.pauseSample(oxy_warn)
	          		sasl.al.stopSample(oxy_warn)
	          	end
				

          		--[[if (get(flap_handle_deploy_ratio) > 0 and get(flap_handle_deploy_ratio) < 0.32) then
          			sasl.al.setSampleGain (flaps_move, 30)

          			if not sasl.al.isSamplePlaying (flaps_move) then 
          		 		sasl.al.playSample(flaps_move)
          		 	end
          		elseif (get(flap_handle_deploy_ratio) > 0.334 and get(flap_handle_deploy_ratio) < 0.65) then
          			sasl.al.setSampleGain (flaps_move, 30)
          			if not sasl.al.isSamplePlaying (flaps_move) then 
          		 		sasl.al.playSample(flaps_move)
          		 	end
          		elseif (get(flap_handle_deploy_ratio) > 0.666667 and get(flap_handle_deploy_ratio) < 1) then
          			sasl.al.setSampleGain (flaps_move, 30)
          			if not sasl.al.isSamplePlaying (flaps_move) then 
          		 		sasl.al.playSample(flaps_move)
          		 	end--]]
          		--[[else sasl.al.pauseSample(flaps_move)
          		sasl.al.stopSample(flaps_move)--]] 
          		--end

                    -------------- FMOD dref handlers ----------------- 
        if get(reverser_on_LH) == 1 or get(reverser_on_RH) == 1 then
        	set(revers_sound_LH, get(N1_percent_lh))
        	set(revers_sound_RH, get(N1_percent_rh))
        else set(revers_sound_LH, 0)
        	set(revers_sound_RH, 0)
        end

       fmod_sound_handl_long(diss_state_flag, diss_sound_handl, 0.0025)

       if get(pt_200c_volt) > 34 then
       		if get(ks_8_sw) == 1 then
    			set(ks_8_sound_handl, get(ks_8_sound_handl) + 0.0025)
    			set(ks_8_sound_handl_neg, 0)
    			ks_state_flag = 1
    			if get(ks_8_sound_handl) > 1 then
      				set(ks_8_sound_handl, 1)
    			end
  			end
  			if get(ks_8_sw) == 0 and ks_state_flag == 1 then
  				ks_state_flag = 0
   			 	set(ks_8_sound_handl_neg, get(ks_8_sound_handl_neg) - 0.0025)
   			 	set(ks_8_sound_handl, 0)
    			if get(ks_8_sound_handl_neg) < -1 then
      				set(ks_8_sound_handl_neg, -1)
   			 	end
  			end
  		end

	end
end

