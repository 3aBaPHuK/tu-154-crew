----------------- Clock ------------------------------
Cdr_i("timer_start_stop", "cust/t134/instruments/timer_start_stop")
Cdr_i("start_FLtmr", "cust/t134/instruments/start_FLtmr")
Cdr_i("seconds_Timer", "cust/t134/instruments/seconds_Timer")
Cdr_i("minuts_Timer", "cust/t134/instruments/minuts_Timer")
Cdr_i("hours_Fltimer", "cust/t134/instruments/hours_Fltimer")
Cdr_i("mints_Fltimer", "cust/t134/instruments/mints_Fltimer")
Cdr_i("hours_Clock", "cust/t134/instruments/hours_Clock")
Cdref("minutes_Clock", "cust/t134/instruments/minutes_Clock")
Cdr_i("seconds_Clock", "cust/t134/instruments/seconds_Clock")
Cdr_i("clockFlag", "cust/t134/instruments/clockFlag")

dr_i("zulu_time_sec", "sim/time/zulu_time_sec")
dr_i("elapsed_time_seconds", "sim/cockpit2/clock_timer/elapsed_time_seconds")
dr_i("elapsed_time_minutes", "sim/cockpit2/clock_timer/elapsed_time_minutes")
dr_i("timer_is_running_sec", "sim/time/timer_is_running_sec")
dr_i("timer_elapsed_time_sec", "sim/time/timer_elapsed_time_sec")

                    ------ Flaps Ind ---------------
dr_f("flap1_deploy_ratio", "sim/flightmodel2/controls/flap1_deploy_ratio")
dr_f("flap2_deploy_ratio", "sim/flightmodel2/controls/flap2_deploy_ratio")

                    ----- FuelFlow ind --------------
dr_f_arr_get("fuel_flow_kg_sec_LEng", "sim/cockpit2/engine/indicators/fuel_flow_kg_sec", 1)
dr_f_arr_get("fuel_flow_kg_sec_REng", "sim/cockpit2/engine/indicators/fuel_flow_kg_sec", 2)
Cdref("FF_th_LEng", "cust/t134/instruments/FF_th_LEng")
Cdref("FF_th_REng", "cust/t134/instruments/FF_th_REng")
Cdref("fuel_count_needle_LH", "cust/t134/instruments/fuel_count_needle_LH")
Cdref("fuel_count_needle_RH", "cust/t134/instruments/fuel_count_needle_RH")
Cdref("RTSV_10_LH", "cust/t134/instruments/RTSV_10_LH")
Cdref("RTSV_10_RH", "cust/t134/instruments/RTSV_10_RH")
Cdr_i("RTSV_10_left_sw", "cust/t134/instruments/RTSV_10_left_sw")
Cdr_i("RTSV_10_right_sw", "cust/t134/instruments/RTSV_10_right_sw")
Cdr_i("RTSV_right_test_knob", "cust/t134/instruments/RTSV_right_test_knob")
Cdr_i("RTSV_left_test_knob", "cust/t134/instruments/RTSV_left_test_knob")

-----------------MSRP-----------------------
Cdr_i("MSRP_sw", "cust/t134/instruments/MSRP_sw")
--Cdr_i("MSRP_power","cust/t134/instruments/MSRP_power")
MSRP_power = createGlobalPropertyi("cust/t134/instruments/MSRP_power")
--------------MISC--------------------------
Cdr_i("fasten_sb_sw", "cust/t134/instruments/fasten_sb_sw")
Cdr_i("d_smoke_sw", "cust/t134/instruments/d_smoke_sw")
Cdr_i("d_smoke_tablo_on", "cust/t134/instruments/d_smoke_tablo_on")
Cdr_i("fasten_sb_tablo_on", "cust/t134/instruments/fasten_sb_tablo_on")
Cdr_i("exit_lights_sw", "cust/t134/instruments/exit_lights_sw")
Cdref("exit_lights_tablo", "cust/t134/instruments/exit_lights_tablo")
Cdref("salon_lights", "cust/t134/instruments/salon_lights")
Cdref("kitchen_lights", "cust/t134/instruments/kitchen_lights")
Cdr_i("salon_lights_sw", "cust/t134/instruments/salon_lights_sw")
Cdr_i("salon_night_light_sw", "cust/t134/instruments/salon_night_light_sw")
Cdr_i("kitchen_lights_sw", "cust/t134/instruments/kitchen_lights_sw")
--Cdref("ailstopper", "cust/t134/instruments/ailstopper") -- in systems.lua


dr_f_arr_get("main_door_open_ratio", "sim/flightmodel2/misc/door_open_ratio", 1)
dr_f_arr_get("cabin_door_open_ratio", "sim/flightmodel2/misc/door_open_ratio", 3)

                    ----- AoA ind ----
Cdref("AoA_limiter", "cust/t134/instruments/AoA_limiter")
Cdref("AoA_needle", "cust/t134/instruments/AoA_needle")
dr_f("AoA_angle_degrees", "sim/flightmodel2/misc/AoA_angle_degrees")
-- dr_i("onground_any", "sim/flightmodel/failures/onground_any")  -- in electro_sys.lua
dr_f("mach_pilot", "sim/cockpit2/gauges/indicators/mach_pilot")
dr_f_arr_get("nose_vertical_deflection_mtr", "sim/flightmodel2/gear/tire_vertical_deflection_mtr", 1) -- nose gear		
Cdref("AoA_Test", "cust/t134/instruments/AoA_Test")
dr_f("g_nrml", "sim/flightmodel/forces/g_nrml")
Cdref("g_limit", "cust/t134/instruments/g_limit")
Cdr_i("aoa_sw", "cust/t134/instruments/aoa_sw")
Cdr_i("aoa_alarm_flag", "cust/t134/instruments/aoa_alarm_flag")
Cdr_i("aoa_alarm_lamp", "cust/t134/instruments/aoa_alarm_lamp")
Cdr_i("AoA_test_knob", "cust/t134/instruments/AoA_test_knob")
Cdr_i("AoA_test_reset_knob", "cust/t134/instruments/AoA_test_reset_knob")
Cdref("AoA_tesing_flg", "cust/t134/instruments/AoA_tesing_flg")
Cdr_i("overforse_lamp", "cust/t134/instruments/overforse_lamp")
                  ------- IAS -------
Cdref("true_airspeed_pil", "cust/t134/instruments/true_airspeed_pil")
Cdref("true_airspeed_copil", "cust/t134/instruments/true_airspeed_copil")
dr_f("true_airspeed_kts_pilot", "sim/cockpit2/gauges/indicators/true_airspeed_kts_pilot")
dr_f("true_airspeed_kts_copilot", "sim/cockpit2/gauges/indicators/true_airspeed_kts_copilot")

                  -------- MISC -------
Cdref("seatLH_mv", "cust/t134/instruments/seatLH_mv")
Cdref("seatRH_mv", "cust/t134/instruments/seatRH_mv")
Cdref("start_eng_cover_mv", "cust/t134/instruments/start_eng_cover_mv")
dr_f_arr_get("custom_slider_ratio_24", "sim/flightmodel2/misc/custom_slider_ratio", 24)
dr_f_arr_get("custom_slider_ratio_23", "sim/flightmodel2/misc/custom_slider_ratio", 23)
dr_f_arr_get("custom_slider_ratio_20", "sim/flightmodel2/misc/custom_slider_ratio", 20)
dr_f_arr_get("custom_slider_ratio_19", "sim/flightmodel2/misc/custom_slider_ratio", 19)

----------             Interceptor ----------------
Cdr_i("intcr_on", "cust/t134/instruments/intcr_on")
dr_f("speedbrake_ratio", "sim/cockpit2/controls/speedbrake_ratio")
dr_f_arr_get("left_weel_vertical_deflection_mtr", "sim/flightmodel2/gear/tire_vertical_deflection_mtr", 2)
dr_f_arr_get("right_weel_vertical_deflection_mtr", "sim/flightmodel2/gear/tire_vertical_deflection_mtr", 3)

---------             R_Alt ----------------------
Cdr_i("ra_pwr_blanc", "cust/t134/instruments/ra_pwr_blanc")
--Cdr_i("ra_pwr_pil", "cust/t134/instruments/ra_pwr_pil") -- in systems.lua
Cdref("ra_needle_pil", "cust/t134/instruments/ra_needle_pil")
--dr_f("radio_altimeter_height_ft_pilot", "sim/cockpit2/gauges/indicators/radio_altimeter_height_ft_pilot") -- in systems.lua
Cdr_i("ra_test_pilot", "cust/t134/instruments/ra_test_pilot")

