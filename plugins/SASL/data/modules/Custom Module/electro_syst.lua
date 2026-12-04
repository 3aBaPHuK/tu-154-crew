                       -------------------- MISС -----------------------
dr_f_arr_get("left_fuel_pressure_psi", "sim/cockpit2/engine/indicators/fuel_pressure_psi", 1)
dr_f_arr_get("right_fuel_pressure_psi", "sim/cockpit2/engine/indicators/fuel_pressure_psi", 2)
Cdr_i("engn_fuel_pump_2_6_LH", "cust/t134/fuel_system/engn_fuel_pump_2_6_LH")
dr_i("onground_any", "sim/flightmodel/failures/onground_any")
Cdr_i("APD_APU_left", "cust/t134/engine_sys/APD_APU_left")
dr_f("frame_rate_period", "sim/time/framerate_period")
--[[dr_f_arr_get("ENGN_LH_speed", "sim/flightmodel/engine/ENGN_N2_", 1)
dr_f_arr_get("ENGN_RH_speed", "sim/flightmodel/engine/ENGN_N2_", 2)--]]  -- in main.lua
dr_i("beacon_on", "sim/cockpit2/switches/beacon_on")
Cdr_i("beacon_on_sw_anim", "cust/t134/electro/beacon_on_sw_anim")
Cdr_i("agd_cup", "cust/t134/electro/agd_cup")
Cdr_i("agd_sw", "cust/t134/electro/agd_sw")
Cdr_i("ag_left_cup", "cust/t134/electro/ag_left_cup")
Cdr_i("ag_left_sw", "cust/t134/electro/ag_left_sw")
Cdr_i("ag_right_sw", "cust/t134/electro/ag_right_sw")
Cdr_i("ag_right_cup", "cust/t134/electro/ag_right_cup")
Cdr_i("turn_ind_left_sw", "cust/t134/instruments/turn_ind_left_sw")
dr_i("startup_running", "sim/operation/prefs/startup_running")
dr_i("view_is_external", "sim/graphics/view/view_is_external")
------------------------------------------------------------------------
Cdr_i("electro_onboard_flag", "cust/t134/electro/electro_onboard_flag")
Cdr_i("electro_main_network_flag", "cust/t134/electro/electro_main_network_flag")
Cdr_i("electro_emergency_network_flag", "cust/t134/electro/electro_emergency_network_flag")

Cdr_i("voltmetr_num", "cust/t134/electro/voltmetr_num")
Cdref("voltmetr_ndl", "cust/t134/electro/voltmetr_ndl")
--dr_i("dc_voltmeter_selection", "sim/cockpit2/electrical/dc_voltmeter_selection")
dr_f_arr_get("gen_bus_volts", "sim/cockpit2/electrical/bus_volts", 2)             
dr_f_arr_get("batt_bus_volts", "sim/cockpit2/electrical/bus_volts", 1)
dr_f_arr_get("bus_1_load_amps", "sim/cockpit2/electrical/bus_load_amps", 1)
dr_f_arr_get("bus_2_load_amps", "sim/cockpit2/electrical/bus_load_amps", 2) 
dr_f_arr_get("add_bus_1_load_amps", "sim/cockpit2/electrical/plugin_bus_load_amps", 1)
dr_f_arr_get("add_bus_2_load_amps", "sim/cockpit2/electrical/plugin_bus_load_amps", 2)
     ---------------- pt_1500c pt_200c ---------------------
Cdref("pt_200c_volt", "cust/t134/electro/pt_200c_volt")
Cdref("pt_1500c_volt", "cust/t134/electro/pt_1500c_volt")
Cdr_i("pt_1500c_sw", "cust/t134/electro/pt_1500c_sw")
Cdref("pt_200c_left", "cust/t134/electro/pt_200c_left")
Cdr_i("double_power_36_lamp", "cust/t134/electro/double_power_36_lamp")
Cdr_i("reserve_power_AGD_lamp", "cust/t134/electro/reserve_power_AGD_lamp")
Cdr_i("reserve_power_AG_left_lamp", "cust/t134/electro/reserve_power_AG_left_lamp")
Cdr_i("pt200c_AGD_state", "cust/t134/electro/pt200c_AGD_state")
Cdr_i("pt200c_AG_left_state", "cust/t134/electro/pt200c_AG_left_state")
Cdr_i("pt1500c_reserve_on_lamp", "cust/t134/electro/pt1500c_reserve_on_lamp")
Cdr_i("pt_voltmetr_select", "cust/t134/electro/pt_voltmetr_select")
Cdref("pt_voltmetr_ndl", "cust/t134/electro/pt_voltmetr_ndl")

--Cdr_i("pt_1500c__sound_handl", "cust/t134/electro/pt_1500c__sound_handl")
        ------------ batterys -----------
dr_i_arr_get("battery_on_1", "sim/cockpit2/electrical/battery_on", 1)
dr_i_arr_get("battery_on_2", "sim/cockpit2/electrical/battery_on", 2)
dr_f_arr_get("battery_1_amps", "sim/cockpit2/electrical/battery_amps", 1)
dr_f_arr_get("battery_2_amps", "sim/cockpit2/electrical/battery_amps", 2)
dr_f_arr_get("battery_volt_actual_volts_1", "sim/cockpit2/electrical/battery_voltage_actual_volts", 1)
dr_f_arr_get("battery_volt_actual_volts_2", "sim/cockpit2/electrical/battery_voltage_actual_volts", 2)

Cdr_i("brake_gs_pupm_ON", "cust/t134/hydraulic/brake_gs_pupm_ON")
Cdr_i("brake_gs_pump_amps", "cust/t134/electro/brake_gs_pump_amps")
Cdr_i("battery_cup_1", "cust/t134/electro/battery_cup_1")
Cdr_i("battery_cup_2", "cust/t134/electro/battery_cup_2")    --
Cdr_i("battery_on_bus_knob", "cust/t134/electro/battery_on_bus_knob")

Cdr_i("adf_1_pwr", "cust/t134/instruments/adf_1_pwr") -- AZS
Cdr_i("adf_2_pwr", "cust/t134/instruments/adf_2_pwr")
dr_i("cross_tie", "sim/cockpit2/electrical/cross_tie") -- Switch to connect the two busses together
Cdr_i("cross_tie_lamp", "cust/t134/electro/cross_tie_lamp")
----------------- Gen -------------------
Cdr_i("generator_1_lamp", "cust/t134/electro/generator_1_lamp")
Cdr_i("generator_2_lamp", "cust/t134/electro/generator_2_lamp")
Cdr_i("generator_3_lamp", "cust/t134/electro/generator_3_lamp")
Cdr_i("generator_4_lamp", "cust/t134/electro/generator_4_lamp")
--[[dr_f_arr_get("generator_1_amps_acf", "sim/cockpit2/electrical/generator_amps", 1)
dr_f_arr_get("generator_2_amps_acf", "sim/cockpit2/electrical/generator_amps", 2)--]]
Cdref("generator_1_amps", "cust/t134/electro/generator_1_amps")
Cdref("generator_2_amps", "cust/t134/electro/generator_2_amps")
Cdref("generator_3_amps", "cust/t134/electro/generator_3_amps")
Cdref("generator_4_amps", "cust/t134/electro/generator_4_amps")
--dr_f_arr_get("generator_3_amps", "sim/cockpit2/electrical/generator_amps", 3)
--dr_f_arr_get("generator_4_amps", "sim/cockpit2/electrical/generator_amps", 4)
Cdref("generetor_volt_1", "cust/t134/electro/generetor_volt_1")
Cdref("generetor_volt_2", "cust/t134/electro/generetor_volt_2")
Cdref("generetor_volt_3", "cust/t134/electro/generetor_volt_3")
Cdref("generetor_volt_4", "cust/t134/electro/generetor_volt_4")
Cdr_i("generator_on_1", "cust/t134/electro/generator_on_1")
Cdr_i("generator_on_2", "cust/t134/electro/generator_on_2")
Cdr_i("generator_on_3", "cust/t134/electro/generator_on_3")
Cdr_i("generator_on_4", "cust/t134/electro/generator_on_4")

--[[dr_i_arr_get("generator_off_1", "sim/cockpit2/annunciators/generator_off", 1)
dr_i_arr_get("generator_off_2", "sim/cockpit2/annunciators/generator_off", 2)
dr_i_arr_get("generator_off_3", "sim/cockpit2/annunciators/generator_off", 3)
dr_i_arr_get("generator_off_4", "sim/cockpit2/annunciators/generator_off", 4)--]]