Cdr_i("ra_pwr_blanc_copil", "cust/t134/instruments/ra_pwr_blanc_copil")
--Cdr_i("ra_pwr_copil", "cust/t134/instruments/ra_pwr_copil") -- in systems.lua
dr_f("radio_altimeter_height_ft_copilot", "sim/cockpit2/gauges/indicators/radio_altimeter_height_ft_copilot")
Cdref("ra_needle_copil", "cust/t134/instruments/ra_needle_copil")
Cdr_i("ra_test_copilot", "cust/t134/instruments/ra_test_copilot")

dr_f("radio_altimeter_bug_ft_pilot", "sim/cockpit2/gauges/actuators/radio_altimeter_bug_ft_pilot")
Cdref("ra_bug_pilot", "cust/t134/instruments/ra_bug_pilot")
dr_f("radio_altimeter_bug_ft_copilot", "sim/cockpit2/gauges/actuators/radio_altimeter_bug_ft_copilot")
Cdref("ra_bug_copilot", "cust/t134/instruments/ra_bug_copilot")

Cdr_i("desc_hight_lmp", "cust/t134/instruments/desc_hight_lmp") -- "H" lamp pilot
Cdr_i("desc_hight_lmp_cp", "cust/t134/instruments/desc_hight_lmp_cp") -- "H" lamp copilot

----------------- Reverses ---------------------
dr_i("left_revers_inop", "sim/operation/failures/rel_revers0")
dr_i("right_revers_inop", "sim/operation/failures/rel_revers1")
---------------- Fuel\oil press ind ----------------
--[[dr_f_arr_get("ENGN_FF_LH", "sim/flightmodel/engine/ENGN_FF_", 1)
dr_f_arr_get("ENGN_FF_RH", "sim/flightmodel/engine/ENGN_FF_", 2)--]]  -- in main.lua
Cdref("fuel_pressure_lh", "cust/t134/instruments/fuel_pressure_lh")
Cdref("fuel_pressure_rh", "cust/t134/instruments/fuel_pressure_rh")
--[[dr_f_arr_get("ENGN_LH_speed", "sim/flightmodel/engine/ENGN_N2_", 1)  -- in electro_syst.lua
dr_f_arr_get("ENGN_RH_speed", "sim/flightmodel/engine/ENGN_N2_", 2)--]]
Cdref("oil_prs_lh", "cust/t134/instruments/oil_prs_lh")
Cdref("oil_prs_rh", "cust/t134/instruments/oil_prs_rh")
dr_f("temperature_ambient_c", "sim/weather/temperature_ambient_c")
Cdref("oil_tmp_lh", "cust/t134/instruments/oil_tmp_lh")
Cdref("oil_tmp_rh", "cust/t134/instruments/oil_tmp_rh")
Cdref("fuel_lowprs_lh", "cust/t134/instruments/fuel_lowprs_lh")
Cdref("fuel_lowprs_rh", "cust/t134/instruments/fuel_lowprs_rh")
--[[dr_f_arr_get("left_fuel_pressure_psi", "sim/cockpit2/engine/indicators/fuel_pressure_psi", 1)
dr_f_arr_get("right_fuel_pressure_psi", "sim/cockpit2/engine/indicators/fuel_pressure_psi", 2)--]] -- in electro_syst.lua
-------- air tmp --------------
--dr_f("outside_air_temp_degc", "sim/cockpit2/temperature/outside_air_temp_degc") -- in sard_skv.lua
Cdref("outside_air_tmp", "cust/t134/instruments/outside_air_tmp")
-------- GPS ------------------
dr_i("gps_power", "sim/cockpit2/radios/actuators/gps_power")
Cdr_i("gps_azs", "cust/t134/instruments/gps_azs")
Cdr_i("gps_on_of", "cust/t134/instruments/gps_on_of")
--------- Turn Inds ----------
Cdr_i("turn_ind_left_cup", "cust/t134/instruments/turn_ind_left_cup")
--Cdr_i("turn_ind_left_sw", "cust/t134/instruments/turn_ind_left_sw") -- in electro_syst.lua
Cdref("turn_ind_left_ndl", "cust/t134/instruments/turn_ind_left_ndl")
dr_f("turn_rate_roll_deg_pilot", "sim/cockpit2/gauges/indicators/turn_rate_roll_deg_pilot")
Cdr_i("turn_ind_right_cup", "cust/t134/instruments/turn_ind_right_cup")
Cdr_i("turn_ind_right_sw", "cust/t134/instruments/turn_ind_right_sw")
Cdref("turn_ind_right_ndl", "cust/t134/instruments/turn_ind_right_ndl")
dr_f("turn_rate_roll_deg_copilot", "sim/cockpit2/gauges/indicators/turn_rate_roll_deg_copilot")
---------- Voltmeter pilot ---------
Cdref("volt_bat_ndl_pil", "cust/t134/instruments/volt_bat_ndl_pil")
------------- Transponder ---------------
dr_i("transponder_code", "sim/cockpit2/radios/actuators/transponder_code")
dr_i("transponder_light", "sim/cockpit/radios/transponder_light")
dr_i("transponder_mode", "sim/cockpit2/radios/actuators/transponder_mode")
dr_f("transponder_brightness", "sim/cockpit2/radios/indicators/transponder_brightness")
Cdr_i("trspr_1000", "cust/t134/instruments/trspr_1000")
Cdr_i("trspr_100", "cust/t134/instruments/trspr_100")
Cdr_i("trspr_10", "cust/t134/instruments/trspr_10")
Cdr_i("trspr_1", "cust/t134/instruments/trspr_1")
Cdr_i("trspr_test_knob", "cust/t134/instruments/trspr_test_knob")
Cdr_i("trspr_mode_sw", "cust/t134/instruments/trspr_mode_sw")
Cdr_i("trspr_power_sw", "cust/t134/instruments/trspr_power_sw")
Cdr_i("trspr_power_light", "cust/t134/instruments/trspr_power_light")
Cdr_i("trspr_ident_knob", "cust/t134/instruments/trspr_ident_knob")

Cdr_i("trspr_misc_mode", "cust/t134/instruments/trspr_misc_mode")
--------------- Trimmers --------------------
dr_f("aileron_trim", "sim/cockpit2/controls/aileron_trim")
dr_f("rudder_trim", "sim/cockpit2/controls/rudder_trim")
Cdr_i("aileron_trim_sw_left", "cust/t134/instruments/aileron_trim_sw_left")
Cdr_i("rudder_trim_sw_left", "cust/t134/instruments/rudder_trim_sw_left")
Cdr_i("aileron_trim_sw_right", "cust/t134/instruments/aileron_trim_sw_right")
Cdr_i("rudder_trim_sw_right", "cust/t134/instruments/rudder_trim_sw_right")
--[[Cdr_i("aileron_trim_lamp", "cust/t134/instruments/aileron_trim_lamp")
Cdr_i("rn_booster_trim_lamp", "cust/t134/instruments/rn_booster_trim_lamp")  -- in systems.lua
Cdr_i("rn_trim_lamp", "cust/t134/instruments/rn_trim_lamp")--]]
Cdr_i("booster_cup", "cust/t134/instruments/booster_cup")
Cdr_i("booster_sw", "cust/t134/instruments/booster_sw")
Cdr_i("booster_on_lamp", "cust/t134/instruments/booster_on_lamp")
dr_f("acf_rudd_lr", "sim/aircraft/controls/acf_rudd_lr")
dr_f("acf_rudd_rr", "sim/aircraft/controls/acf_rudd_rr")
Cdr_i("dr_134M_lamp_lh", "cust/t134/instruments/dr_134M_lamp_lh")
Cdr_i("dr_134M_lamp_rh", "cust/t134/instruments/dr_134M_lamp_rh")

-------------------------------------------------------------------
dr_f("parkbrake", "sim/flightmodel/controls/parkbrake")
Cdref("anim_parkbrake", "cust/t134/instruments/anim_parkbrake")
-- izd20_sw = createGlobalPropertyi ("cust/t134/instruments/izd20_sw")
Cdr_i("izd20_sw", "cust/t134/instruments/izd20_sw")

local intcr_on_flag = 0
local bat_volts = 0
local ra_hgt_copil_meters = 0
local ra_hgt_copil_meters = 0
local ra_st_flag_copil = 0
local ra_st_flag_pil = 0
local ra_test_flag_pil = 0
local ra_test_flag_copil = 0
local aoa_alarm_timer = 0
local ff_count_LH = 0
local ff_count_RH = 0
local RTSV_LH_temp = 0
local RTSV_RH_temp = 0
local RTSV_LH_timer = 0
local RTSV_RH_timer = 0
local boost_trim_stt = 0
local bug_flag_pilot = 0
local bug_flag_COpilot = 0
local ra_timer_pil = 0
local ra_timer_COpil = 0
local ra_on_flag = 0
local ra_on_flag_COpil = 0

tumbler = sasl.al.loadSample ("sounds/tumbler.wav")
door_opn_cls = sasl.al.loadSample ("sounds/door_op_cl_2.wav")
cabin_opn_cls = sasl.al.loadSample ("sounds/door_op_cl.wav")

acs_btn = sasl.al.loadSample ("sounds/acs_btn.wav")

sasl.al.setSampleGain (tumbler, 380)

set(oil_tmp_lh, get(temperature_ambient_c) - 3)
set(oil_tmp_rh, get(temperature_ambient_c) - 3)

function smooth_needle_on_pil()
	if get(ra_needle_pil) < ra_hgt_pil_meters - 0.5 and ra_st_flag_pil == 0 then
		if get(ra_needle_pil) < 100 then
			set(ra_needle_pil, get(ra_needle_pil) + 2.5)
		else set(ra_needle_pil, get(ra_needle_pil) + 10)
		end 
	else
		set(ra_needle_pil, ra_hgt_pil_meters)
		ra_st_flag_pil = 1 
    end 
end

function smooth_needle_on_copil()
	if get(ra_needle_copil) < ra_hgt_copil_meters - 0.5  then --and ra_st_flag_pil == 0
		if get(ra_needle_copil) < 100 then
			set(ra_needle_copil, get(ra_needle_copil) + 2.5)
		else set(ra_needle_copil, get(ra_needle_copil) + 10)
		end 
	else
		set(ra_needle_copil, ra_hgt_copil_meters)
		ra_st_flag_pil = 1 
    end
end

function smooth_needle_off_pil()
	if get(ra_needle_pil) > 100 then
		set(ra_needle_pil, get(ra_needle_pil) - 10)
	else
		set(ra_needle_pil, get(ra_needle_pil) - 2)
	end 
	if get(ra_needle_pil) <= 0 then
		set(ra_needle_pil, 0)
	end 
end
function smooth_needle_off_copil()
	if get(ra_needle_copil) > 100 then
		set(ra_needle_copil, get(ra_needle_copil) - 10)
	else
		set(ra_needle_copil, get(ra_needle_copil) - 2)
	end 
	if get(ra_needle_copil) <= 0 then
		set(ra_needle_copil, 0)
	end 