dr_i_arr_get("generator_on_1_acf", "sim/cockpit2/electrical/generator_on", 1)
dr_i_arr_get("generator_on_2_acf", "sim/cockpit2/electrical/generator_on", 2)
dr_i_arr_get("generator_on_3_acf", "sim/cockpit2/electrical/generator_on", 3)
dr_i_arr_get("generator_on_4_acf", "sim/cockpit2/electrical/generator_on", 4)

----------------- APU/GPU ------------------------
Cdref("APU_temp_set", "cust/t134/electro/APU_temp_set")
Cdref("APU_temp_ndl", "cust/t134/electro/APU_temp_ndl")
dr_f("APU_EGT_c", "sim/cockpit2/electrical/APU_EGT_c")
dr_f("gpu_amps", "sim/cockpit/electrical/gpu_amps")
dr_i("gpu_on", "sim/cockpit/electrical/gpu_on")
dr_f("APU_generator_amps", "sim/cockpit2/electrical/APU_generator_amps")
Cdref("apu_gen_amps_ndl", "cust/t134/electro/apu_gen_amps_ndl")
Cdr_i("apu_gpu_sw", "cust/t134/electro/apu_gpu_sw")
Cdref("APU_N1", "cust/t134/electro/APU_N1")
dr_f("APU_N1_percent", "sim/cockpit2/electrical/APU_N1_percent")
dr_i("APU_generator_on", "sim/cockpit2/electrical/APU_generator_on")
Cdr_i("APU_main_sw", "cust/t134/electro/APU_main_sw")
Cdr_i("APU_main_sw_cup", "cust/t134/electro/APU_main_sw_cup")
Cdr_i("APU_startup_coolspool", "cust/t134/electro/APU_startup_coolspool")
Cdr_i("APU_bleed_air_sw", "cust/t134/electro/APU_bleed_air_sw")
dr_i("apu_bleed", "sim/cockpit2/bleedair/actuators/apu_bleed")   -- APU bleed air valve, close or open. APU must be running at 100%N1 to provide bleed air
Cdr_i("APU_start_knob_anim", "cust/t134/electro/APU_start_knob_anim")
Cdr_i("APU_stop_knob_anim", "cust/t134/electro/APU_stop_knob_anim")
dr_i("APU_starter_switch", "sim/cockpit2/electrical/APU_starter_switch") --APU power switch, 0 is off, 1 is on, 2 is starter-up!
Cdref("APU_bleed_air_press", "cust/t134/electro/APU_bleed_air_press")
Cdref("APU_bleed_air_consumers", "cust/t134/electro/APU_bleed_air_consumers")
Cdref("APU_bleed_air_SARD_air", "cust/t134/electro/APU_bleed_air_SARD_air")
Cdr_i("APU_start_ready", "cust/t134/electro/APU_start_ready")
Cdref("APU_top_door_open", "cust/t134/electro/APU_top_door_open")
Cdref("APU_top_door_anim", "cust/t134/electro/APU_top_door_anim")
dr_f("acf_APU_spoolup_time", "sim/aircraft/engine/acf_APU_spoolup_time")
Cdr_i("APU_temp_high_tab", "cust/t134/instruments/APU_temp_high_tab")
dr_i("bleed_air_mode", "sim/cockpit2/pressurization/actuators/bleed_air_mode")
Cdref("air_consumption", "cust/t134/instruments/air_consumption")
Cdr_i("lamp_control_MP_knob", "cust/t134/electro/lamp_control_MP_knob")
----------- PO-4500 PO-500 115V ---------------
Cdr_i("emergency_115_state", "cust/t134/electro/emergency_115_state")
Cdref("po_4500_main_power", "cust/t134/electro/po_4500_main_power")
Cdref("po_4500_standby_power", "cust/t134/electro/po_4500_standby_power")
Cdr_i("po_4500_sw_anim", "cust/t134/electro/po_4500_sw_anim")
Cdr_i("po_4500_standby_lamp", "cust/t134/electro/po_4500_standby_lamp")
Cdr_i("po_4500_off_lamp", "cust/t134/electro/po_4500_off_lamp")
Cdref("po_500_power", "cust/t134/electro/po_500_power")
Cdr_i("po_500_sw_anim", "cust/t134/electro/po_500_sw_anim")
Cdr_i("po_500_LH_sw_anim", "cust/t134/electro/po_500_LH_sw_anim")
Cdr_i("po_500_lamp", "cust/t134/electro/po_500_lamp")
Cdr_i("po_4500_standby_power_on_sw", "cust/t134/electro/po_4500_standby_power_on_sw")
Cdref("po_4500_voltmetr_ndl", "cust/t134/electro/po_4500_voltmetr_ndl")
Cdr_i("po_4500_volt_sw_knob", "cust/t134/electro/po_4500_volt_sw_knob")
Cdref("ampregulator_1_sw", "cust/t134/electro/ampregulator_1_sw")
Cdref("ampregulator_2_sw", "cust/t134/electro/ampregulator_2_sw")
Cdref("ampregulator_3_sw", "cust/t134/electro/ampregulator_3_sw")
Cdref("ampregulator_4_sw", "cust/t134/electro/ampregulator_4_sw")
--Cdref("amp_reg_1", "cust/t134/electro/amp_reg_1", math.random(1,13))
--Cdref("amp_reg_2", "cust/t134/electro/amp_reg_2", math.random(1,15))
--Cdref("amp_reg_3", "cust/t134/electro/amp_reg_3", math.random(1,12))
--Cdref("amp_reg_4", "cust/t134/electro/amp_reg_4", math.random(1,9))
amp_reg_1 = createGlobalPropertyf("cust/t134/electro/amp_reg_1", math.random(-13,13))
amp_reg_2 = createGlobalPropertyf("cust/t134/electro/amp_reg_2", math.random(-12,12))
amp_reg_3 = createGlobalPropertyf("cust/t134/electro/amp_reg_3", math.random(-15,15))
amp_reg_4 = createGlobalPropertyf("cust/t134/electro/amp_reg_4", math.random(-11,11))

Cdr_i("po_500_pilot_cover", "cust/t134/electro/po_500_pilot_cover")

Cdr_i("caution_but_flg", "cust/t134/instruments/caution_but_flg") -- Cauton lamp flag mdl pnl

dr_i("avionics_on", "sim/cockpit/electrical/avionics_on")
--------------------------MISC------------------------------------
Cdr_i("lamp_check_knob", "cust134/lights/lamp_check_knob")
Cdr_i("lamp_check_knob_RH", "cust134/lights/lamp_check_knob_RH")

Cdr_i("left_engn_chips_inoil_lmp", "cust/t134/engine_sys/left_engn_chips_inoil_lmp")
Cdr_i("right_engn_chips_inoil_lmp", "cust/t134/engine_sys/right_engn_chips_inoil_lmp")

Cdr_i("domestic_bus_sw", "cust/t134/electro/domestic_bus_sw")
Cdr_i("pt200c_agd", "cust/t134/electro/pt200c_agd")
Cdr_i("pt200c_agleft", "cust/t134/electro/pt200c_agleft")

dr_i("gps2_power", "sim/cockpit2/radios/actuators/gps2_power")

-- tcas_on = globalPropertyi("cust/t134/tcas/tcas_on")

-- var_on_1 = createGlobalPropertyi("cust/t134/tcas/tcas_1_sw")
-- var_on_2 = createGlobalPropertyi("cust/t134/tcas/tcas_2_sw")
-- vsi_brt = createGlobalPropertyf("cust/t134/tcas/vsi_brt")

local n1_add_const = 0
local apu_start_fl = 0
local cft_APU_EGT = 0
local overheat_APU = 0

local pt1500c_amps = 0
local pt_200c_amps = 0
local pt_200c_amps_base = 0
local pt_200c_left_amps = 0
local pt_200c_left_amps_base = 0
local bat_amps_both = 0
local gen_state_flag = 0
local gen_1_on_state = 0
local gen_2_on_state = 0
local gen_3_on_state = 0
local gen_4_on_state = 0
local gen_amps_cft = 0

local po_500_amp = 0
local po_4500_main_amp = 0
local galley_pwr_amp = 0
local po_4500_standby_amp = 0
local becon_load_amps = 0
local agd_amps = 0
local pp_75_left_amps = 0
local pp_75_right_amps = 0
local domestic_bus_amps = 0

local akk_bus_st = 0