end
----------------------------------------------------------------------------------------
transponder_ident = sasl.findCommand("sim/transponder/transponder_ident")
sasl.createCommand("SCS/t134/commands/transponder_id_knob_command", "Transponder ident knob")
transponder_id_knob_command = sasl.findCommand("SCS/t134/commands/transponder_id_knob_command")
function trnr_id_kn_cond(phase)
	--[[if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		set(trspr_ident_knob, 1)
		if get(emergency_115_state) == 1 and get(trspr_power_sw) == 1 then
			commandOnce(transponder_ident)
		end
	end
	if phase == SASL_COMMAND_END then
		set(trspr_ident_knob, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(transponder_id_knob_command, 1, trnr_id_kn_cond)

rudder_trim_right = sasl.findCommand("sim/flight_controls/rudder_trim_right")
rudder_trim_left = sasl.findCommand("sim/flight_controls/rudder_trim_left")
sasl.createCommand("SCS/t134/commands/rudder_trim_left_left_side", "Rudder trimming left, left side")
rudder_trim_left_left_side = sasl.findCommand("SCS/t134/commands/rudder_trim_left_left_side")
function yaw_trim_left_left_sd(phase)
	--[[if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(rudder_trim_sw_left) == 0 then
			set(rudder_trim_sw_left, -1)
		end
		commandOnce(rudder_trim_left)
	end
	if phase == SASL_COMMAND_END then
		set(rudder_trim_sw_left, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(rudder_trim_left_left_side, 1, yaw_trim_left_left_sd)

sasl.createCommand("SCS/t134/commands/rudder_trim_right_left_side", "Rudder trimming right, left side")
rudder_trim_right_left_side = sasl.findCommand("SCS/t134/commands/rudder_trim_right_left_side")
function yaw_trim_right_left_sd(phase)
	--[[if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(rudder_trim_sw_left) == 0 then
			set(rudder_trim_sw_left, 1)
		end
		commandOnce(rudder_trim_right)
	end
	if phase == SASL_COMMAND_END then
		set(rudder_trim_sw_left, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(rudder_trim_right_left_side, 1, yaw_trim_right_left_sd)

sasl.createCommand("SCS/t134/commands/rudder_trim_left_right_side", "Rudder trimming left, right side")
rudder_trim_left_right_side = sasl.findCommand("SCS/t134/commands/rudder_trim_left_right_side")
function yaw_trim_left_right_sd(phase)
	--[[if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(rudder_trim_sw_right) == 0 then
			set(rudder_trim_sw_right, -1)
		end
		commandOnce(rudder_trim_left)
	end
	if phase == SASL_COMMAND_END then
		set(rudder_trim_sw_right, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(rudder_trim_left_right_side, 1, yaw_trim_left_right_sd)

sasl.createCommand("SCS/t134/commands/rudder_trim_right_right_side", "Rudder trimming right, right side")
rudder_trim_right_right_side = sasl.findCommand("SCS/t134/commands/rudder_trim_right_right_side")
function yaw_trim_right_right_sd(phase)
	--[[if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(rudder_trim_sw_right) == 0 then
			set(rudder_trim_sw_right, 1)
		end
		commandOnce(rudder_trim_right)
	end
	if phase == SASL_COMMAND_END then
		set(rudder_trim_sw_right, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(rudder_trim_right_right_side, 1, yaw_trim_right_right_sd)

aileron_trim_left = sasl.findCommand("sim/flight_controls/aileron_trim_left")
aileron_trim_right = sasl.findCommand("sim/flight_controls/aileron_trim_right")
sasl.createCommand("SCS/t134/commands/aileron_trim_left_left_side", "Aileron trimming left, left side")
aileron_trim_left_left_side = sasl.findCommand("SCS/t134/commands/aileron_trim_left_left_side")
function ail_trim_left_left_sd(phase)
	--[[if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(aileron_trim_sw_left) == 0 then
			set(aileron_trim_sw_left, -1)
		end
		commandOnce(aileron_trim_left)
	end
	if phase == SASL_COMMAND_END then
		set(aileron_trim_sw_left, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(aileron_trim_left_left_side, 1, ail_trim_left_left_sd)

sasl.createCommand("SCS/t134/commands/aileron_trim_right_left_side", "Aileron trimming left side")
aileron_trim_right_left_side = sasl.findCommand("SCS/t134/commands/aileron_trim_right_left_side")
function ail_trim_right_left_sd(phase)
	--[[if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(aileron_trim_sw_left) == 0 then
			set(aileron_trim_sw_left, 1)
		end
		commandOnce(aileron_trim_right)
	end
	if phase == SASL_COMMAND_END then
		set(aileron_trim_sw_left, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(aileron_trim_right_left_side, 1, ail_trim_right_left_sd)

sasl.createCommand("SCS/t134/commands/aileron_trim_left_right_side", "Aileron trimming left, right side")
aileron_trim_left_right_side = sasl.findCommand("SCS/t134/commands/aileron_trim_left_right_side")
function ail_trim_left_right_sd(phase)
	--[[if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(aileron_trim_sw_right) == 0 then
			set(aileron_trim_sw_right, -1)
		end
		commandOnce(aileron_trim_left)
	end
	if phase == SASL_COMMAND_END then
		set(aileron_trim_sw_right, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(aileron_trim_left_right_side, 1, ail_trim_left_right_sd)

sasl.createCommand("SCS/t134/commands/aileron_trim_right_right_side", "Aileron trimming right, right side")
aileron_trim_right_right_side = sasl.findCommand("SCS/t134/commands/aileron_trim_right_right_side")
function ail_trim_right_right_sd(phase)
	--[[if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(aileron_trim_sw_right) == 0 then
			set(aileron_trim_sw_right, 1)
		end
		commandOnce(aileron_trim_right)
	end
	if phase == SASL_COMMAND_END then
		set(aileron_trim_sw_right, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(aileron_trim_right_right_side, 1, ail_trim_right_right_sd)

sasl.createCommand("SCS/t134/commands/ra_test_knob_pil", "RadAlt test knob pilot")
ra_test_knob_pil = sasl.findCommand("SCS/t134/commands/ra_test_knob_pil")
function ra_tk(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(ra_test_pilot, 1)
		ra_test_flag_pil = 1
	end 
	if phase == SASL_COMMAND_CONTINUE then
		if get(pt_1500c_volt) > 35 and ra_hgt_pil_meters < 2 then	
			--set(ra_pwr_blanc, 0)
			if get(ra_needle_pil) > get(ra_bug_pilot) then
				bug_flag_pilot = 1
			end
			if get(ra_test_pilot) == 1 and get(ra_pwr_pil) == 1 then --
    			if get(ra_needle_pil) > 20.9 then
    				if get(ra_needle_pil) < 100 then
					set(ra_needle_pil, get(ra_needle_pil) - 2.5)
					else set(ra_needle_pil, get(ra_needle_pil) - 10)
					end
				elseif get(ra_needle_pil) < 19.9 and get(ra_needle_pil) >= 0 then
					set(ra_needle_pil, get(ra_needle_pil) + 2.5)
				else set(ra_needle_pil, 20)
    			end 
    		end		
    	end
	end
	if phase == SASL_COMMAND_END then	
		smooth_needle_off_pil()	 
		ra_test_flag_pil = 0
		set(ra_test_pilot, 0)
		--set(ra_pwr_blanc, 1)
	end 
	return 1 
end
sasl.registerCommandHandler(ra_test_knob_pil, 1, ra_tk)

sasl.createCommand("SCS/t134/commands/ra_test_knob_copil", "RadAlt test knob copilot")
ra_test_knob_copil = sasl.findCommand("SCS/t134/commands/ra_test_knob_copil")
function ra_tk_copil(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(ra_test_copilot, 1)
		ra_test_flag_copil = 1
	end 
	if phase == SASL_COMMAND_CONTINUE then
		if get(pt_1500c_volt) > 35  and ra_hgt_pil_meters < 2 then	
			--set(ra_pwr_blanc_copil, 0)
			if get(ra_needle_copil) > get(ra_bug_copilot) then
				bug_flag_COpilot = 1
			end
			if get(ra_test_copilot) == 1 and get(ra_pwr_copil) == 1 then --
    			if get(ra_needle_copil) > 20.9 then
    				if get(ra_needle_copil) < 100 then
					set(ra_needle_copil, get(ra_needle_copil) - 2.5)
					else set(ra_needle_copil, get(ra_needle_copil) - 10)
					end
				elseif get(ra_needle_copil) < 19.9 and get(ra_needle_copil) >= 0 then
					set(ra_needle_copil, get(ra_needle_copil) + 3) -- 2.5
				else set(ra_needle_copil, 20)
    			end 
    		end		
    	end
    end
	if phase == SASL_COMMAND_END then		 
		ra_test_flag_copil = 0
		set(ra_test_copilot, 0)
		--set(ra_pwr_blanc_copil, 1)
	end 
	return 1 
end
sasl.registerCommandHandler(ra_test_knob_copil, 1, ra_tk_copil)


sasl.createCommand("SCS/t134/commands/intcr_arm", "interceptor arm sw")
intcr_arm = sasl.findCommand("SCS/t134/commands/intcr_arm")
function int_arm(phase)
	if phase == SASL_COMMAND_END then
		if get(intcr_on) == 0 then
			set(intcr_on, 1)
			if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(tumbler) then
          		sasl.al.playSample(tumbler)
        	else sasl.al.pauseSample (tumbler)
           		sasl.al.stopSample(tumbler)
       		end 
		else set(intcr_on, 0)
			if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(tumbler) then
          		sasl.al.playSample(tumbler)
        	else sasl.al.pauseSample (tumbler)
           		sasl.al.stopSample(tumbler)
       		end 
		end 
	end 
	return 1 
end
sasl.registerCommandHandler(intcr_arm, 1, int_arm)

sasl.createCommand("SCS/t134/commands/intcr_disarm", "interceptor disarm sw")
intcr_disarm = sasl.findCommand("SCS/t134/commands/intcr_disarm")
speed_brakes_up_all = sasl.findCommand("sim/flight_controls/speed_brakes_up_all")
function int_disarm(phase)
	if phase == SASL_COMMAND_BEGIN then
		if get(intcr_on) == 0 then
			set(intcr_on, -1)
			if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(tumbler) then
          	sasl.al.playSample(tumbler)
        	else sasl.al.pauseSample (tumbler)
           	sasl.al.stopSample(tumbler)
       		end 
		else set(intcr_on, 0)
			if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(tumbler) then
          	sasl.al.playSample(tumbler)
        	else sasl.al.pauseSample (tumbler)
           	sasl.al.stopSample(tumbler)
       		end 
		end 
	end
	if phase == SASL_COMMAND_END then
		if get(intcr_on) == -1 then
		commandOnce(speed_brakes_up_all)
		end 
	end 	
	return 1 
end
sasl.registerCommandHandler(intcr_disarm, 1, int_disarm)

sasl.createCommand("SCS/t134/commands/intcr_toggle", "interceptor toggle")
intcr_toggle = sasl.findCommand("SCS/t134/commands/intcr_toggle")
speed_brakes_down_all = sasl.findCommand("sim/flight_controls/speed_brakes_down_all")
function intr_tog(phase)
	if phase == SASL_COMMAND_END then
		if get(left_weel_vertical_deflection_mtr) > 0.01 and get(right_weel_vertical_deflection_mtr) > 0.01 and
			get(electro_emergency_network_flag) == 1 and get(main_gs_press) > 170 then
			if get(intcr_on) == 1 then
				if get(speedbrake_ratio) == 0 then
					commandOnce(speed_brakes_down_all)
				elseif get(speedbrake_ratio) > 0 then
					commandOnce(speed_brakes_up_all)
				end 
			end
		else
		end
	end 
	return 1 
end
sasl.registerCommandHandler(intcr_toggle, 1, intr_tog)

sasl.createCommand("SCS/t134/commands/clock_timer_stt_stp_rst", " ")
clock_timer_stt_stp_rst = sasl.findCommand("SCS/t134/commands/clock_timer_stt_stp_rst")
timer_cycle = sasl.findCommand("sim/instruments/timer_cycle")
function tmr_stt_stp(phase)
	if phase == SASL_COMMAND_BEGIN then
	sasl.al.playSample(acs_btn, false)
		set(timer_start_stop, 1)
	end 

	if phase == SASL_COMMAND_END then
		set(timer_start_stop, 0)		
		commandOnce(timer_cycle)
	end
	return 1 
end
sasl.registerCommandHandler(clock_timer_stt_stp_rst, 1, tmr_stt_stp)

sasl.createCommand("SCS/t134/commands/clock_FLtimer_stt_stp_rst", " ")
clock_FLtimer_stt_stp_rst = sasl.findCommand("SCS/t134/commands/clock_FLtimer_stt_stp_rst")
ClockTimer_FLtimer = sasl.createTimer ()
local timerFL_flag = 0
function tmrFL_st_stp(phase)
	if phase == SASL_COMMAND_BEGIN then
	    sasl.al.playSample(acs_btn, false)
		set(start_FLtmr, 1) 
	end 
--[[	if phase == SASL_COMMAND_CONTINUE then
		
	end --]]
	if phase == SASL_COMMAND_END then
		set(start_FLtmr, 0)	
		if sasl.getElapsedSeconds(ClockTimer_FLtimer) == 0 then
			sasl.startTimer(ClockTimer_FLtimer) set(clockFlag, 1)
		elseif sasl.getElapsedSeconds(ClockTimer_FLtimer) > 0 and timerFL_flag == 0 then 
			sasl.stopTimer(ClockTimer_FLtimer) timerFL_flag = 1 set(clockFlag, 2)
		elseif sasl.getElapsedSeconds(ClockTimer_FLtimer) > 0 and timerFL_flag > 0 then
		 sasl.resetTimer(ClockTimer_FLtimer) timerFL_flag = 0 set(clockFlag, 0)
		end	
	end
	return 1 
end
sasl.registerCommandHandler(clock_FLtimer_stt_stp_rst, 1, tmrFL_st_stp)


sasl.createCommand("SCS/t134/commands/pngr_door_toggle", "Passanger door toggle")
pngr_door_toggle = sasl.findCommand("SCS/t134/commands/pngr_door_toggle")
door_open_1 = sasl.findCommand("sim/flight_controls/door_open_1") 
door_close_1 = sasl.findCommand("sim/flight_controls/door_close_1")
function pgr_door_tgl(phase)
	if phase == SASL_COMMAND_BEGIN then
	end 
	if phase == SASL_COMMAND_END then
		if get(main_door_open_ratio) == 0 then
			commandOnce(door_open_1)
			if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(door_opn_cls) then
          		sasl.al.playSample(door_opn_cls)
        	else sasl.al.pauseSample (door_opn_cls)
           		sasl.al.stopSample(door_opn_cls)
       		end 
		elseif get(main_door_open_ratio) == 1 then
			commandOnce(door_close_1)
			if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(door_opn_cls) then
          		sasl.al.playSample(door_opn_cls)
        	else sasl.al.pauseSample (door_opn_cls)
           		sasl.al.stopSample(door_opn_cls)
       		end 
		end
	end
	return 1 
end
sasl.registerCommandHandler(pngr_door_toggle, 1, pgr_door_tgl)

sasl.createCommand("SCS/t134/commands/cabin_door_toggle", "Cabin door toggle")
cabin_door_toggle = sasl.findCommand("SCS/t134/commands/cabin_door_toggle")
door_open_3 = sasl.findCommand("sim/flight_controls/door_open_3") 
door_close_3 = sasl.findCommand("sim/flight_controls/door_close_3")
function cbn_door_tgl(phase)
	if phase == SASL_COMMAND_BEGIN then
	end 
	if phase == SASL_COMMAND_END then
		if get(cabin_door_open_ratio) == 0 then 
			commandOnce(door_open_3)
			if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(cabin_opn_cls) then
          		sasl.al.playSample(cabin_opn_cls)
        	else sasl.al.pauseSample (cabin_opn_cls)
           		sasl.al.stopSample(cabin_opn_cls)
       		end
		elseif get(cabin_door_open_ratio) == 1 then
			commandOnce(door_close_3)
			if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(cabin_opn_cls) then
          		sasl.al.playSample(cabin_opn_cls)
        	else sasl.al.pauseSample (cabin_opn_cls)
           		sasl.al.stopSample(cabin_opn_cls)
       		end
		end
	end
	return 1 
end
sasl.registerCommandHandler(cabin_door_toggle, 1, cbn_door_tgl)


InterpMachAoA = selfInterpolator ({0.4, 0.5, 0.6, 0.7, 0.75, 0.8, 0.82} ,{{11.1, 9.8, 8.5, 7.5, 5.8, 4.4, 3.8}})

local moveFg = 0
local ailstop_tmr = 0
set(AoA_limiter, 11)
slider_19 = sasl.findCommand("sim/operation/slider_19")

function update()
	if get(emergency_115_state) == 1 and get(MSRP_sw) == 1 then
		set(MSRP_power, 1)
	else
		set(MSRP_power, 0)
	end


	set(ailstopper, get(custom_slider_ratio_19))

	if get(ailstopper) > 0.95 then
		if get(onground_any) == 1 then
			set(yoke_ptch_rat, -0.40)
			set(yoke_rll_rat, 0)
			set(yoke_hdng_rat, 0)
			set(yoke_heading_ratio, 0)
			set(yoke_pitch_ratio, 0)
			set(yoke_roll_ratio, 0)
		end
	else
		set(yoke_hdng_rat, get(yoke_heading_ratio))
	end
	

	if get(parkbrake) < 0.4 then
		set(anim_parkbrake, 0)
	else  
		set(anim_parkbrake, get(parkbrake))
	end
	------------- Interseptors -------------------------------
	if get(left_weel_vertical_deflection_mtr) > 0.01 and get(right_weel_vertical_deflection_mtr) > 0.01 and
		get(electro_emergency_network_flag) == 1 and get(main_gs_press) > 170 then
			if get(intcr_on) == 1 then
				intcr_on_flag = 0 
			else
				intcr_on_flag = 1
			end
	else
		intcr_on_flag = 1
	end
	if intcr_on_flag == 1 then
		if get(speedbrake_ratio) > 0 then
			set(speedbrake_ratio, 0)
		end
	end
	--sasl.logInfo("intcr_on_flag : ".. intcr_on_flag)
	---------------- Trimming --------------------------------
	if get(electro_emergency_network_flag) == 1 then
		if get(aileron_trim) == 0 then
			set(aileron_trim_lamp, 1)
		else
			set(aileron_trim_lamp, 0)
		end

		if get(booster_sw) == 1 and (get(flap1_deploy_ratio) + get(flap2_deploy_ratio)) < 0.1 then
			set(booster_on_lamp, 1)
		else
			set(booster_on_lamp, 0)
		end

		boost_trim_stt = get(booster_sw) == 1 and get(ruder_boost_gs_on_sw) == 1 and get(autunom_gs_press) > 16
		if get(rudder_trim) == 0 then
			if boost_trim_stt then
				set(rn_booster_trim_lamp, 1)
				set(rn_trim_lamp, 0)
			else
				set(rn_booster_trim_lamp, 0)
				set(rn_trim_lamp, 1)
			end
		else
			set(rn_booster_trim_lamp, 0)
			set(rn_trim_lamp, 0)                           --   
		end

		if boost_trim_stt and get(onground_any) == 0 and (get(flap1_deploy_ratio) + get(flap2_deploy_ratio)) == 0 then
			set(acf_rudd_lr, 5)
			set(acf_rudd_rr, 5)
		else
			set(acf_rudd_lr, 25)
			set(acf_rudd_rr, 25)
		end

		if get(damper_1_on_off) == 1 then
			set(dr_134M_lamp_lh, 1)
		else
			set(dr_134M_lamp_lh, 0)
		end
		if get(damper_2_on_off) == 1 then
			set(dr_134M_lamp_rh, 1)
		else
			set(dr_134M_lamp_rh, 0)
		end
	else
		set(aileron_trim_lamp, 0)
		set(booster_on_lamp, 0)
		set(rn_booster_trim_lamp, 0)
		set(rn_trim_lamp, 0)
		set(acf_rudd_lr, 25)
		set(acf_rudd_rr, 25)
		set(dr_134M_lamp_rh, 0)
		set(dr_134M_lamp_lh, 0)
	end

	----------- lights no smkng fasten stblts exit -------------
	if get(emergency_115_state) == 1 and get(salon_lights_sw) == 1 then
		set(salon_lights, 1)
	elseif (get(emergency_115_state) == 0 or get(salon_lights_sw) == 0) and get(salon_night_light_sw) == 0 then
		set(salon_lights, 0)
	end

	if get(electro_emergency_network_flag) == 0 and get(emergency_115_state) == 0 then
		set(salon_lights, 0)
	end

	if get(electro_emergency_network_flag) == 1 then
		if get(salon_night_light_sw) == 1 and get(salon_lights_sw) == 0 then
			set(salon_lights, 0.3)
		end
		if get(kitchen_lights_sw) == 1 then
			set(kitchen_lights, 0.7)
		elseif get(kitchen_lights_sw) == 0 and get(salon_lights) > 0.1 then
			set(kitchen_lights, 0.2)
		else set(kitchen_lights, 0)
		end

		if get(d_smoke_sw) == 1 then
			set(d_smoke_tablo_on, 1)
		else set(d_smoke_tablo_on, 0)
		end
		if get(fasten_sb_sw) == 1 then
			set(fasten_sb_tablo_on, 1)
		else set(fasten_sb_tablo_on, 0)
		end
		if get(exit_lights_sw) == 1 then
			set(exit_lights_tablo, 1)
		elseif get(exit_lights_sw) == -1 then
			set(exit_lights_tablo, 0.33)
		elseif get(exit_lights_sw) == 0 and get(salon_lights) > 0.1 then
			set(exit_lights_tablo, 0.2)
		else set(exit_lights_tablo, 0)
		end
	else set(d_smoke_tablo_on, 0)
		set(fasten_sb_tablo_on, 0)
		set(exit_lights_tablo, 0)
		set(kitchen_lights, 0)
	end

	------------- Transponder -----------------------
	if get(emergency_115_state) == 1 and get(trspr_power_sw) == 1 then
		if get(trspr_mode_sw) == 4 or get(trspr_mode_sw) == 2 then
			set(transponder_mode, 3) -- 2 alt (mode C) = 3
			set(trspr_power_light, get(transponder_light))
		--[[elseif get(trspr_mode_sw) == 0 then
			set(transponder_mode, 1) --stdby = 1
			set(trspr_power_light, get(transponder_light))--]]
		elseif get(trspr_mode_sw) == 5  then -- and get(transponder_mode) ~= 3
			set(transponder_mode, 2) -- on (mode A)= 2 only alt
			set(trspr_power_light, get(transponder_light))
		else set(transponder_mode, 1)
			set(trspr_power_light, get(transponder_light))
		end
		if get(trspr_test_knob) == 1 then
			set(transponder_mode, 4)
			set(trspr_power_light, 1)
		end
		if get(transponder_code) ~= (get(trspr_1000) * 1000) + (get(trspr_100) * 100) + (get(trspr_10) * 10) + get(trspr_1) then
			set(transponder_code, (get(trspr_1000) * 1000) + (get(trspr_100) * 100) + (get(trspr_10) * 10) + get(trspr_1))
		end
	else set(transponder_mode, 0)
		set(trspr_power_light, 0)
	end
-------------------------------------------------

	if get(turn_ind_left_cup) == 0 then
		set(turn_ind_left_sw, 1)
	end
	if get(turn_ind_right_cup) == 0 then
		set(turn_ind_right_sw, 1)
	end


	if get(frame_rate_period) ~= 0 then
		set(seatLH_mv, get(custom_slider_ratio_24))
		set(start_eng_cover_mv, get(custom_slider_ratio_23))
		set(seatRH_mv, get(custom_slider_ratio_20))
				  			---- Volts pilot ind ------------
		if get(electro_emergency_network_flag) == 1 then
			bat_volts = (math.abs(get(battery_volt_actual_volts_1)) + math.abs(get(battery_volt_actual_volts_2))) / 2
			if get(volt_bat_ndl_pil) - bat_volts > 0.5 then
				set(volt_bat_ndl_pil, get(volt_bat_ndl_pil) - 1)
			elseif get(volt_bat_ndl_pil) - bat_volts < -0.5  then
				set(volt_bat_ndl_pil, get(volt_bat_ndl_pil) + 1)
			else set(volt_bat_ndl_pil, bat_volts)
			end
		else 
			if get(volt_bat_ndl_pil) > 0 then
				set(volt_bat_ndl_pil, get(volt_bat_ndl_pil) - 0.5)
			else set(volt_bat_ndl_pil, 0)
			end
		end
	                               --------- Turn ind -------
		if get(pt200c_AG_left_state) == 1  then               --get(electro_emergency_network_flag) == 1
			if get(turn_ind_left_sw) == 1 then
			set(turn_ind_left_ndl, get(turn_rate_roll_deg_pilot))
			else set(turn_ind_left_ndl, 0)
			end
			if get(turn_ind_right_sw) == 1 then
			set(turn_ind_right_ndl, get(turn_rate_roll_deg_copilot))
			else set(turn_ind_right_ndl, 0)
			end
		else set(turn_ind_left_ndl, 0)
			set(turn_ind_right_ndl, 0)
		end
	                               --------- Clock ----------
	    	set(seconds_Clock, get(zulu_time_sec))
	    	set(minutes_Clock, get(zulu_time_sec))
	    	set(hours_Clock, get(zulu_time_sec))
	    	--set(clock_time_set, get(timer_elapsed_time_sec))
	
	    set(mints_Fltimer, sasl.getElapsedSeconds(ClockTimer_FLtimer))
	    set(hours_Fltimer, sasl.getElapsedSeconds(ClockTimer_FLtimer))
	
	    set(seconds_Timer, get(timer_elapsed_time_sec))
	    set(minuts_Timer, get(timer_elapsed_time_sec))
	
	                         ----- FuelFlow ind --------------
		if get(emergency_115_state) == 1 then
			if get(RTSV_10_left_sw) == 1 and get(RTSV_left_test_knob) == 0 then
				if RTSV_LH_timer ~= 0 then	
					if RTSV_LH_temp > get(RTSV_10_LH) then
						set(RTSV_10_LH, get(RTSV_10_LH) + 75)
					else
						set(RTSV_10_LH, RTSV_LH_temp)
						RTSV_LH_timer = 0
					end
				else
					set(RTSV_10_LH, get(RTSV_10_LH) - (get(fuel_flow_kg_sec_LEng) * get(user_fps)))
	           		RTSV_LH_temp = get(RTSV_10_LH)
				end
	           	if get(RTSV_10_LH) < 0 then
	           		set(RTSV_10_LH, 0)
	           	end   	
				--set(fuel_count_needle_LH, get(RTSV_10_LH))
			end
			if get(RTSV_10_left_sw) == 1 and get(RTSV_left_test_knob) == 1 then
				RTSV_LH_timer = RTSV_LH_timer + 0.1
				if get(RTSV_10_LH) > 0 then
					set(RTSV_10_LH, get(RTSV_10_LH) - 75)
				else
					set(RTSV_10_LH, 0)
				end
			end

			if get(RTSV_10_right_sw) == 1 and get(RTSV_right_test_knob) == 0 then
				if RTSV_RH_timer ~= 0 then	
					if RTSV_RH_temp > get(RTSV_10_RH) then
						set(RTSV_10_RH, get(RTSV_10_RH) + 75)
					else
						set(RTSV_10_RH, RTSV_RH_temp)
						RTSV_RH_timer = 0
					end
				else
					set(RTSV_10_RH, get(RTSV_10_RH) - (get(fuel_flow_kg_sec_REng) * get(user_fps)))
	           		RTSV_RH_temp = get(RTSV_10_RH)
				end
	           	if get(RTSV_10_RH) < 0 then
	           		set(RTSV_10_RH, 0)
	           	end   	
			end
			if get(RTSV_10_right_sw) == 1 and get(RTSV_right_test_knob) == 1 then
				RTSV_RH_timer = RTSV_RH_timer + 0.1
				if get(RTSV_10_RH) > 0 then
					set(RTSV_10_RH, get(RTSV_10_RH) - 75)
				else
					set(RTSV_10_RH, 0)
				end
			end
		end
		set(fuel_count_needle_LH, get(RTSV_10_LH))
		set(fuel_count_needle_RH, get(RTSV_10_RH))   	

    	set(FF_th_LEng, get(fuel_flow_kg_sec_LEng) * 3.6)
    	set(FF_th_REng, get(fuel_flow_kg_sec_REng) * 3.6)
	
							----- AoA ind -----
		resAoA = InterpMachAoA.interpolate (get(mach_pilot))
		--set(AoA_Test, resAoA)
		if get(aoa_sw) == 1 and get(emergency_115_state) == 1 then	
			if get(AoA_test_knob) == 0 then
				--set(AoA_tesing_flg, 0)
				if get(nose_vertical_deflection_mtr) == 0 then				
						set(AoA_needle, get(AoA_angle_degrees))
						set(g_limit, get(g_nrml))
					if get(flap1_deploy_ratio) > 0 or get(flap2_deploy_ratio) > 0 and get(mach_pilot) < 0.4 then
						--moveFg = 1
						if get(AoA_limiter) > 8 then --7.99
							set(AoA_limiter, get(AoA_limiter) - 0.01)
						else set(AoA_limiter, 8) 
						end
					else
						if get(AoA_limiter) < resAoA - 0.1 then -- and moveFg == 1
							set(AoA_limiter, get(AoA_limiter) + 0.01) 
						elseif get(AoA_limiter) > resAoA - 0.1 then
							set(AoA_limiter, get(AoA_limiter) - 0.01)
						else
							set(AoA_limiter, resAoA) --moveFg = 0
						end
					end
				else 
					if get(AoA_tesing_flg) == 0 then
						set(AoA_needle, 0)
						set(g_limit, 1)
					end
				end
			end
			if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then	
				if get(AoA_needle) >= get(AoA_limiter) - 0.2 or get(AoA_needle) > 11 then
					set(aoa_alarm_flag, 1)
				else set(aoa_alarm_flag, 0)
				end 
		
				if get(aoa_alarm_flag) == 1 then
					aoa_alarm_timer = aoa_alarm_timer + 1
					if aoa_alarm_timer > 50 then
						aoa_alarm_timer = 0
					end
					if aoa_alarm_timer < 25 then
						set(aoa_alarm_lamp, 1)
					else set(aoa_alarm_lamp, 0)
					end
				else set(aoa_alarm_lamp, 0)  
				end
			else
				set(aoa_alarm_flag, 1)
			end
					---- AoA test -----
			if get(AoA_test_knob) == 1 and get(onground_any) == 1 then
				set(AoA_tesing_flg, 1)
			end
			if get(AoA_tesing_flg) == 1 then
				if get(AoA_needle) < 9 then
					set(AoA_needle, get(AoA_needle) + 0.25)
				else
					set(AoA_needle, 9)
				end
				if get(AoA_limiter) > 6 then
					set(AoA_limiter, get(AoA_limiter) - 0.25)
				else
					set(AoA_limiter, 6)
				end
				if get(g_limit) < 2 then
					set(g_limit, get(g_limit) + 0.15)
				else
					set(g_limit, 2)
				end
			end
			if get(AoA_test_reset_knob) == 1 and get(onground_any) == 1 then
				if get(AoA_needle) > 0 then
					set(AoA_needle, get(AoA_needle) - 0.25)
				else
					set(AoA_needle, 0)
				end
				if get(AoA_limiter) < 11 then
					set(AoA_limiter, get(AoA_limiter) + 0.25)
				else
					set(AoA_limiter, 11)
				end
				if get(g_limit) > 1 then
					set(g_limit, get(g_limit) - 0.15)
				else
					set(g_limit, 1)
				end 
				if get(AoA_tesing_flg) > 0 then
					set(AoA_tesing_flg, get(AoA_tesing_flg) - 0.01)
				else 
					set(AoA_tesing_flg, 0)
				end
			end
		else
			set(g_limit, 0)
			set(AoA_needle, 0)
			set(AoA_limiter, 11)
		end

		-------------- IAS ------------
		set(true_airspeed_pil, get(true_airspeed_kts_pilot) * 1.852)
		set(true_airspeed_copil, get(true_airspeed_kts_copilot) * 1.852)
	
	    ------------ Rad_Alt -----------
	    ra_hgt_pil_meters = get(radio_altimeter_height_ft_pilot) / 3.2808
	    ra_hgt_copil_meters = get(radio_altimeter_height_ft_copilot) / 3.2808
	    if get(pt_1500c_volt) > 35 then
	    	------------- RA on---------
	    	if get(ra_pwr_pil) == 1  then
				if ra_test_flag_pil == 0 then
					if 	ra_timer_pil == 70 then 
						smooth_needle_on_pil()
						set(ra_pwr_blanc, 1)
						ra_on_flag = 0
					else
						ra_on_flag = 1
						if ra_timer_pil < 70 then
							ra_timer_pil = ra_timer_pil + 0.1
						else
							ra_timer_pil = 70
						end
						set(ra_pwr_blanc, 0)
						if ra_timer_pil > 0 and ra_timer_pil < 35 then	
							if get(ra_needle_pil) < 780 then
								if get(ra_needle_pil) < 100 then
									set(ra_needle_pil, get(ra_needle_pil) + 2.5)
								else set(ra_needle_pil, get(ra_needle_pil) + 10)
								end
							else
								set(ra_needle_pil, 780)
							end
						elseif ra_timer_pil > 55 and ra_timer_pil < 70 then
							smooth_needle_off_pil()
						end
					end
				end
			else
	    		smooth_needle_off_pil()
	    		set(ra_pwr_blanc, 0)
	    		ra_timer_pil = 0
	    	end	

	    	if get(ra_pwr_copil) == 1  then
				if ra_test_flag_copil == 0 then
					if 	ra_timer_COpil == 70 then 
						smooth_needle_on_copil()
						set(ra_pwr_blanc_copil, 1)
						ra_on_flag_COpil = 0
					else
						ra_on_flag_COpil = 1
						if ra_timer_COpil < 70 then
							ra_timer_COpil = ra_timer_COpil + 0.1
						else
							ra_timer_COpil = 70
						end
						set(ra_pwr_blanc_copil, 0)
						if ra_timer_COpil > 0 and ra_timer_COpil < 35 then	
							if get(ra_needle_copil) < 780 then
								if get(ra_needle_copil) < 100 then
									set(ra_needle_copil, get(ra_needle_copil) + 2.5)
								else set(ra_needle_copil, get(ra_needle_copil) + 10)
								end
							else
								set(ra_needle_copil, 780)
							end
						elseif ra_timer_COpil > 55 and ra_timer_COpil < 70 then
							smooth_needle_off_copil()
						end
					end
				end
			else
	    		smooth_needle_off_copil()
	    		set(ra_pwr_blanc_copil, 0)
	    		ra_timer_COpil = 0
	    	end

	    	--[[sasl.logInfo("ra_timer_pil : ".. ra_timer_pil)
	    	sasl.logInfo("ra_test_flag_pil : ".. ra_test_flag_pil)--]]
	    	--------- test -------
	    	if get(ra_pwr_pil) == 1 and ra_hgt_pil_meters < 0.75 then -- ra_test_knob_pil
		    	if ra_on_flag == 0 then
		    		if get(ra_bug_pilot) > get(ra_needle_pil) and bug_flag_pilot == 0 then
		    			set(desc_hight_lmp, 0)
		    		elseif get(ra_bug_pilot) > get(ra_needle_pil) and bug_flag_pilot == 1 then
		    			set(desc_hight_lmp, 1)
		    		elseif get(ra_bug_pilot) == 0 and get(ra_needle_pil) < 0.75 and bug_flag_pilot == 1 then
		    			bug_flag_pilot = 0
		    			set(desc_hight_lmp, 0)
		    		elseif get(ra_bug_pilot) == 0 and get(ra_needle_pil) < 0.75 and bug_flag_pilot == 0 then
		    			set(desc_hight_lmp, 0)
		    		end
		    	end
	    	else
	    		set(radio_altimeter_bug_ft_pilot, get(ra_bug_pilot) / 0.3048)
	    	end

	    	if get(ra_pwr_copil) == 1 and ra_hgt_copil_meters < 0.75 then --
		    	if ra_on_flag_COpil == 0 then	
		    		if get(ra_bug_copilot) > get(ra_needle_copil) and bug_flag_COpilot == 0 then
		    			set(desc_hight_lmp_cp, 0)
		    		elseif get(ra_bug_copilot) > get(ra_needle_copil) and bug_flag_COpilot == 1 then
		    			set(desc_hight_lmp_cp, 1)
		    		elseif get(ra_bug_copilot) == 0 and get(ra_needle_copil) < 0.75 and bug_flag_COpilot == 1 then
		    			bug_flag_COpilot = 0
		    			set(desc_hight_lmp_cp, 0)
		    		elseif get(ra_bug_copilot) == 0 and get(ra_needle_copil) < 0.75 and bug_flag_COpilot == 0 then
		    			set(desc_hight_lmp_cp, 0)
		    		end
		    	end
	    	else
	    		set(radio_altimeter_bug_ft_copilot, get(ra_bug_copilot) / 0.3048)
	    	end
	    	--sasl.logInfo("bug_flag_COpilot : ".. bug_flag_COpilot)
	           ------------- RA work -------------------
	        if  ra_test_flag_pil == 0 and ra_on_flag == 0 then
	        	if get(ra_pwr_pil) == 1  then
	        		if ra_hgt_pil_meters < 780 then
	        			smooth_needle_on_pil()
	        			set(ra_pwr_blanc, 1)
	        		else
	        			set(ra_needle_pil, 780)
	        			set(ra_pwr_blanc, 0)
	        		end
	        	else
	        		smooth_needle_off_pil()
	        		set(ra_pwr_blanc, 0)
	        	end
	        end 

	        if  ra_test_flag_copil == 0 and ra_on_flag_COpil == 0 then
	        	if get(ra_pwr_copil) == 1 then
	        		if ra_hgt_copil_meters < 780 then
	        			smooth_needle_on_copil()
	        			set(ra_pwr_blanc_copil, 1)
	        		else
	        			set(ra_needle_copil, 780)
	        			set(ra_pwr_blanc_copil, 0)
	        		end
	        	else
	        		smooth_needle_off_copil()
	        		set(ra_pwr_blanc_copil, 0)
	        	end
	        end
	    else 
	    	smooth_needle_off_pil()
	    	set(ra_pwr_blanc, 0) 
	    	set(ra_pwr_blanc_copil, 0)
	    end

	    ------------ Reverses -----------------
	    if get(onground_any) == 0 then
	    	set(left_revers_inop, 6) set(right_revers_inop, 6)
	    else set(left_revers_inop, 0) set(right_revers_inop, 0)
	    end
	
	    ---------- Fuel/oil pressure/temp ------------
	    if get(pt_1500c_volt) > -1 then
	    	ff_fp_interpol = createLinearInterpolator({0, 0.28003, 1.68864}, {0, 17, 63})
	    	fuel_press_lh = interpolateLinear (ff_fp_interpol, get(ENGN_FF_LH))
	    	set(fuel_pressure_lh, fuel_press_lh)
	    	fuel_press_rh = interpolateLinear (ff_fp_interpol, get(ENGN_FF_RH))
	    	set(fuel_pressure_rh, fuel_press_rh)
	    else set(fuel_pressure_lh, 0) set(fuel_pressure_rh, 0)
	    end
	
	    if get(oil_tmp_lh) < 70 then
	   	 	oil_tmp_cf_interpol = createLinearInterpolator({-60, 60}, {0, 0.02})
	    	oil_tmp_cf = interpolateLinear(oil_tmp_cf_interpol, get(temperature_ambient_c))
	    	oil_tmp_cf_interpol_2 = createLinearInterpolator({0, 100}, {0, 0.5})
	    	oil_tmp_cf_2 = interpolateLinear(oil_tmp_cf_interpol_2, get(ENGN_LH_speed))
	    	if get(oil_tmp_lh) < 70 and get(oil_tmp_lh) < 40 then
	    		oil_tmp_cf_full = (oil_tmp_cf_2 + oil_tmp_cf ) / math.abs(get(oil_tmp_lh))
	    		set(oil_tmp_lh, get(oil_tmp_lh) + oil_tmp_cf_full)
	    	elseif get(oil_tmp_lh) < 70 and get(oil_tmp_lh) > 40 then
	    		oil_tmp_cf_full = (oil_tmp_cf_2 + oil_tmp_cf ) / math.abs(get(oil_tmp_lh) * 3)
	    		set(oil_tmp_lh, get(oil_tmp_lh) + oil_tmp_cf_full)
	    	end 
		else set(oil_tmp_lh, 70)
	    end
	    if get(electro_emergency_network_flag) == 1 then
	    	if get(oil_tmp_rh) < 70 then
	   		 	--[[oil_tmp_cf_interpol = createLinearInterpolator({-60, 60}, {0, 0.02})
	    		oil_tmp_cf = interpolateLinear(oil_tmp_cf_interpol, get(temperature_ambient_c))--]]
	    		oil_tmp_cf_interpol_2_rh = createLinearInterpolator({0, 100}, {0, 0.5})
	    		oil_tmp_cf_2_rh = interpolateLinear(oil_tmp_cf_interpol_2_rh, get(ENGN_RH_speed))
	    		if get(oil_tmp_rh) < 70 and get(oil_tmp_rh) < 40 then
	    			oil_tmp_cf_full_rh = (oil_tmp_cf_2_rh + oil_tmp_cf ) / math.abs(get(oil_tmp_rh))
	    			set(oil_tmp_rh, get(oil_tmp_rh) + oil_tmp_cf_full_rh)
	    		elseif get(oil_tmp_rh) < 70 and get(oil_tmp_rh) > 40 then
	    			oil_tmp_cf_full_rh = (oil_tmp_cf_2_rh + oil_tmp_cf ) / math.abs(get(oil_tmp_rh) * 3)
	    			set(oil_tmp_rh, get(oil_tmp_rh) + oil_tmp_cf_full_rh)
	    		end 
			else set(oil_tmp_rh, 70)
	    	end
	    end
	
	    if get(pt_1500c_volt) > -1 then
	    	engspd_oilprs_interpol = createLinearInterpolator({0, 61.889, 99.4700}, {0, 2.6, 4.5})
	    	oil_pressure_lh = interpolateLinear(engspd_oilprs_interpol, get(ENGN_LH_speed))
	    	set(oil_prs_lh, oil_pressure_lh)
	    	oil_pressure_rh = interpolateLinear(engspd_oilprs_interpol, get(ENGN_RH_speed))
	    	set(oil_prs_rh, oil_pressure_rh)
	    else set(oil_prs_lh, 0) set(oil_prs_rh, 0)
	    end
	    --------- DIM_fuel_press ---------
	    if get(pt_1500c_volt) > 35 then
	    	set(fuel_lowprs_lh, get(left_fuel_pressure_psi) * 0.07030696)
	    	--[[if get(firewall_closed_left) == 0 and 
	    		(get(engn_fuel_pump_2_6_LH) == 1 or get(engn_fuel_pump_1_5_LH) == 1) then

	    		--set(fuel_lowprs_lh, 4.111111)
	    		set(fuel_lowprs_lh, get(left_fuel_pressure_psi) * 0.07030696)

		    elseif (get(engn_fuel_pump_2_6_LH) == 1 or get(engn_fuel_pump_1_5_LH) == 1) and 
		    	get(APU_main_sw) == 1 and get(firewall_closed_left) == 1 then

		 		if get(fuel_lowprs_lh) < 2.3 then
		    		set(fuel_lowprs_lh, get(fuel_lowprs_lh) + 0.05)
		    	else
		    		set(fuel_lowprs_lh, 2.3)
		    	end

		    else
		    	if get(fuel_lowprs_lh) > 0 then
		    		set(fuel_lowprs_lh, get(fuel_lowprs_lh) - 0.05)
		    	else
		    		set(fuel_lowprs_lh, 0)
		    	end
		    end--]]
	    	--[[fuel_lowprs_cf_interpol_lh = createLinearInterpolator({0, 0.1, 100}, {0, 1.8, 2.9})
	    	fuel_lowprs_cf_lh = interpolateLinear(fuel_lowprs_cf_interpol_lh, get(ENGN_LH_speed))
	    	set(fuel_lowprs_lh, fuel_lowprs_cf_lh)
		
	    	fuel_lowprs_cf_interpol_rh = createLinearInterpolator({0, 0.1, 100}, {0, 1.8, 2.9})
	    	fuel_lowprs_cf_rh = interpolateLinear(fuel_lowprs_cf_interpol_rh, get(ENGN_RH_speed))
	    	set(fuel_lowprs_rh, fuel_lowprs_cf_rh)--]]
	    	set(fuel_lowprs_rh, get(right_fuel_pressure_psi) * 0.07030696)
	    else set(fuel_lowprs_lh, 0) set(fuel_lowprs_rh, 0)
	    end
	
	    --------------- tC air ------------
	    set(outside_air_tmp, get(outside_air_temp_degc))
	
	    if get(outside_air_temp_degc) < -60 then
	    	set(outside_air_tmp, -60)
	    elseif get(outside_air_temp_degc) > 150 then
	    	set(outside_air_tmp, 150)
	    end
	
	--------------- GPS --------------------
	    	if get(gps_azs) == 1 and get(gps_on_of) == 1 then
	    		set(gps_power, 1)
	    	else set(gps_power, 0)
	    	end
	end 
end

function onAirportLoaded()
	set(transponder_code, 0000)
	if get(startup_running) == 1 then
		set(ra_pwr_pil, 1) set(ra_pwr_copil, 1)
		set(aoa_sw, 1)
		set(turn_ind_left_cup, 0) set(turn_ind_left_sw, 1)
		set(turn_ind_right_cup, 0) set(turn_ind_right_sw, 1)
		set(RTSV_10_left_sw, 1)
		set(RTSV_10_right_sw, 1)
		set(MSRP_sw, 1)
		set(fasten_sb_sw, 1)
		set(d_smoke_sw, 1)
		set(ailstopper, 1)
		set(booster_sw, 1)
	else set(ra_pwr_pil, 0) set(ra_pwr_copil, 0)
		set(aoa_sw, 0)
		set(turn_ind_left_cup, 1) set(turn_ind_left_sw,0)
		set(turn_ind_right_cup, 1) set(turn_ind_right_sw, 0)
		set(RTSV_10_left_sw, 0)
		set(RTSV_10_right_sw, 0)
		set(MSRP_sw, 0)
		set(fasten_sb_sw, 0)
		set(d_smoke_sw, 0)
		set(booster_cup, 1)
		if get(custom_slider_ratio_19) == 0 then
			commandOnce(slider_19)
		end
	end
end
 