local start_up_plane_stat = get(startup_running)

tumbler = sasl.al.loadSample ("sounds/tumbler.wav")

sasl.createCommand("SCS/t134/commands/amp_regulator_1_up", "APU bleed air close")
amp_regulator_1_up = sasl.findCommand("SCS/t134/commands/amp_regulator_1_up")
function ampup(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(ampregulator_1_sw, get(ampregulator_1_sw) + 0.5)
		set(amp_reg_1, get(amp_reg_1) + 2.5)
	end
end
sasl.registerCommandHandler(amp_regulator_1_up, 1, ampup)


sasl.createCommand("SCS/t134/commands/amp_regulator_1_dn", "AMP regulator 1 Down")
amp_regulator_1_dn = sasl.findCommand("SCS/t134/commands/amp_regulator_1_dn")
function amp_reg_1_dn(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(ampregulator_1_sw,get(ampregulator_1_sw) -0.5)
		set(amp_reg_1, get(amp_reg_1)-2.5)
	end 
end
sasl.registerCommandHandler(amp_regulator_1_dn, 1, amp_reg_1_dn)

sasl.createCommand("SCS/t134/commands/amp_regulator_2_up", "APU bleed air close")
amp_regulator_2_up = sasl.findCommand("SCS/t134/commands/amp_regulator_2_up")
function ampup(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(ampregulator_2_sw, get(ampregulator_2_sw) + 0.5)
		set(amp_reg_2, get(amp_reg_2) + 2.5)
	end
end
sasl.registerCommandHandler(amp_regulator_2_up, 1, ampup)


sasl.createCommand("SCS/t134/commands/amp_regulator_2_dn", "AMP regulator 2 Down")
amp_regulator_2_dn = sasl.findCommand("SCS/t134/commands/amp_regulator_2_dn")
function amp_reg_2_dn(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(ampregulator_2_sw,get(ampregulator_2_sw) -0.5)
		set(amp_reg_2, get(amp_reg_2)-2.5)
	end 
end
sasl.registerCommandHandler(amp_regulator_2_dn, 1, amp_reg_2_dn)

sasl.createCommand("SCS/t134/commands/amp_regulator_3_up", "APU bleed air close")
amp_regulator_3_up = sasl.findCommand("SCS/t134/commands/amp_regulator_3_up")
function ampup(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(ampregulator_3_sw, get(ampregulator_3_sw) + 0.5)
		set(amp_reg_3, get(amp_reg_3) + 2.5)
	end
end
sasl.registerCommandHandler(amp_regulator_3_up, 1, ampup)


sasl.createCommand("SCS/t134/commands/amp_regulator_3_dn", "AMP regulator 3 Down")
amp_regulator_3_dn = sasl.findCommand("SCS/t134/commands/amp_regulator_3_dn")
function amp_reg_3_dn(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(ampregulator_3_sw,get(ampregulator_3_sw) -0.5)
		set(amp_reg_3, get(amp_reg_3)-2.5)
	end 
end
sasl.registerCommandHandler(amp_regulator_3_dn, 1, amp_reg_3_dn)

sasl.createCommand("SCS/t134/commands/amp_regulator_4_up", "APU bleed air close")
amp_regulator_4_up = sasl.findCommand("SCS/t134/commands/amp_regulator_4_up")
function ampup(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(ampregulator_4_sw, get(ampregulator_4_sw) + 0.5)
		set(amp_reg_4, get(amp_reg_4) + 2.5)
	end
end
sasl.registerCommandHandler(amp_regulator_4_up, 1, ampup)


sasl.createCommand("SCS/t134/commands/amp_regulator_4_dn", "AMP regulator 4 Down")
amp_regulator_4_dn = sasl.findCommand("SCS/t134/commands/amp_regulator_4_dn")
function amp_reg_4_dn(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(ampregulator_4_sw,get(ampregulator_4_sw) -0.5)
		set(amp_reg_4, get(amp_reg_4)-2.5)
	end 
end
sasl.registerCommandHandler(amp_regulator_4_dn, 1, amp_reg_4_dn)

sasl.createCommand("SCS/t134/commands/APU_bleed_air_on", "APU bleed air open")
APU_bleed_air_on = sasl.findCommand("SCS/t134/commands/APU_bleed_air_on")
function APU_bldair_on(phase)
	if phase == SASL_COMMAND_BEGIN then
		if get(APU_bleed_air_sw) == 0 then
			set(APU_bleed_air_sw, 1)
		elseif get(APU_bleed_air_sw) == -1 then
		 	set(APU_bleed_air_sw, 0)
		end 
	end
	--[[if phase == SASL_COMMAND_END then
		set(apu_bleed, get(APU_bleed_air_sw))
	end--]] 
	return 1 
end
sasl.registerCommandHandler(APU_bleed_air_on, 1, APU_bldair_on)

sasl.createCommand("SCS/t134/commands/APU_bleed_air_off", "APU bleed air close")
APU_bleed_air_off = sasl.findCommand("SCS/t134/commands/APU_bleed_air_off")
function APU_bldair_off(phase)
	if phase == SASL_COMMAND_BEGIN then
		--set(apu_bleed, 0)
	end
	if phase == SASL_COMMAND_CONTINUE then
		if get(APU_bleed_air_sw) == 1 then
			set(APU_bleed_air_sw, 0)
		end
		if get(APU_bleed_air_press) > 0 then
			set(APU_bleed_air_press, get(APU_bleed_air_press) - 3.5)
		else set(APU_bleed_air_press, 0)
			if get(air_consumption) > 0 then
				set(bleed_air_mode, 2)
			else set(bleed_air_mode, 0)
			end
		end 

		if get(APU_bleed_air_SARD_air) > 0 then
			set(APU_bleed_air_SARD_air, get(APU_bleed_air_SARD_air) - 3.5)
		else set(APU_bleed_air_SARD_air, 0)
		end

	end
	if phase == SASL_COMMAND_END then
		set(APU_bleed_air_sw, 0)
		if get(APU_bleed_air_press) > 0 then
			set(bleed_air_mode, 0)
		--[[else
			set(bleed_air_mode, 0)--]]
		end
	end 
	return 1 
end
sasl.registerCommandHandler(APU_bleed_air_off, 1, APU_bldair_off)

sasl.createCommand("SCS/t134/commands/APU_start", "APU starter on")
APU_start = sasl.findCommand("SCS/t134/commands/APU_start")
function APU_starter_on(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(APU_start_knob_anim, 1)
	end
	if phase == SASL_COMMAND_CONTINUE then
		if get(APU_start_ready) == 1 and get(APU_startup_coolspool) == 1 and get(APU_N1_percent) < 1 then --and get(left_fuel_pressure_psi) > 24 
		  
			set(APU_starter_switch, 2)
		end
	end
	if phase == SASL_COMMAND_END then
		set(APU_start_knob_anim, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(APU_start, 1, APU_starter_on)

sasl.createCommand("SCS/t134/commands/APU_stop", "APU starter off")
APU_stop = sasl.findCommand("SCS/t134/commands/APU_stop")
function APU_starter_off(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(APU_stop_knob_anim, 1)
	end
	if phase == SASL_COMMAND_CONTINUE then
			set(APU_starter_switch, 0)
	end
	if phase == SASL_COMMAND_END then
		set(APU_stop_knob_anim, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(APU_stop, 1, APU_starter_off)



function update()

if get(po_500_pilot_cover) == 0 then
set(po_500_sw_anim, 0)
end


	if get(APU_bleed_air_sw) == 0 then
		set(APU_bleed_air_press, 0)
		set(APU_bleed_air_SARD_air, 0)
	end
	----------- po500 anim -----------
	if get(po_500_pilot_cover) == 0 then
		set(po_500_LH_sw_anim, 0)
	end
	-------------------------- 36V ---------------------------
			             ---------- power state ----------
	if (get(generator_1_amps) + get(generator_2_amps) + get(generator_3_amps) + get(generator_4_amps) > 3) or 
		(get(electro_emergency_network_flag) == 1 and get(cross_tie) == 1) then
		set(electro_main_network_flag, 1)
	else set(electro_main_network_flag, 0)
	end
--((get(battery_1_amps) + get(battery_2_amps) ~= 0) or 
	if (get(APU_generator_amps) +  get(gpu_amps)) ~= 0 or 
	(get(batt_bus_volts) >= 22 and (akk_bus_st == 0 or akk_bus_st == 2) ) then      --!!!!!!!!!!!!	
			set(electro_emergency_network_flag, 1)
			set(avionics_on, 1)               
	else set(electro_emergency_network_flag, 0)
	end

	if get(electro_main_network_flag) + get(electro_emergency_network_flag) == 0 then
		set(electro_onboard_flag, 0)
	else set(electro_onboard_flag, 1)
	end

	if get(electro_main_network_flag) == 1 then
		if get(domestic_bus_sw) == 1 then
			domestic_bus_amps = 220
		else
			domestic_bus_amps = 0
		end
	end
			----------------- PO-4500 PO-500 ----------------
			if get(electro_main_network_flag) == 1 then
				if get(beacon_on_sw_anim) == 1 then
					set(beacon_on, 1) becon_load_amps = 45                   
				else set(beacon_on, 0) becon_load_amps = 0
				end
			else set(beacon_on, 0)
			end

			if get(electro_main_network_flag) == 1 then
				if get(po_4500_sw_anim) == 1 or get(po_4500_sw_anim) == -1 then
					set(po_4500_main_power, 115) set(po_4500_off_lamp, 0) po_4500_main_amp = 260 --280
				else set(po_4500_main_power, 0)  set(po_4500_off_lamp, 1) po_4500_main_amp = 0
				end
			else set(po_4500_main_power, 0)  set(po_4500_off_lamp, 0) po_4500_main_amp = 0
			end
			if get(electro_main_network_flag) == 1 then
				if get(po_4500_standby_power_on_sw) == 1 then
					set(po_4500_standby_power, 115.5) set(po_4500_standby_lamp, 1) po_4500_standby_amp = 260 --280
				elseif get(po_4500_standby_power_on_sw) == 0 then 
					set(po_4500_standby_power, 0) set(po_4500_standby_lamp, 0) po_4500_standby_amp = 0
				end
			else set(po_4500_standby_power, 0) set(po_4500_standby_lamp, 0) po_4500_standby_amp = 0 
			end

			if get(po_500_sw_anim) == 1 and get(electro_emergency_network_flag) == 1 then
				if get(po_4500_main_power) < 100 then
					set(po_500_power, 115) set(po_500_lamp, 1) po_500_amp = 39.5
				else set(po_500_power, 0) set(po_500_lamp, 0) po_500_amp = 0
				end
			else set(po_500_power, 0) set(po_500_lamp, 0) po_500_amp = 0
			end

			if get(po_500_power) > 111 or (get(po_4500_main_power) > 111 or get(po_4500_standby_power) > 111) then
				set(emergency_115_state, 1)
			else set(emergency_115_state, 0)
			end
								--- voltmetr ---
			if get(po_4500_volt_sw_knob) == 0 then
				if get(po_4500_main_power) > 0 then
					if get(po_4500_main_power) - get(po_4500_voltmetr_ndl) > 2 then
						set(po_4500_voltmetr_ndl, get(po_4500_voltmetr_ndl) + 10)
					else set(po_4500_voltmetr_ndl, get(po_4500_main_power)) 
					end
				else
					if get(po_4500_voltmetr_ndl) > 0 then
						set(po_4500_voltmetr_ndl, get(po_4500_voltmetr_ndl) - 10)
					else set(po_4500_voltmetr_ndl, 0)
					end
				end
			end
			if get(po_4500_volt_sw_knob) == 1 then
				if get(po_4500_standby_power) > 0 then
					if get(po_4500_standby_power) - get(po_4500_voltmetr_ndl) > 2 then
						set(po_4500_voltmetr_ndl, get(po_4500_voltmetr_ndl) + 10)
					else set(po_4500_voltmetr_ndl, get(po_4500_standby_power))
					end
				else
					if get(po_4500_voltmetr_ndl) > 0 then
						set(po_4500_voltmetr_ndl, get(po_4500_voltmetr_ndl) - 10)
					else set(po_4500_voltmetr_ndl, 0)
					end
				end
			end
			--------------------ПО-500----------------
			if get(po_500_sw_anim) then
			if get(po_500_power) > 0 then
			set(po_4500_voltmetr_ndl, get(po_500_power))
			end
			end
			
			-----ШИНА БЫТ ПРИБОРОВ-----
			
			if get(galley_pwr) == 1 then
			galley_pwr_amp = 170
			else
			galley_pwr_amp = 0
			end




			local amp1 = get(amp_reg_1)
			local amp2 = get(amp_reg_2)
			local amp3 = get(amp_reg_3)
			local amp4 = get(amp_reg_4)
			----------------- Generetors set ------------------------
			if get(generator_on_1) == 1 and get(ENGN_LH_speed) > 35 then
				gen_1_on_state = 1
				set(generator_on_1_acf, 1)
				if get(cross_tie) == 1 then
				set(generator_1_amps, (get(bus_2_load_amps) / gen_amps_cft) + (get(bus_1_load_amps) / gen_amps_cft) + amp1)
				else set(generator_1_amps, get(bus_2_load_amps) / gen_amps_cft)
				end 
			elseif get(ENGN_LH_speed) < 35 or get(generator_on_1) == 0 then
				set(generator_on_1_acf, 0)
				gen_1_on_state = 0
				set(generator_1_amps, 0)
			end

			if get(generator_on_2) == 1 and get(ENGN_LH_speed) > 35 then
				gen_2_on_state = 1
				set(generator_on_2_acf, 1)
				if get(cross_tie) == 1 then
				set(generator_2_amps, (get(bus_2_load_amps) / gen_amps_cft) + (get(bus_1_load_amps) / gen_amps_cft) + amp2)
				else set(generator_2_amps, get(bus_2_load_amps) / gen_amps_cft)
				end 
			elseif get(ENGN_LH_speed) < 35 or get(generator_on_2) == 0 then
				gen_2_on_state = 0
				set(generator_on_2_acf, 0)
				set(generator_2_amps, 0)
			end

			if get(generator_on_3) == 1 and get(ENGN_RH_speed) > 35 then
				gen_3_on_state = 1
				set(generator_on_3_acf, 1)
				if get(cross_tie) == 1 then
				set(generator_3_amps, (get(bus_2_load_amps) / gen_amps_cft) + (get(bus_1_load_amps) / gen_amps_cft) + amp3)
				else set(generator_3_amps, get(bus_2_load_amps) / gen_amps_cft)
				end 
			elseif get(ENGN_RH_speed) < 35 or get(generator_on_3) == 0 then
				gen_3_on_state = 0
				set(generator_on_3_acf, 0)
				set(generator_3_amps, 0)
			end

			if get(generator_on_4) == 1 and get(ENGN_RH_speed) > 35 then
				gen_4_on_state = 1
				set(generator_on_4_acf, 1)
				if get(cross_tie) == 1 then
				set(generator_4_amps, (get(bus_2_load_amps) / gen_amps_cft) + (get(bus_1_load_amps) / gen_amps_cft) + amp4)
				else set(generator_4_amps, get(bus_2_load_amps) / gen_amps_cft)
				end 
			elseif get(ENGN_RH_speed) < 35 or get(generator_on_4) == 0 then
				gen_4_on_state = 0
				set(generator_on_4_acf, 0)
				set(generator_4_amps, 0)
			end

			gen_amps_cft = gen_1_on_state + gen_2_on_state + gen_3_on_state + gen_4_on_state
			if gen_amps_cft > 0 then
				akk_bus_st = 2
			end
			if gen_amps_cft == 0 then
				if akk_bus_st == 2 then
					akk_bus_st = 1
				end
			end
			if get(battery_on_bus_knob) == akk_bus_st then
				akk_bus_st = 0
			end
			--------------------------------------------------------

	if get(battery_cup_1) == 1 then
		set(battery_on_1, 1)
	end
	if get(battery_cup_2) == 1 then
		set(battery_on_2, 1)
	end
	-- if get(APU_main_sw_cup) == 1 then
		-- set(APU_main_sw, 0)
	-- end
					----------------- ampermetr APU/GPU/BAT----------------
			if get(apu_gen_amps_ndl) > 500 then
				set(apu_gen_amps_ndl, 500)
			elseif get(apu_gen_amps_ndl) < 0 then
				set(apu_gen_amps_ndl, 0)
			end

			if get(APU_starter_switch) ~= 2 then	
				if get(apu_gpu_sw) == 1 then
					if get(APU_generator_amps) - get(apu_gen_amps_ndl) > 200 then
						set(apu_gen_amps_ndl, get(apu_gen_amps_ndl) + 50)
					--[[elseif get(APU_generator_amps) - get(apu_gen_amps_ndl) < -200 then
						set(apu_gen_amps_ndl, get(apu_gen_amps_ndl) - 50)--]]
					else set(apu_gen_amps_ndl, get(APU_generator_amps))
					end
				elseif get(apu_gpu_sw) == 0 then
					if get(battery_1_amps) ~= 0 and get(battery_2_amps) == 0  then
						if math.abs(get(battery_1_amps)) - get(apu_gen_amps_ndl) > 20 then
							set(apu_gen_amps_ndl, get(apu_gen_amps_ndl) + 10)
						else set(apu_gen_amps_ndl, math.abs(get(battery_1_amps)))
						end
					end
					if get(battery_2_amps) ~= 0 and get(battery_1_amps) == 0  then
						if math.abs(get(battery_2_amps)) - get(apu_gen_amps_ndl) > 20 then
							set(apu_gen_amps_ndl, get(apu_gen_amps_ndl) + 10)
						else set(apu_gen_amps_ndl, math.abs(get(battery_2_amps)))
						end
					end
					if get(battery_1_amps) ~= 0 and get(battery_2_amps) ~= 0 then
						bat_amps_both = (math.abs(get(battery_1_amps)) + math.abs(get(battery_2_amps))) / 2
						if bat_amps_both - get(apu_gen_amps_ndl) > 10 then
							set(apu_gen_amps_ndl, get(apu_gen_amps_ndl) + 10)
						else set(apu_gen_amps_ndl, bat_amps_both)
						end
					end
					if get(battery_1_amps) == 0 and get(battery_2_amps) == 0 then
						set(apu_gen_amps_ndl, 0)
					end
					if gen_state_flag == 1 and (get(battery_on_1) == 1 or get(battery_on_2) == 1) then
						set(apu_gen_amps_ndl, 30)
					end
				elseif get(apu_gpu_sw) == -1 and get(gpu_on) == 1 then
					--[[if (get(add_bus_1_load_amps) + get(add_bus_2_load_amps)) - get(apu_gen_amps_ndl) > 200 then --get(gpu_amps) then
						set(apu_gen_amps_ndl, get(apu_gen_amps_ndl) + 50)
					else set(apu_gen_amps_ndl, get(add_bus_1_load_amps) + get(add_bus_2_load_amps)) --get(gpu_amps)
					end--]]
					if get(gpu_amps) - get(apu_gen_amps_ndl) > 200 then --get(gpu_amps) then
						set(apu_gen_amps_ndl, get(apu_gen_amps_ndl) + 50)
					else set(apu_gen_amps_ndl, get(gpu_amps)) --get(gpu_amps)
					end
				elseif get(apu_gpu_sw) == -1 and get(gpu_on) == 0 then
					if get(apu_gen_amps_ndl) > 0 then
						set(apu_gen_amps_ndl, get(apu_gen_amps_ndl) - 50)
					else
						set(apu_gen_amps_ndl, 0)
					end
				end
			else set(apu_gen_amps_ndl, 0)
			end
			-------------- APU ----------------
			
			if get(gpu_on) == 0 then	
				Interp_cf_APU_EGT = selfInterpolator ({0, 400, 460}, {{0, 120, 180}})
				cft_APU_EGT = Interp_cf_APU_EGT.interpolate(get(APU_generator_amps))
	
				if get(po_500_power) > 113 or get(po_4500_main_power) > 113 then
					set(APU_temp_set, get(APU_EGT_c) + cft_APU_EGT)
				else 
 					if get(APU_temp_set) > 0 then
 						set(APU_temp_set, get(APU_temp_set) - 10)
					else set(APU_temp_set, 0)
					end
				end
			else set(APU_temp_set, get(APU_EGT_c))
			end

			if get(APU_temp_set) - get(APU_temp_ndl) > 2 then
				set(APU_temp_ndl, get(APU_temp_ndl) + 2.5)
			elseif get(APU_temp_set) - get(APU_temp_ndl) < -2 then
				set(APU_temp_ndl, get(APU_temp_ndl) - 2.5)
			else set(APU_temp_ndl, get(APU_temp_set))
			end

			if get(electro_onboard_flag) == 1 then
				--[[if get(lamp_control_MP_knob) == 1 then
					set(APU_start_ready, 1)
					set(APU_top_door_open, 1)
				end--]]
				if get(APU_main_sw) == 1 then
					if apu_start_fl == 1 then
						set(apu_bleed, 0)               ------------------- ???????????????????????????
					end
					if get(APU_top_door_anim) < 3 and get(onground_any) ~= 0  then
						set(APU_top_door_anim, get(APU_top_door_anim) + 0.025)
					else
						set(APU_top_door_anim, 3)
						--[[if get(APU_top_door_anim) > 3 then
						end--]]	
					end
					if get(lamp_control_MP_knob) == 0 then
						if get(APU_bleed_air_press) == 0 and get(APU_top_door_anim) >= 3 then  -- TODO set APU works realy dref
							set(APU_start_ready, 1)
						else set(APU_start_ready, 0)
						end
					else
						set(APU_start_ready, 1)
					end
					if get(lamp_control_MP_knob) == 0 then
						if get(APU_top_door_anim) > 2 then
							set(APU_top_door_open, 1)
						end
					else
						set(APU_top_door_open, 1)
					end
					if get(onground_any) == 0 then
						if  get(APU_top_door_anim) > 0 then
							set(APU_top_door_anim, get(APU_top_door_anim) - 0.025)
						else set(APU_top_door_anim, 0)
							if get(lamp_control_MP_knob) == 0 then 
						 		set(APU_top_door_open, 0)
						 	else
						 		set(APU_top_door_open, 1)
						 	end
						end
					end
				elseif get(APU_main_sw) == 0 then
						if get(lamp_control_MP_knob) == 0 then	
							set(APU_starter_switch, 0)
							set(APU_start_ready, 0) 
							set(APU_top_door_open, 0)
							set(APU_temp_high_tab, 0)
						else
							set(APU_start_ready, 1) 
							set(APU_top_door_open, 1)
							set(APU_temp_high_tab, 1)
						end
					if get(APU_top_door_anim) > 0 then
						set(APU_top_door_anim, get(APU_top_door_anim) - 0.025)
					else set(APU_top_door_anim, 0)
					end  
				end
			else  set(APU_start_ready, 0) set(APU_top_door_open, 0) 
				if get(APU_top_door_anim) > 0 then
					set(APU_top_door_anim, get(APU_top_door_anim) - 0.025)
				else set(APU_top_door_anim, 0)
				end  
			end

			if get(APU_starter_switch) == 2 and get(APU_start_ready) == 1 then
				set(APD_APU_left, 1)
				else set(APD_APU_left, 0)
			end
			if get(engn_fuel_pump_2_6_LH) == 0 and get(engn_fuel_pump_1_5_LH) == 0 then --- untied from the firewall get(left_fuel_pressure_psi) < 24
				set(APU_starter_switch, 0)                      
			end
         --------------------------------------------------------------------------
			if (get(generator_1_amps) + get(generator_2_amps) + get(generator_3_amps) + get(generator_4_amps) ~= 0) and 
				get(cross_tie) == 1  then 
				gen_state_flag = 1
			else gen_state_flag = 0
			end
			--set(APU_bleed_air_consumers, )
			if get(apu_gpu_sw) == 1 then
				if get(APU_N1) > 70 and gen_state_flag == 0 then
					set(APU_generator_on, 1)
				else set(APU_generator_on, 0)
				end
			elseif get(apu_gpu_sw) == -1 then
				if get(onground_any) == 1 and gen_state_flag == 0 then
					set(APU_generator_on, 0)
					--if get(battery_on_1) + get(battery_on_2) == 0 then
					 set(gpu_on, 1)
					--else set(gpu_on, 0)
					--end
				else
					set(gpu_on, 0)
				end
			else set(gpu_on, 0) set(APU_generator_on, 0)
			end

			if get(electro_emergency_network_flag) == 1 then	
				if get(APU_N1_percent) < 10 then
					n1_add_const = 0                                      -- TODO: n1_add_const with APU load 
				else n1_add_const = 0.1
				end
				set(acf_APU_spoolup_time, 35) set(APU_N1, get(APU_N1_percent) + n1_add_const)
				--if get(APU_starter_switch) == 2 then
					--[[if get(APU_N1) < 6 then
						set(acf_APU_spoolup_time, 20) set(APU_N1, get(APU_N1_percent) + n1_add_const)--set(APU_N1, get(APU_N1) + 1.5)
					elseif get(APU_N1) < 7 then
						set(acf_APU_spoolup_time, 20) set(APU_N1, get(APU_N1_percent) + n1_add_const)
					else set(acf_APU_spoolup_time, 35) set(APU_N1, get(APU_N1_percent) + n1_add_const)
					end--]]
				--else 
				--end
			elseif get(electro_emergency_network_flag) == 0 then
				if get(APU_N1) > 0 then
					set(APU_N1, get(APU_N1) - 10)
				else set(APU_N1, 0)
				end
			end

			if get(electro_onboard_flag) == 1 then
				if get(APU_N1_percent) > 70 then
					--set(apu_bleed, get(APU_bleed_air_sw))
					if apu_start_fl == 1 then
						set(APU_starter_switch, 1)
						apu_start_fl = 0
					end
					if get(bleed_air_mode) == 4 and get(APU_bleed_air_sw) == 1 then
						if get(APU_bleed_air_press) < 3.5 - get(APU_bleed_air_consumers) then
							set(APU_bleed_air_press, get(APU_bleed_air_press) + 0.01)
						else
						 	set(APU_bleed_air_press, 3.5 - get(APU_bleed_air_consumers))
						end
					end
				elseif get(APU_N1_percent) < 20 then
						apu_start_fl = 1
						--set(apu_bleed, 0)
					if get(APU_bleed_air_press) > 0.1 then
						set(APU_bleed_air_press, get(APU_bleed_air_press) - 0.01)
					else set(APU_bleed_air_press, 0)
					end
				end 
			else set(APU_bleed_air_press, 0)
			end

			if get(APU_temp_set) > 745 then
				overheat_APU = overheat_APU + 1
				if overheat_APU == 150 then
				set(APU_starter_switch, 0)
				overheat_APU = 0
				end
			end
			---------- gemerator ---------------
			--[[if get(cross_tie) == 1 then	
				set(generetor_volt_1, get(gen_bus_volts) + 0.3)
				if get(generator_1_amps) == 0 then
					set(generetor_volt_1, get(gen_bus_volts) + 4.3)
				end
				set(generetor_volt_2, get(gen_bus_volts) + 0.5)
				if get(generator_2_amps) == 0 then
					set(generetor_volt_2, get(gen_bus_volts) + 4.5)
				end
				set(generetor_volt_3, get(gen_bus_volts) + 0.1)
				if get(generator_3_amps) == 0 then
					set(generetor_volt_3, get(gen_bus_volts) + 4.1)
				end
				set(generetor_volt_4, get(gen_bus_volts))
				if get(generator_4_amps) == 0 then
					set(generetor_volt_4, get(gen_bus_volts) + 4)
				end
			elseif get(cross_tie) == 0 then--]]
				if get(ENGN_running_LH) == 1 then
					set(generetor_volt_1, 27.5)
					set(generetor_volt_2, 28)
				else set(generetor_volt_1, 0)
					set(generetor_volt_2, 0)
				end
				if get(ENGN_running_RH) == 1 then
					set(generetor_volt_3, 27.3)
					set(generetor_volt_4, 28)
				else set(generetor_volt_3, 0)
					set(generetor_volt_4, 0)
				end
			--end


          ------------- voltmetr ------------------
			if get(electro_onboard_flag) == 1 then
				if get(voltmetr_num) == 8 then
					if get(voltmetr_ndl) - get(battery_volt_actual_volts_2) > 0.5 then  -- bus 1 !!!!!!!!!!!
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					elseif get(voltmetr_ndl) - get(battery_volt_actual_volts_2) < -0.5  then
						set(voltmetr_ndl, get(voltmetr_ndl) + 1)
					else 
						if get(battery_on_2) == 1 then
							set(voltmetr_ndl, get(battery_volt_actual_volts_2))
						else
							set(voltmetr_ndl, get(battery_volt_actual_volts_2) - 0.45)
						end
					end
				elseif get(voltmetr_num) == 7 then
					if get(voltmetr_ndl) - get(battery_volt_actual_volts_1) > 0.5 then -- bus 1 !!!!!!!!!!!
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					elseif get(voltmetr_ndl) - get(battery_volt_actual_volts_1) < -0.5  then
						set(voltmetr_ndl, get(voltmetr_ndl) + 1)
					else 
						if get(battery_on_1) == 1 then
							set(voltmetr_ndl, get(battery_volt_actual_volts_1))
						else
							set(voltmetr_ndl, get(battery_volt_actual_volts_1) - 0.45)
						end
					end			
				elseif get(voltmetr_num) == 6 and get(APU_N1_percent) > 94 then
					if get(voltmetr_ndl) - 28 > 0.5 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)                         
					elseif get(voltmetr_ndl) - 28 < -0.5  then
						set(voltmetr_ndl, get(voltmetr_ndl) + 1)
					else set(voltmetr_ndl, 28.5)
					end
				elseif get(voltmetr_num) == 6 and get(APU_N1_percent) < 30 then
					if get(voltmetr_ndl) > 0 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					else set(voltmetr_ndl, 0)
					end
				elseif get(voltmetr_num) == 5  then--and get(generator_4_amps) ~= 0
					if get(voltmetr_ndl) - get(generetor_volt_4) > 0.5 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					elseif get(voltmetr_ndl) - get(generetor_volt_4) < -0.5  then
						set(voltmetr_ndl, get(voltmetr_ndl) + 1)
					else set(voltmetr_ndl, get(generetor_volt_4))
					end
				--[[elseif get(voltmetr_num) == 5 and get(generator_4_amps) == 0 then
					if get(voltmetr_ndl) > 0 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					else set(voltmetr_ndl, 0)
					end--]]
				elseif get(voltmetr_num) == 4  then--and get(generator_3_amps) ~= 0
					if get(voltmetr_ndl) - get(generetor_volt_3) > 0.5 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					elseif get(voltmetr_ndl) - get(generetor_volt_3) < -0.5  then
						set(voltmetr_ndl, get(voltmetr_ndl) + 1)
					else set(voltmetr_ndl, get(generetor_volt_3))
					end
				--[[elseif get(voltmetr_num) == 4 and get(generator_3_amps) == 0 then
					if get(voltmetr_ndl) > 0 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					else set(voltmetr_ndl, 0)
					end--]]
				elseif get(voltmetr_num) == 3  then--and get(generator_2_amps) ~= 0
					if get(voltmetr_ndl) - get(generetor_volt_2) > 0.5 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					elseif get(voltmetr_ndl) - get(generetor_volt_2) < -0.5  then
						set(voltmetr_ndl, get(voltmetr_ndl) + 1)
					else set(voltmetr_ndl, get(generetor_volt_2))
					end
				--[[elseif get(voltmetr_num) == 3 and get(generator_2_amps) == 0 then
					if get(voltmetr_ndl) > 0 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					else set(voltmetr_ndl, 0)
					end--]]
				elseif get(voltmetr_num) == 2 then--and get(generator_1_amps) ~= 0 
					if get(voltmetr_ndl) - get(generetor_volt_1) > 0.5 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					elseif get(voltmetr_ndl) - get(generetor_volt_1) < -0.5  then
						set(voltmetr_ndl, get(voltmetr_ndl) + 1)
					else set(voltmetr_ndl, get(generetor_volt_1))
					end
				--[[elseif get(voltmetr_num) == 2 and get(generator_1_amps) == 0 then
					if get(voltmetr_ndl) > 0 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					else set(voltmetr_ndl, 0)
					end--]]
				elseif get(voltmetr_num) == 1 then
					if get(cross_tie) == 1 and get(gpu_on) == 0 then
						if get(voltmetr_ndl) - get(batt_bus_volts) > 0.5 then
							set(voltmetr_ndl, get(voltmetr_ndl) - 1)
						elseif get(voltmetr_ndl) - get(batt_bus_volts) < -0.5  then
							set(voltmetr_ndl, get(voltmetr_ndl) + 1)
						else set(voltmetr_ndl, get(batt_bus_volts))
						end
					elseif get(cross_tie) == 1 and get(gpu_on) == 1 then
						if get(voltmetr_ndl) - 28 > 0.5 then
							set(voltmetr_ndl, get(voltmetr_ndl) - 1)
						elseif get(voltmetr_ndl) - 28 < -0.5  then
							set(voltmetr_ndl, get(voltmetr_ndl) + 1)
						else set(voltmetr_ndl, 28)
						end
						--set(voltmetr_ndl, 28)
					else 
						if get(voltmetr_ndl) > 0.5 then
							set(voltmetr_ndl, get(voltmetr_ndl) - 1)
						elseif get(voltmetr_ndl) < -0.5  then
							set(voltmetr_ndl, get(voltmetr_ndl) + 1)
						else set(voltmetr_ndl, 0)
						end
						--set(voltmetr_ndl, 0)
					end
				elseif get(voltmetr_num) == 0 and get(gpu_amps) ~= 0 then
					if get(voltmetr_ndl) - 28 > 0.1 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)                          
					elseif get(voltmetr_ndl) - 28 < -0.1 then
						set(voltmetr_ndl, get(voltmetr_ndl) + 1)
					else set(voltmetr_ndl, 28)
					end
				elseif get(voltmetr_num) == 0 and get(gpu_amps) == 0 then
					if get(voltmetr_ndl) > 0 then
						set(voltmetr_ndl, get(voltmetr_ndl) - 1)
					else set(voltmetr_ndl, 0)
					end
				end
			else set(voltmetr_ndl, 0)
			end

	---------- Gen off lamps ----------------------
		if get(electro_main_network_flag) == 1 then
			if gen_1_on_state == 0 then
			set(generator_1_lamp, 1)
			else set(generator_1_lamp, 0)
			end
			if gen_2_on_state  == 0 then
			set(generator_2_lamp, 1)
			else set(generator_2_lamp, 0)
			end
			if gen_3_on_state == 0 then
			set(generator_3_lamp, 1)
			else set(generator_3_lamp, 0)
			end
			if gen_4_on_state == 0 then
			set(generator_4_lamp, 1)
			else set(generator_4_lamp, 0)
			end
		else set(generator_1_lamp, 0)
			set(generator_2_lamp, 0)
			set(generator_3_lamp, 0)
			set(generator_4_lamp, 0)
		end
	------------- connect two busses together ------------
		if get(electro_onboard_flag) == 1 then	
			if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then
				if get(cross_tie) == 0 then
					set(cross_tie_lamp, 1)
				else set(cross_tie_lamp, 0)
				end
			else
				set(cross_tie_lamp, 1)
			end
		else
			set(cross_tie_lamp, 0)
		end


		-------------- PT-1500c ----------------------

		if get(electro_main_network_flag) == 1 then
			if get(pt_1500c_sw) == 1 or get(pt_1500c_sw) == -1 then
				pt1500c_amps = 87                                                   
				set(pt_1500c_volt, 37)
			end
			if get(pt_1500c_sw) == 0 then
				pt1500c_amps = 0
				set(pt_1500c_volt, 0)
			end
		else pt1500c_amps = 0
			set(pt_1500c_volt, 0)
		end

		if get(pt_1500c_sw) == 1 and get(pt_1500c_volt) > 35 then
			set(pt1500c_reserve_on_lamp, 1)
		else set(pt1500c_reserve_on_lamp, 0)
		end


--------------- PT-200c ------------------
		if get(pt_1500c_volt) < 35  then
			if get(electro_emergency_network_flag) == 1 or get(electro_main_network_flag) == 1 then
				if get(agd_sw) == 1 and get(pt200c_agd) == 1 then	
					set(pt_200c_volt, 36)                      --- pt_200c AGD on/off  (AGD-1S on/off)
					pt_200c_amps = 14
					set(double_power_36_lamp, 1)             --- power on main bus
				else 
					set(pt_200c_volt, 0)                      
					pt_200c_amps = 0
					set(double_power_36_lamp, 0)
				end
				if get(ag_left_sw) == 1 and get(pt200c_agleft) == 1 then
					set(pt_200c_left, 36)                 --- pt_200c AG left on/off, PP-75 left on/off (PP-75 left/right takes power)
					pt_200c_left_amps = 14
				else set(pt_200c_left, 0) pt_200c_left_amps = 0             --- подключение правого ПП-75 только при наличии 
				end
			else set(double_power_36_lamp, 0) set(pt_200c_volt, 0) set(pt_200c_left, 0)
			end
		elseif get(pt_1500c_volt) > 35 then
				if get(electro_emergency_network_flag) == 1 or get(electro_main_network_flag) == 1 then	
					if get(agd_sw) == 1 and get(pt200c_agd) == 1 then	
						set(pt_200c_volt, 36) 
						pt_200c_amps_base = 14
						set(double_power_36_lamp, 0)                     --- power on main bus
					else
						set(pt_200c_volt, 0) 
						pt_200c_amps_base = 0
						set(double_power_36_lamp, 0)
					end
					if get(ag_left_sw) == 1 and get(pt200c_agleft) == 1 then
						set(pt_200c_left, 36)                 
						pt_200c_left_amps_base = 14
					else set(pt_200c_left, 0) pt_200c_left_amps_base = 0         
					end
				end
		elseif get(pt_1500c_volt) < 35 and get(electro_emergency_network_flag) == 0 and get(electro_main_network_flag) == 0 then
			 	pt_200c_amps = 0 pt_200c_left_amps = 0 pt_200c_left_amps_base = 0 pt_200c_amps_base = 0
				set(pt_200c_left, 0)
				set(pt_200c_volt, 0)
				set(double_power_36_lamp, 0)
		end
		

		
		if get(agd_sw) == 0 then
		set(reserve_power_AGD_lamp, 0)
		end

		-- if get(electro_emergency_network_flag) == 1 or get(electro_main_network_flag) == 1 then	
			-- if get(pt_200c_left) > 35 then
				-- set(reserve_power_AG_left_lamp, 1)
			-- else
				-- set(reserve_power_AG_left_lamp, 0)
			-- end
		-- else
			-- set(reserve_power_AG_left_lamp, 0)
		-- end
		


		if get(pt_200c_volt) > 35 or get(pt_1500c_volt) > 35 then
			set(pt200c_AGD_state, 1)
		else set(pt200c_AGD_state, 0)
		end
		if get(pt_200c_left) > 35 or get(pt_1500c_volt) > 35 then
			set(pt200c_AG_left_state, 1)
		else set(pt200c_AG_left_state, 0)
		end

		---------------- pt voltmetr ------------------         
		if get(pt_voltmetr_select) == 0 or get(pt_voltmetr_select) == 1 or get(pt_voltmetr_select) == 2 then
			if get(pt_voltmetr_ndl) - get(pt_1500c_volt) > 0.5 then
				set(pt_voltmetr_ndl, get(pt_voltmetr_ndl) - 1)
			elseif get(pt_voltmetr_ndl) - get(pt_1500c_volt) < -0.5 then
				set(pt_voltmetr_ndl, get(pt_voltmetr_ndl) + 1)
			else set(pt_voltmetr_ndl, get(pt_1500c_volt))
			end
		elseif get(pt_voltmetr_select) == 3 or get(pt_voltmetr_select) == 4 or get(pt_voltmetr_select) == 5 then
			if get(pt_voltmetr_ndl) - get(pt_200c_left) > 0.5 then
				set(pt_voltmetr_ndl, get(pt_voltmetr_ndl) - 1)
			elseif get(pt_voltmetr_ndl) - get(pt_200c_left) < -0.5 then
				set(pt_voltmetr_ndl, get(pt_voltmetr_ndl) + 1)
			else set(pt_voltmetr_ndl, get(pt_200c_left))
			end
		else if get(pt_voltmetr_ndl) - get(pt_200c_volt) > 0.5 then
				set(pt_voltmetr_ndl, get(pt_voltmetr_ndl) - 1)
			elseif get(pt_voltmetr_ndl) - get(pt_200c_volt) < -0.5 then
				set(pt_voltmetr_ndl, get(pt_voltmetr_ndl) + 1)
			else set(pt_voltmetr_ndl, get(pt_200c_volt))
			end
		end

-------------------- All load amps ---------------------------
		if get(brake_gs_pupm_ON) == 1 then
			set(brake_gs_pump_amps, 250)
		else set(brake_gs_pump_amps, 0)
		end
		if get(AGD_off_lamp) == 0 then
			agd_amps = 3.5
		else agd_amps = 0
		end
		if get(AG_blanc_LH) == 0 then
			pp_75_left_amps = 37.5
		else pp_75_left_amps = 0
		end
		if get(AG_blanc_RH) == 0 then
			pp_75_right_amps = 37.5
		else pp_75_right_amps = 0
		end



set(add_bus_1_load_amps, po_500_amp + pt1500c_amps + pt_200c_amps + pt_200c_left_amps + agd_amps + pp_75_left_amps + pp_75_right_amps + get(brake_gs_pump_amps) + galley_pwr_amp
+ get(wings_lamp_land_amps) + get(fuse_lamp_land_amps) + get(wings_lamp_taxi_amps) + get(fuse_lamp_taxi_amps))  
set(add_bus_2_load_amps, (po_4500_main_amp + po_4500_standby_amp + becon_load_amps  + get(agd_sw) + get(ag_left_sw)
 + get(ag_right_sw) + pt_200c_amps_base + pt_200c_left_amps_base + get(dply_fs_motor_amps) + get(dply_wing_motor_amps) +
 get(wings_lamp_land_amps) + get(fuse_lamp_land_amps) + get(wings_lamp_taxi_amps) + get(fuse_lamp_taxi_amps)) - 75 + get(brake_gs_pump_amps) + domestic_bus_amps + galley_pwr_amp)
 

 

		-- if get(electro_emergency_network_flag) == 1 or get(electro_main_network_flag) == 1 then	
			-- if get(pt_200c_volt) > 35 then
				-- set(reserve_power_AGD_lamp, 0)
			-- end
			-- if get(pt_1500c_sw) == -1 or get(pt_1500c_sw) == 1 and get(pt200c_agd) == 0 and get(agd_sw) == 1 then
				-- set(reserve_power_AGD_lamp, 1)			
		-- else
			-- set(reserve_power_AGD_lamp, 0)
		-- end
		-- end
		
if get(electro_emergency_network_flag) == 1 or get(electro_main_network_flag) == 1 then			
if get(pt_1500c_sw) == -1 and get(pt200c_agd) == 0 and get(agd_sw) == 1 then
				set(reserve_power_AGD_lamp, 1)		
elseif get(pt_1500c_sw) == 1 and get(pt200c_agd) == 0 and get(agd_sw) == 1 then		
set(reserve_power_AGD_lamp, 1)	
		else
			set(reserve_power_AGD_lamp, 0)
		end
		end
		
if get(electro_emergency_network_flag) == 1 or get(electro_main_network_flag) == 1 then			
if get(pt_1500c_sw) == -1 and get(pt200c_agleft) == 0 and get(ag_left_sw) == 1 then
				set(reserve_power_AG_left_lamp, 1)		
elseif get(pt_1500c_sw) == 1 and get(pt200c_agleft) == 0 and get(ag_left_sw) == 1 then		
set(reserve_power_AG_left_lamp, 1)	
		else
			set(reserve_power_AG_left_lamp, 0)
		end
		end

end

function onAirportLoaded()
	set(startup_running, start_up_plane_stat)
	--set(apu_bleed, get(APU_bleed_air_sw))
	set(APU_main_sw_cup, 1)

	if get(startup_running) == 1 then
	
	    -- set(stab_inc, 0.41624966)
		--commandOnce(flaps_down)
		if get(modern) == 1 then
		set(gps2_power, 1)
		set(vbe_on, 1)
		set(vbe_2_on, 1)
		set(brt_knob, 1)
		set(tcas_on, 1)
		set(var_on_1, 1)
		set(var_on_2, 1)
		set(vsi_brt, 1)
		set(trspr_misc_mode, 2)
		set(agreg_on, 1)
		set(cabin_press_set_ft, 4375.243)
		set(trspr_mode_sw, 3)
		set(trspr_power_sw, 0)
		set(trspr_1000, 2)
		set(puls_siren_sw, 0)
		set(galley_pwr, 1)
		set(izd20_sw, 1)
		set(locator_onof, 1)
		set(uvid_feet_sw_nav, 1)
		set(stabil_ga_main, 1)
		set(stabil_ga_reserv, 1)
		set(mars_on, 1)
		set(msrp_mlp_1, 1)
		set(msrp_mlp_2, 1)
		set(dme_pwr, 1)
		set(adf1_mode, 1)
		set(adf2_mode, 1)
	
	    set(intcr_on, 1)
		set(ukv1_power_sw, 1)
		set(ukv2_power_sw, 1)
		set(nweel_stering_sys_arm, 1)
		set(agd_sw, 1)
		set(ag_left_sw, 1)
		set(ag_right_sw, 1)
		set(rsbn_azs_overhead, 1)
		set(gps_azs, 1)
		set(rsbn_azs_nav, 1)
		
		set(battery_cup_1, 1) set(battery_cup_2, 1)
		set(generator_on_1, 1) set(generator_on_2, 1) set(generator_on_3, 1) set(generator_on_4, 1)
		set(cross_tie, 1)
		set(po_4500_sw_anim, -1)
		set(pt_1500c_sw, -1)
		set(beacon_on_sw_anim, 1)
		set(engn_fuel_pump_2_6_LH, 1)
		set(adf_1_pwr, 1) set(adf_2_pwr, 1)
		set(po_4500_standby_power_on_sw, 1)
		
		set(rasho_l, 1)
		set(rasho_r, 1)
		set(gs_accum_cb, 1)
		set(pt200c_agd, 1)
		set(pt200c_agleft, 1)
		set(LH_state, 1)
		set(RH_state, 1)
		set(LH_state_2_p, 1)
		set(LH_state_2_r, 1)
		set(RH_state_2_p, 1)
		set(RH_state_2_r, 1)
		set(RH_state, 1)
		else 
		
		set(trspr_misc_mode, 2)
		set(agreg_on, 1)
		set(cabin_press_set_ft, 4375.243)
		set(trspr_mode_sw, 2)
		set(trspr_power_sw, 1)
		set(trspr_1000, 2)
		set(puls_siren_sw, 0)
		set(galley_pwr, 1)
		set(izd20_sw, 1)
		set(locator_onof, 1)
		set(uvid_feet_sw_nav, 1)
		set(stabil_ga_main, 1)
		set(stabil_ga_reserv, 1)
		set(mars_on, 1)
		set(msrp_mlp_1, 1)
		set(msrp_mlp_2, 1)
		set(dme_pwr, 1)
		set(adf1_mode, 1)
		set(adf2_mode, 1)
	
	    set(intcr_on, 1)
		set(ukv1_power_sw, 1)
		set(ukv2_power_sw, 1)
		set(nweel_stering_sys_arm, 1)
		set(agd_sw, 1)
		set(ag_left_sw, 1)
		set(ag_right_sw, 1)
		set(rsbn_azs_overhead, 1)
		set(gps_azs, 1)
		set(rsbn_azs_nav, 1)
		
		set(battery_cup_1, 1) set(battery_cup_2, 1)
		set(generator_on_1, 1) set(generator_on_2, 1) set(generator_on_3, 1) set(generator_on_4, 1)
		set(cross_tie, 1)
		set(po_4500_sw_anim, -1)
		set(pt_1500c_sw, -1)
		set(beacon_on_sw_anim, 1)
		set(engn_fuel_pump_2_6_LH, 1)
		set(adf_1_pwr, 1) set(adf_2_pwr, 1)
		set(po_4500_standby_power_on_sw, 1)
		
		set(rasho_l, 1)
		set(rasho_r, 1)
		set(gs_accum_cb, 1)
		set(pt200c_agd, 1)
		set(pt200c_agleft, 1)
		set(LH_state, 1)
		set(RH_state, 1)
		set(LH_state_2_p, 1)
		set(LH_state_2_r, 1)
		set(RH_state_2_p, 1)
		set(RH_state_2_r, 1)
		end

	else set(battery_cup_1, 0) set(battery_cup_2, 0)
		set(generator_on_1, 0) set(generator_on_2, 0) set(generator_on_3, 0) set(generator_on_4, 0)
		set(cross_tie, 0)
		set(po_4500_sw_anim, 0)
		set(pt_1500c_sw, 0)
		set(beacon_on_sw_anim, 0)
		set(agd_cup, 1) set(agd_sw, 0)  -- cup num 1 is open!
		set(ag_left_cup, 1) set(ag_left_sw, 0) set(ag_right_cup, 1) set(ag_right_sw, 0)
		set(engn_fuel_pump_2_6_LH, 0)
		set(adf_1_pwr, 0) set(adf_2_pwr, 0)
		set(battery_on_1, 0)
		set(battery_on_2, 0)
		set(gps2_power, 0)
		set(KS_random_flag, 0)

       set(engine_covers, 1)
	   set(engine_covers_click, 1)
	   set(chocks, 1)
	   set(chocks_click, 1)
	end

end


