Cdr_i("puls_siren_sw", "cust/t134/instruments/puls_siren_sw")
Cdref("cabin_hght", "cust/t134/instruments/cabin_hght")
Cdref("cabin_diffnl_press", "cust/t134/instruments/cabin_diffnl_press")
Cdref("cabin_press_set_ft", "cust/t134/instruments/cabin_press_set")
Cdr_i("bleed_air_on_st", "cust/t134/instruments/bleed_air_on_st")
Cdref("air_damper_percent", "cust/t134/instruments/air_damper_percent")
Cdr_i("APU_bleed_air_onground_sw", "cust/t134/instruments/APU_bleed_air_onground_sw")
Cdr_i("APU_bleed_air_cup", "cust/t134/instruments/APU_bleed_air_cup")
Cdr_i("APU_bleed_air_onground_lamp", "cust/t134/instruments/APU_bleed_air_onground_lamp")
Cdr_i("no_bleed_vent_sw", "cust/t134/instruments/no_bleed_vent_sw")
Cdr_i("no_bleed_vent_cup", "cust/t134/instruments/no_bleed_vent_cup")
Cdr_i("no_bleed_vent_lamp", "cust/t134/instruments/no_bleed_vent_lamp")
--Cdref("air_consumption", "cust/t134/instruments/air_consumption") -- in electro_syst.lua
Cdref("cabin_vvi_mps", "cust/t134/instruments/cabin_vvi_mps")
Cdr_i("dump_to_altitude_sw", "cust/t134/instruments/dump_to_altitude_sw")
Cdr_i("dump_to_altitude_cup", "cust/t134/instruments/dump_to_altitude_cup")
--Cdref("bleed_available_all", "cust/t134/instruments/bleed_available_all")
Cdr_i("tx_sw", "cust/t134/instruments/tx_sw")
Cdr_i("vvr_sw", "cust/t134/instruments/vvr_sw")
Cdr_i("air_press_syst_115_power_sw", "cust/t134/instruments/air_press_syst_115_power_sw")
Cdref("vent_temp", "cust/t134/instruments/vent_temp")

Cdref("air_input_temperature", "cust/t134/instruments/air_input_temperature") --air_input_temperature=warm temp
Cdref("vvr_valve_ratio", "cust/t134/instruments/vvr_valve_ratio")
Cdref("tx_valve_ratio", "cust/t134/instruments/tx_valve_ratio")
Cdref("system_temperature", "cust/t134/instruments/system_temperature") -- ТУЭ-48
Cdr_i("system_temperature_galet", "cust/t134/instruments/system_temperature_galet") -- ТУЭ-48

Cdr_i("all_salon_warm_sw", "cust/t134/instruments/all_salon_warm_sw")
Cdr_i("warm_cockpit_sw", "cust/t134/instruments/warm_cockpit_sw")
Cdr_i("warm_salon1_sw", "cust/t134/instruments/warm_salon1_sw")
Cdr_i("warm_salon2_sw", "cust/t134/instruments/warm_salon2_sw")
Cdref("warm_cockpit_ratio", "cust/t134/instruments/warm_cockpit_ratio")
Cdref("warm_salon1_ratio", "cust/t134/instruments/warm_salon1_ratio")
Cdref("warm_salon2_ratio", "cust/t134/instruments/warm_salon2_ratio")
Cdref("warm_syst_bleedair", "cust/t134/instruments/warm_syst_bleedair") -- == 12
Cdref("warm_syst_bleedair_full", "cust/t134/instruments/warm_syst_bleedair_full")
Cdr_i("cockpit_glass_warm_sw", "cust/t134/instruments/cockpit_glass_warm_sw")
Cdref("cockpit_glass_warm_ratio", "cust/t134/instruments/cockpit_glass_warm_ratio")
Cdref("system_windshild_warm_temp", "cust/t134/instruments/system_windshild_warm_temp")

Cdr_i("cabin_temp_set_sw", "cust/t134/instruments/cabin_temp_set_sw")
Cdr_i("condn_temp_set_sw", "cust/t134/instruments/condn_temp_set_sw")
Cdr_i("salon1_temp_set_sw", "cust/t134/instruments/salon1_temp_set_sw")
Cdr_i("salon2_temp_set_sw", "cust/t134/instruments/salon2_temp_set_sw")
Cdr_i("oxygen_warn_lamp_pil", "cust/t134/instruments/oxygen_warn_lamp_pil")
Cdr_i("oxy_warn_state", "cust/t134/instruments/oxy_warn_state")

Cdref("in_cabin_temp", "cust/t134/instruments/in_cabin_temp")
Cdref("in_1_salon_temp", "cust/t134/instruments/in_1_salon_temp")
Cdref("in_2_salon_temp", "cust/t134/instruments/in_2_salon_temp")
Cdref("system_cabin_temp", "cust/t134/instruments/system_cabin_temp")
Cdref("system_1_salon_temp", "cust/t134/instruments/system_1_salon_temp")
Cdref("system_2_salon_temp", "cust/t134/instruments/system_2_salon_temp")

dr_f("pressure_diffential_psi", "sim/cockpit2/pressurization/indicators/pressure_diffential_psi")
dr_f("cabin_altitude_ft_set", "sim/cockpit2/pressurization/actuators/cabin_altitude_ft")
dr_f("cabin_altitude_ft_act", "sim/cockpit2/pressurization/indicators/cabin_altitude_ft")
dr_f("cabin_vvi_fpm", "sim/cockpit2/pressurization/indicators/cabin_vvi_fpm")
dr_f("altitude_ft_pilot", "sim/cockpit2/gauges/indicators/altitude_ft_pilot")
--dr_i("bleed_air_mode", "sim/cockpit2/pressurization/actuators/bleed_air_mode") -- in electro_syst.lua
dr_f("bleed_available_left", "sim/cockpit2/bleedair/indicators/bleed_available_left")
dr_f("bleed_available_right", "sim/cockpit2/bleedair/indicators/bleed_available_right")
dr_f("bleed_available_APU", "sim/cockpit2/bleedair/indicators/bleed_available_center")
dr_i("dump_to_altitude_on", "sim/cockpit2/pressurization/actuators/dump_to_altitude_on")
dr_f("outside_air_temp_degc", "sim/cockpit2/temperature/outside_air_temp_degc") 
dr_f_arr_get("ENGN_ITT_c_left", "sim/flightmodel/engine/ENGN_ITT_c", 1)
dr_f_arr_get("ENGN_ITT_c_right", "sim/flightmodel/engine/ENGN_ITT_c", 2)
dr_f("pack_right", "sim/cockpit2/bleedair/actuators/pack_right")
dr_f("pack_left", "sim/cockpit2/bleedair/actuators/pack_left")
dr_f("pack_center", "sim/cockpit2/bleedair/actuators/pack_center")
dr_f("cabin_vvi_fpm_set", "sim/cockpit2/pressurization/actuators/cabin_vvi_fpm") 

Cdr_i("agreg_on", "cust/t134/instruments/agreg_on")

tumbler = sasl.al.loadSample ("sounds/tumbler.wav")
sasl.al.setSampleGain (tumbler, 250)

local out_altitude = 0
local in_altitude_set = 0
local no_bleed_vent_state = 0
local bleed_available_all = 0
local temp_befor_vvr = 0
local temp_after_vvr = 0
local engn_average_temperature = 0
local sard_power_stt = false
local apu_air_stt = false
local temp_diff_InVVR = 0
local cond_system_temperature = 0
local all_cabin_warm = 0
local cockpit_warm_air = 0
local salon1_warm_air = 0
local salon2_warm_air = 0 
local cf_temp_cab = 0
local cf_temp_1 = 0
local cf_temp_2 = 0
local windshild_warm_air = 0

local oxygen_warn_lmp_count = 0

--[[local cond_system_temperature_var1 = 0
local cond_system_temperature_var2 = 0--]]

local cf_vvr = 0
local cf_tx = 0

set(in_cabin_temp, get(outside_air_temp_degc))
set(in_1_salon_temp, get(outside_air_temp_degc))
set(in_2_salon_temp, get(outside_air_temp_degc))

sasl.createCommand("SCS/t134/commands/cockpit_glass_warm_more", "Cockpit glass warm more")
cockpit_glass_warm_more = sasl.findCommand("SCS/t134/commands/cockpit_glass_warm_more")
function cock_gl_warm_more(phase)
	if phase == SASL_COMMAND_BEGIN then
	end
	if phase == SASL_COMMAND_CONTINUE then
		if get(cockpit_glass_warm_sw) == 0 then
			set(cockpit_glass_warm_sw, 1)
		end
		if get(electro_main_network_flag) == 1 then
			if get(cockpit_glass_warm_ratio) < 1 then
				set(cockpit_glass_warm_ratio, get(cockpit_glass_warm_ratio) + 0.005)
			else
				set(cockpit_glass_warm_ratio, 1)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(cockpit_glass_warm_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(cockpit_glass_warm_more, 1, cock_gl_warm_more)

sasl.createCommand("SCS/t134/commands/cockpit_glass_warm_less", "Cockpit glass warm less")
cockpit_glass_warm_less = sasl.findCommand("SCS/t134/commands/cockpit_glass_warm_less")
function cock_gl_warm_less(phase)
	if phase == SASL_COMMAND_BEGIN then
		
	end
	if phase == SASL_COMMAND_CONTINUE then
		if get(cockpit_glass_warm_sw) == 0 then
			set(cockpit_glass_warm_sw, -1)
		end
		if get(electro_main_network_flag) == 1 then
			if get(cockpit_glass_warm_ratio) > 0 then
				set(cockpit_glass_warm_ratio, get(cockpit_glass_warm_ratio) - 0.005)
			else
				set(cockpit_glass_warm_ratio, 0)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(cockpit_glass_warm_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(cockpit_glass_warm_less, 1, cock_gl_warm_less)

sasl.createCommand("SCS/t134/commands/bleed_air_on", "Main bleed air on")
bleed_air_on = sasl.findCommand("SCS/t134/commands/bleed_air_on")
function m_bleed_air_on(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(bleed_air_on_st, 1)
		if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(tumbler) then
          	sasl.al.playSample(tumbler)
        else sasl.al.pauseSample (tumbler)
           	sasl.al.stopSample(tumbler)
       	end 
	end
	if phase == SASL_COMMAND_CONTINUE then
		if get(electro_main_network_flag) == 1 then	
			set(air_damper_percent, get(air_damper_percent) + 0.0025)
			if get(bleed_air_on_st)	== 1 and bleed_available_all > 0 then -- ??
				if get(air_damper_percent) > 0.1 and (get(APU_bleed_air_onground_sw) ~= 1 and get(bleed_air_mode) ~= 4) then
					set(bleed_air_mode, 2)
				--else set(bleed_air_mode, 0)
				end
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(bleed_air_on_st, 0)
		if get(frame_rate_period) ~= 0 and not sasl.al.isSamplePlaying(tumbler) then
      		sasl.al.playSample(tumbler)
    	else sasl.al.pauseSample (tumbler)
       		sasl.al.stopSample(tumbler)
   		end 
	end 
	return 1 
end
sasl.registerCommandHandler(bleed_air_on, 1, m_bleed_air_on)

sasl.createCommand("SCS/t134/commands/bleed_air_off", "Main bleed air off")
bleed_air_off = sasl.findCommand("SCS/t134/commands/bleed_air_off")
function m_bleed_air_off(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(bleed_air_on_st, -1)
		sasl.al.playSample(tumbler, false)
    	sasl.al.setSampleGain (tumbler, 250)
	end
	if phase == SASL_COMMAND_CONTINUE then
		if get(electro_main_network_flag) == 1 then		
			set(air_damper_percent, get(air_damper_percent) - 0.0025)
			if get(bleed_air_on_st)	== -1 and get(bleed_air_mode) ~= 4 then
				if get(air_damper_percent) < 0.1 then
					set(bleed_air_mode, 0)
				end
			elseif get(bleed_air_on_st)	== -1 and get(bleed_air_mode) == 4 then
				set(bleed_air_mode, 4)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(bleed_air_on_st, 0)
		sasl.al.playSample(tumbler, false)
    	sasl.al.setSampleGain (tumbler, 250)
	end 
	return 1 
end
sasl.registerCommandHandler(bleed_air_off, 1, m_bleed_air_off)

sasl.createCommand("SCS/t134/commands/tx_oparete_warm", "Cooling system: TX operatinig")
tx_oparete_warm = sasl.findCommand("SCS/t134/commands/tx_oparete_warm")
function tx_ope_warm(phase)
--[[	if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(tx_sw) == 0 then
			set(tx_sw, 1)
		end
		 if get(electro_main_network_flag) == 1 then
			if get(tx_valve_ratio) > 0 then
				set(tx_valve_ratio, get(tx_valve_ratio) - 0.25) -- 0.1
			else
				set(tx_valve_ratio, 0)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(tx_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(tx_oparete_warm, 1, tx_ope_warm)

sasl.createCommand("SCS/t134/commands/tx_oparete_cool", "Cooling system: TX operatinig")
tx_oparete_cool = sasl.findCommand("SCS/t134/commands/tx_oparete_cool")
function tx_ope_cool(phase)
--[[	if phase == SASL_COMMAND_BEGIN then

	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(tx_sw) == 0 then
			set(tx_sw, 2)
		end
		 if get(electro_main_network_flag) == 1 then
		 	if get(vvr_valve_ratio) > 0.44 then
				if get(tx_valve_ratio) < 55 then
					set(tx_valve_ratio, get(tx_valve_ratio) + 0.25) -- 0.1
				else
					set(tx_valve_ratio, 55)
				end
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(tx_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(tx_oparete_cool, 1, tx_ope_cool)

sasl.createCommand("SCS/t134/commands/vvr_oparete_warm", "Cooling system: VVR operatinig")
vvr_oparete_warm = sasl.findCommand("SCS/t134/commands/vvr_oparete_warm")
function vvr_ope_warm(phase)
--[[	if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(vvr_sw) == 0 then
			set(vvr_sw, 1) 
		end
		 if get(electro_main_network_flag) == 1 then
			if get(vvr_valve_ratio) > 0 then
				set(vvr_valve_ratio, get(vvr_valve_ratio) - 0.0025) -- 0.001
			else
				set(vvr_valve_ratio, 0)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(vvr_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(vvr_oparete_warm, 1, vvr_ope_warm)

sasl.createCommand("SCS/t134/commands/vvr_oparete_cool", "Cooling system: VVR operatinig")
vvr_oparete_cool = sasl.findCommand("SCS/t134/commands/vvr_oparete_cool")
function vvr_ope_cool(phase)
--[[	if phase == SASL_COMMAND_BEGIN then

	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(vvr_sw) == 0 then
			set(vvr_sw, 2)
		end
		 if get(electro_main_network_flag) == 1 then
			if get(vvr_valve_ratio) < 0.45 then
				set(vvr_valve_ratio, get(vvr_valve_ratio) + 0.0025) --0.001
			else
				set(vvr_valve_ratio, 0.45)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(vvr_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(vvr_oparete_cool, 1, vvr_ope_cool)

sasl.createCommand("SCS/t134/commands/cockpit_warm_operate_cooling", "Warming system: cabin operatinig")
cockpit_warm_operate_cooling = sasl.findCommand("SCS/t134/commands/cockpit_warm_operate_cooling")
function cpt_warm_op_cool(phase)
--[[	if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(warm_cockpit_sw) == 0 then
			set(warm_cockpit_sw, 2) 
		end
		 if get(electro_main_network_flag) == 1 then
			if get(warm_cockpit_ratio) > 0 then
				set(warm_cockpit_ratio, get(warm_cockpit_ratio) - 0.005)
			else
				set(warm_cockpit_ratio, 0)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(warm_cockpit_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(cockpit_warm_operate_cooling, 1, cpt_warm_op_cool)

sasl.createCommand("SCS/t134/commands/cockpit_warm_operate_warming", "Warming system: cabin operatinig")
cockpit_warm_operate_warming = sasl.findCommand("SCS/t134/commands/cockpit_warm_operate_warming")
function cockpit_warm_oper_warm(phase)
--[[	if phase == SASL_COMMAND_BEGIN then

	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(warm_cockpit_sw) == 0 then
			set(warm_cockpit_sw, 1)
		end
		 if get(electro_main_network_flag) == 1 then
			if get(warm_cockpit_ratio) < 1 then --12 * get(air_damper_percent)
				set(warm_cockpit_ratio, get(warm_cockpit_ratio) + 0.005)
			else
				set(warm_cockpit_ratio, 1)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(warm_cockpit_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(cockpit_warm_operate_warming, 1, cockpit_warm_oper_warm)

sasl.createCommand("SCS/t134/commands/salon_1_warm_operate_cooling", "Warming system: cabin operatinig")
salon_1_warm_operate_cooling = sasl.findCommand("SCS/t134/commands/salon_1_warm_operate_cooling")
function salon1_warm_op_cool(phase)
--[[	if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(warm_salon1_sw) == 0 then
			set(warm_salon1_sw, 2) 
		end
		 if get(electro_main_network_flag) == 1 then
			if get(warm_salon1_ratio) > 0 then
				set(warm_salon1_ratio, get(warm_salon1_ratio) - 0.005)
			else
				set(warm_salon1_ratio, 0)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(warm_salon1_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(salon_1_warm_operate_cooling, 1, salon1_warm_op_cool)

sasl.createCommand("SCS/t134/commands/salon_1_warm_operate_warming", "Warming system: cabin operatinig")
salon_1_warm_operate_warming = sasl.findCommand("SCS/t134/commands/salon_1_warm_operate_warming")
function salon1_warm_oper_warm(phase)
--[[	if phase == SASL_COMMAND_BEGIN then

	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(warm_salon1_sw) == 0 then
			set(warm_salon1_sw, 1)
		end
		 if get(electro_main_network_flag) == 1 then
			if get(warm_salon1_ratio) < 1 then --12 * get(air_damper_percent)
				set(warm_salon1_ratio, get(warm_salon1_ratio) + 0.005)
			else
				set(warm_salon1_ratio, 1)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(warm_salon1_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(salon_1_warm_operate_warming, 1, salon1_warm_oper_warm)

sasl.createCommand("SCS/t134/commands/salon_2_warm_operate_cooling", "Warming system: cabin operatinig")
salon_2_warm_operate_cooling = sasl.findCommand("SCS/t134/commands/salon_2_warm_operate_cooling")
function salon2_warm_op_cool(phase)
--[[	if phase == SASL_COMMAND_BEGIN then
	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(warm_salon2_sw) == 0 then
			set(warm_salon2_sw, 2) 
		end
		 if get(electro_main_network_flag) == 1 then
			if get(warm_salon2_ratio) > 0 then
				set(warm_salon2_ratio, get(warm_salon2_ratio) - 0.005)
			else
				set(warm_salon2_ratio, 0)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(warm_salon2_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(salon_2_warm_operate_cooling, 1, salon2_warm_op_cool)

sasl.createCommand("SCS/t134/commands/salon_2_warm_operate_warming", "Warming system: cabin operatinig")
salon_2_warm_operate_warming = sasl.findCommand("SCS/t134/commands/salon_2_warm_operate_warming")
function salon2_warm_oper_warm(phase)
--[[	if phase == SASL_COMMAND_BEGIN then

	end--]]
	if phase == SASL_COMMAND_CONTINUE then
		if get(warm_salon2_sw) == 0 then
			set(warm_salon2_sw, 1)
		end
		 if get(electro_main_network_flag) == 1 then
			if get(warm_salon2_ratio) < 1 then --12 * get(air_damper_percent)
				set(warm_salon2_ratio, get(warm_salon2_ratio) + 0.005)
			else
				set(warm_salon2_ratio, 1)
			end
		end
	end
	if phase == SASL_COMMAND_END then
		set(warm_salon2_sw, 0)
	end 
	return 1 
end
sasl.registerCommandHandler(salon_2_warm_operate_warming, 1, salon2_warm_oper_warm)


function update()
	if get(frame_rate_period) ~= 0 then 
		--статусы по питанию и готовности
		if get(electro_main_network_flag) ~= 1 then
			set(air_damper_percent, 0)
			set(bleed_air_mode, 0)
			apu_air_stt = false
			set(no_bleed_vent_lamp, 0)
			set(dump_to_altitude_on, 0)
		else	
			if get(no_bleed_vent_sw) == 1 then
				no_bleed_vent_state = 1
				set(no_bleed_vent_lamp, 1)
				if get(air_damper_percent) > 0 then
					set(air_damper_percent, get(air_damper_percent) - 0.005)
				else
					set(air_damper_percent, 0)
				end
			else set(no_bleed_vent_lamp, 0)
				no_bleed_vent_state = 0
			end
			if get(cabin_hght) > 3000 then
				set(oxy_warn_state, 1)
				if oxygen_warn_lmp_count <= 1 then
					oxygen_warn_lmp_count = oxygen_warn_lmp_count + 0.025
					if oxygen_warn_lmp_count > 0 and oxygen_warn_lmp_count < 0.5 then
					 	set(oxygen_warn_lamp_pil, 1)
					else set(oxygen_warn_lamp_pil, 0)
					end
				else oxygen_warn_lmp_count = 0
				end
			else set(oxy_warn_state, 0)
				set(oxygen_warn_lamp_pil, 0)
			end

			if get(dump_to_altitude_sw) == 1 then
				set(dump_to_altitude_on, 1)
			else set(dump_to_altitude_on, 0)
			end

			if get(APU_bleed_air_onground_sw) == 1 then
				if no_bleed_vent_state == 0 then
					if get(APU_temp_set) > 50  and get(bleed_air_mode) == 4 then
						apu_air_stt = true
						set(pack_center, 1)
						set(APU_bleed_air_onground_lamp, 1)
					else set(APU_bleed_air_onground_lamp, 0) 
						apu_air_stt = false
						set(pack_center, 0)
					end
				else
					set(APU_bleed_air_onground_lamp, 0) 
					apu_air_stt = false
					set(pack_center, 0)
				end
			else apu_air_stt = false
				set(APU_bleed_air_onground_lamp, 0)
				set(pack_center, 0)
			end

			if get(emergency_115_state) == 1 then
				if get(air_press_syst_115_power_sw) == 1 then 
					sard_power_stt = true                        -- auto cond on
				else  sard_power_stt = false
				end
			else sard_power_stt = false
			end
		end
		
		if get(air_press_syst_115_power_sw) == 1 then
		set(all_salon_warm_sw, 1)
		end

		if get(no_bleed_vent_cup) == 0 then
			set(no_bleed_vent_sw, 0)
		end
				-- ограничение кф наддува
		if get(air_damper_percent) > 1 then
			set(air_damper_percent, 1)
		elseif get(air_damper_percent) < 0 then
			set(air_damper_percent, 0)
			set(air_consumption, 0)
		end
			-- кабин. вариометр в м\с
		if get(electro_onboard_flag) == 1 then
			set(cabin_vvi_mps, get(cabin_vvi_fpm) * 0.00508)
		else set(cabin_vvi_mps, 0)
		end

				-- переключение отбора двиг.\ВСУ
		if get(electro_main_network_flag) == 1 then	
			if no_bleed_vent_state == 0 then	
				if get(air_damper_percent) > 0.02 and get(bleed_air_mode) ~= 4 then
			 		set(bleed_air_mode, 2)
			 		set(pack_right, 1)
			 		set(pack_left, 1)
			 	elseif get(APU_temp_set) > 50 and get(APU_bleed_air_sw) == 1 then     --and get(apu_bleed) == 1
			 		set(bleed_air_mode, 4)
			 		set(pack_right, 0)
			 		set(pack_left, 0)
				end
				if get(bleed_air_mode) == 0 then
					set(pack_right, 0)
			 		set(pack_left, 0)
			 	end
			 else
			 	set(pack_right, 0)
			 	set(pack_left, 0)
			end
		else set(bleed_air_mode, 0)
			set(pack_right, 0)
		 	set(pack_left, 0)
		end

				-- расход воздуха
		if get(electro_main_network_flag) == 1 then
			if apu_air_stt == false then
				if get(bleed_air_mode) == 2 then 	
					if get(APU_bleed_air_SARD_air) > 0 then
						set(APU_bleed_air_SARD_air, get(APU_bleed_air_SARD_air) - 0.01)
						set(air_consumption, get(APU_bleed_air_SARD_air))
					else 
						set(APU_bleed_air_SARD_air, 0)
						if no_bleed_vent_state == 0 then	
							bleed_available_all = (get(bleed_available_right) + get(bleed_available_left)) / 2
							set(air_consumption, (bleed_available_all / 2.1) * get(air_damper_percent))
						else
							if get(air_consumption) > 0 then
								set(air_consumption, get(air_consumption) - 0.01)
							else
								set(air_consumption, 0)
							end
						end
					end
				elseif get(bleed_air_mode) == 4 then 
					if get(APU_bleed_air_SARD_air) > 0 then
						set(APU_bleed_air_SARD_air, get(APU_bleed_air_SARD_air) - 0.01)
						set(air_consumption, get(APU_bleed_air_SARD_air))
					else
						set(APU_bleed_air_SARD_air, 0) 
						set(air_consumption, 0)
					end
				else
					bleed_available_all = 0
				end
			else 
				if get(APU_bleed_air_SARD_air) < 2.2 then
					set(APU_bleed_air_SARD_air, get(APU_bleed_air_SARD_air) + 0.01)
				else set(APU_bleed_air_SARD_air, 2.2)
				end
				set(air_consumption, get(APU_bleed_air_SARD_air))
			end
			set(APU_bleed_air_consumers, get(APU_bleed_air_SARD_air))
		end

				-- УВПД
		out_altitude = get(altitude_ft_pilot) * 0.3048
		if get(cabin_hght) < 5000 then
			set(cabin_hght, get(cabin_altitude_ft_act) * 0.3048)
		else set(cabin_hght, 5000)
		end

		if get(pressure_diffential_psi) < 8.1 and get(altitude_ft_pilot) < 26575 then 	
			set(cabin_altitude_ft_set, get(cabin_press_set_ft))
			if get(cabin_diffnl_press) - (get(pressure_diffential_psi) * 0.07) > 0.001 then
				set(cabin_diffnl_press, get(cabin_diffnl_press) - 0.0001)
			elseif get(cabin_diffnl_press) - (get(pressure_diffential_psi) * 0.07) < -0.001 then
				set(cabin_diffnl_press, get(cabin_diffnl_press) + 0.0001)
			else
				set(cabin_diffnl_press, get(pressure_diffential_psi) * 0.07)
			end
			set(cabin_vvi_fpm_set, 0)
		else
			--set(cabin_diffnl_press, 0.57)                            --0.559997
			out_altitude = get(altitude_ft_pilot) * 0.3048
			Interp_in_altitude = selfInterpolator ({0, 7200, 7800, 8400, 9000, 10000, 11000, 12000}, {{0, 450, 750, 1050, 1300, 1700, 2100, 2450}})
			in_altitude_set = Interp_in_altitude.interpolate(out_altitude)

			if get(cabin_diffnl_press) - 0.57 > 0.001 then
				set(cabin_diffnl_press, get(cabin_diffnl_press) - 0.0001)
			elseif get(cabin_diffnl_press) - 0.57 < -0.001 then
				set(cabin_diffnl_press, get(cabin_diffnl_press) + 0.0001)
			else
				set(cabin_diffnl_press, 0.57)
			end

			if math.abs((in_altitude_set * 3.28) - get(cabin_press_set_ft)) > 0 then
				set(cabin_altitude_ft_set, in_altitude_set * 3.28)
			end
			if math.abs(get(cabin_altitude_ft_act) - get(cabin_altitude_ft_set)) < 0.5 then
				set(cabin_vvi_fpm_set, 0)
			else 
				set(cabin_vvi_fpm_set, 500)
			end
		end

		--------------- air cond syst ------------------
		if get(electro_main_network_flag) == 1 then
			engn_average_temperature = math.max(get(ENGN_ITT_c_left), get(ENGN_ITT_c_right))
			if not apu_air_stt  then --and get(bleed_air_mode) == 2 
				set(air_input_temperature, (get(outside_air_temp_degc) + engn_average_temperature) / 4)
			elseif apu_air_stt then 
				set(air_input_temperature, (get(outside_air_temp_degc) + get(APU_temp_set)) / 4) -- 6
			end
			
			if  apu_air_stt then
				temp_befor_vvr = get(air_input_temperature) 
			else
				temp_befor_vvr = get(air_input_temperature) * get(air_damper_percent)
			end
			temp_diff_InVVR = temp_befor_vvr * get(vvr_valve_ratio)
			temp_after_vvr = temp_befor_vvr - temp_diff_InVVR 
			if no_bleed_vent_state == 0 then	
				if not apu_air_stt then	
					if cond_system_temperature - ((temp_after_vvr - (get(tx_valve_ratio) * get(air_damper_percent))) * 0.9) > 0.5 then
						cond_system_temperature = cond_system_temperature - 0.5
					elseif ((temp_after_vvr - (get(tx_valve_ratio) * get(air_damper_percent))) * 0.9) - cond_system_temperature > 0.5 then
						cond_system_temperature = cond_system_temperature + 0.5
					else cond_system_temperature = (temp_after_vvr - (get(tx_valve_ratio) * get(air_damper_percent))) * 0.9
					end
				else
					if cond_system_temperature - ((temp_after_vvr - get(tx_valve_ratio) ) * 0.9) > 0.5 then
						cond_system_temperature = cond_system_temperature - 0.5
					elseif ((temp_after_vvr - get(tx_valve_ratio) ) * 0.9) - cond_system_temperature > 0.5 then
						cond_system_temperature = cond_system_temperature + 0.5
					else cond_system_temperature = (temp_after_vvr - get(tx_valve_ratio) ) * 0.9
					end
				end
			else
				if cond_system_temperature - get(outside_air_temp_degc) > 0.1 then
					cond_system_temperature = cond_system_temperature - 0.5
				elseif get(outside_air_temp_degc) - cond_system_temperature > 0.1 then
					cond_system_temperature = cond_system_temperature + 0.5
				else cond_system_temperature = get(outside_air_temp_degc)
				end
			end

			----------- Salon warm ---------------
			if apu_air_stt then
				set(warm_syst_bleedair, 12)
			elseif not apu_air_stt and get(bleed_air_mode) == 2 then
				set(warm_syst_bleedair, 12 * get(air_damper_percent))
			else
				if get(warm_syst_bleedair) > 0 then
					set(warm_syst_bleedair, get(warm_syst_bleedair) - 0.05)
				else
					set(warm_syst_bleedair, 0)
				end
			end
			if get(warm_syst_bleedair) > 12 then
				set(warm_syst_bleedair, 12)
			elseif get(warm_syst_bleedair) < 0 then
				set(warm_syst_bleedair, 0)
			end
															-- расход воздуха обогрев --
			if get(frame_rate_period) ~= 0 then 
				if get(all_salon_warm_sw) == 1 then
					if all_cabin_warm < get(warm_syst_bleedair) / 6 then
						all_cabin_warm = all_cabin_warm + 0.01
					else all_cabin_warm = get(warm_syst_bleedair) / 6
					end
					if windshild_warm_air < ((get(warm_syst_bleedair) / 5) * get(cockpit_glass_warm_ratio)) then
						windshild_warm_air = windshild_warm_air + 0.01
					elseif windshild_warm_air > ((get(warm_syst_bleedair) / 5) * get(cockpit_glass_warm_ratio)) then
						windshild_warm_air = windshild_warm_air - 0.01
					else
						windshild_warm_air = ((get(warm_syst_bleedair) / 5) * get(cockpit_glass_warm_ratio))
					end
					if cockpit_warm_air < ((get(warm_syst_bleedair) / 4) * get(warm_cockpit_ratio)) then
						cockpit_warm_air = cockpit_warm_air + 0.01
					elseif cockpit_warm_air > ((get(warm_syst_bleedair) / 4) * get(warm_cockpit_ratio)) then
						cockpit_warm_air = cockpit_warm_air - 0.01
					else
						cockpit_warm_air = ((get(warm_syst_bleedair) / 4) * get(warm_cockpit_ratio))
					end
					if salon1_warm_air < ((get(warm_syst_bleedair) / 4) * get(warm_salon1_ratio)) then
						salon1_warm_air = salon1_warm_air + 0.01
					elseif salon1_warm_air > ((get(warm_syst_bleedair) / 4) * get(warm_salon1_ratio)) then
						salon1_warm_air = salon1_warm_air - 0.01
					else
						salon1_warm_air = ((get(warm_syst_bleedair) / 4) * get(warm_salon1_ratio))
					end
					if salon2_warm_air < ((get(warm_syst_bleedair) / 3) * get(warm_salon2_ratio)) then
						salon2_warm_air = salon2_warm_air + 0.01
					elseif salon2_warm_air > ((get(warm_syst_bleedair) / 3) * get(warm_salon2_ratio)) then
						salon2_warm_air = salon2_warm_air - 0.01
					else
						salon2_warm_air = ((get(warm_syst_bleedair) / 3) * get(warm_salon2_ratio))
					end	
				else
					if all_cabin_warm > 0 then 
						all_cabin_warm = all_cabin_warm - 0.01
					else all_cabin_warm = 0
					end
					--[[if get(warm_syst_bleedair_full) > 0 then
						set(warm_syst_bleedair_full, get(warm_syst_bleedair_full) - 0.05)
					else set(warm_syst_bleedair_full, 0)
					end--]]
					if windshild_warm_air > 0 then
						windshild_warm_air = windshild_warm_air - 0.01
					elseif windshild_warm_air < 0 then
						windshild_warm_air = windshild_warm_air + 0.01
					else 
						windshild_warm_air = 0
					end
					if cockpit_warm_air > 0 then
						cockpit_warm_air = cockpit_warm_air - 0.01
					elseif cockpit_warm_air < 0 then
						cockpit_warm_air = cockpit_warm_air + 0.01
					else 
						cockpit_warm_air = 0
					end
					if salon1_warm_air > 0 then
						salon1_warm_air = salon1_warm_air - 0.01
					elseif salon1_warm_air < 0 then
						salon1_warm_air = salon1_warm_air + 0.01
					else
						salon1_warm_air = 0
					end
					if salon2_warm_air > 0 then
						salon2_warm_air = salon2_warm_air - 0.01
					elseif salon2_warm_air < 0 then
						salon2_warm_air = salon2_warm_air + 0.01
					else
						salon2_warm_air = 0
					end
				end
				set(system_windshild_warm_temp, temp_befor_vvr * windshild_warm_air / 3)
				set(system_cabin_temp, temp_befor_vvr * cockpit_warm_air / 3 + (get(in_cabin_temp))/8) -- 4 get(outside_air_temp_degc)+
				set(system_1_salon_temp, temp_befor_vvr * salon1_warm_air / 3 + (get(system_1_salon_temp))/8) --get(outside_air_temp_degc)+
				set(system_2_salon_temp, temp_befor_vvr * salon2_warm_air / 4 + (get(system_2_salon_temp))/8) --get(outside_air_temp_degc)+
				set(warm_syst_bleedair_full, cockpit_warm_air + salon1_warm_air + salon2_warm_air + all_cabin_warm + windshild_warm_air)
				
				if get(warm_cockpit_sw) == 3 and sard_power_stt then
					if get(cabin_temp_set_sw) > (get(in_cabin_temp) + 1) then  --2
						if get(warm_cockpit_ratio) < 1 then
							set(warm_cockpit_ratio, get(warm_cockpit_ratio) + 0.001)
						else set(warm_cockpit_ratio, 1)
						end
					elseif get(cabin_temp_set_sw) < (get(in_cabin_temp) - 1) then  --2
						if get(warm_cockpit_ratio) > 0 then
							set(warm_cockpit_ratio, get(warm_cockpit_ratio) - 0.001)
						else set(warm_cockpit_ratio, 0)
						end
					end
				end
				if get(warm_salon1_sw) == 3 and sard_power_stt then
					if get(salon1_temp_set_sw) - 1 > get(in_1_salon_temp) then  --2
						if get(warm_salon1_ratio) < 1 then
							set(warm_salon1_ratio, get(warm_salon1_ratio) + 0.001)
						else set(warm_salon1_ratio, 1)
						end
					elseif get(salon1_temp_set_sw) + 1 < get(in_1_salon_temp) then  --2
						if get(warm_salon1_ratio) > 0 then
							set(warm_salon1_ratio, get(warm_salon1_ratio) - 0.001)
						else set(warm_salon1_ratio, 0)
						end
					end
				end
				if get(warm_salon2_sw) == 3 and sard_power_stt then
					if get(salon2_temp_set_sw) > (get(in_2_salon_temp) + 1) then --2
						if get(warm_salon2_ratio) < 1 then
							set(warm_salon2_ratio, get(warm_salon2_ratio) + 0.001)
						else set(warm_salon2_ratio, 1)
						end
					elseif get(salon2_temp_set_sw) < (get(in_2_salon_temp) - 1) then --2
						if get(warm_salon2_ratio) > 0 then
							set(warm_salon2_ratio, get(warm_salon2_ratio) - 0.001)
						else set(warm_salon2_ratio, 0)
						end
					end
				end

				if sard_power_stt and no_bleed_vent_state == 0 then 
					if get(vvr_sw) == 3 then
						if get(condn_temp_set_sw) > cond_system_temperature - 1 then
							if get(vvr_valve_ratio) > 0 then
								set(vvr_valve_ratio, get(vvr_valve_ratio) - 0.001)
							else set(vvr_valve_ratio, 0)
							end
						elseif get(condn_temp_set_sw) < cond_system_temperature + 1 then
							if get(vvr_valve_ratio) < 0.45 then
								set(vvr_valve_ratio, get(vvr_valve_ratio) + 0.001)
							else set(vvr_valve_ratio, 0.45)
							end
						end
					end
					if get(tx_sw) == 3 then
						if get(condn_temp_set_sw) > cond_system_temperature - 1 then
							if get(tx_valve_ratio) > 0 then
								set(tx_valve_ratio, get(tx_valve_ratio) - 0.1)
							else set(tx_valve_ratio, 0)
							end
						elseif get(condn_temp_set_sw) < cond_system_temperature + 1 then
							if get(tx_valve_ratio) < 55 then
								set(tx_valve_ratio, get(tx_valve_ratio) + 0.1)
							else set(tx_valve_ratio, 55)
							end
						end
					end
				end
			end
			if get(frame_rate_period) ~= 0 then
				if	math.abs(math.abs(get(in_cabin_temp)) - math.abs(get(outside_air_temp_degc))) > 1 then
					set(in_cabin_temp, get(in_cabin_temp) + get(outside_air_temp_degc) / 200000)
				end
				if	math.abs(math.abs(get(in_1_salon_temp)) - math.abs(get(outside_air_temp_degc))) > 1 then
					set(in_1_salon_temp, get(in_1_salon_temp) + get(outside_air_temp_degc) / 200000)
				end
				if	math.abs(math.abs(get(in_2_salon_temp)) - math.abs(get(outside_air_temp_degc))) > 1 then
					set(in_2_salon_temp, get(in_2_salon_temp) + get(outside_air_temp_degc) / 200000)
				end
				if (not apu_air_stt and get(bleed_air_mode) == 2) or apu_air_stt then
					cf_temp_cab = math.abs(math.abs(get(in_cabin_temp)) - math.abs((cond_system_temperature + get(system_cabin_temp))))
					if cf_temp_cab > 0.5 then
						if get(in_cabin_temp) > cond_system_temperature + get(system_cabin_temp) then
							set(in_cabin_temp, get(in_cabin_temp) - cf_temp_cab / 10000)
						else
							set(in_cabin_temp, get(in_cabin_temp) + cf_temp_cab / 25000)
						end
					end
					cf_temp_1 = math.abs(math.abs(get(in_1_salon_temp)) - math.abs((cond_system_temperature + get(system_1_salon_temp))))
					if cf_temp_1 > 0.5 then
						if get(in_1_salon_temp) > cond_system_temperature + get(system_1_salon_temp) then
							set(in_1_salon_temp, get(in_1_salon_temp) - cf_temp_1 / 10000)
						else
							set(in_1_salon_temp, get(in_1_salon_temp) + cf_temp_1 / 25000)
						end
					end
					cf_temp_2 = math.abs(math.abs(get(in_2_salon_temp)) - math.abs((cond_system_temperature + get(system_2_salon_temp))))
					if cf_temp_2 > 0.5 then
						if get(in_2_salon_temp) > cond_system_temperature + get(system_2_salon_temp) then
							set(in_2_salon_temp, get(in_2_salon_temp) - cf_temp_2 / 10000)
						else
							set(in_2_salon_temp, get(in_2_salon_temp) + cf_temp_2 / 25000)
						end
					end
				end


--[[				set(in_cabin_temp, get(system_cabin_temp) / 100000 
					+ cond_system_temperature / 100000 
					+ get(outside_air_temp_degc) / 200000
					+ get(in_cabin_temp))
				set(in_1_salon_temp, get(system_1_salon_temp) / 1000000 --100 000 +
					+ cf_temp --cond_system_temperature / 100000 
					+ get(outside_air_temp_degc) / 200000 --200 000
					+ get(in_1_salon_temp))
				set(in_2_salon_temp, get(system_2_salon_temp) / 100000 
					+ cond_system_temperature / 100000 
					+ get(outside_air_temp_degc) / 200000 --200000
					+ get(in_2_salon_temp))--]]

				if get(system_temperature_galet) == 0 then
					if not apu_air_stt then	
						if no_bleed_vent_state == 0	then
							set(system_temperature, cond_system_temperature + ((1 - get(air_damper_percent)) * (get(in_2_salon_temp) ))) -- 
						else
							set(system_temperature, cond_system_temperature)
						end
					else
						cf_vvr = get(vvr_valve_ratio) / 0.45
						cf_tx = get(tx_valve_ratio) / 55
						if get(vvr_sw) ~= 3 then	
							set(system_temperature, cond_system_temperature + (((1 - cf_vvr) * get(in_2_salon_temp)) / 2) )
						else
							set(system_temperature, cond_system_temperature)
						end
						if get(tx_sw) ~= 3 then
							set(system_temperature, cond_system_temperature + (((1 - cf_tx) * get(in_2_salon_temp)) / 2) ) -- 2
						else
							set(system_temperature, cond_system_temperature)
						end
					end
				elseif get(system_temperature_galet) == 1 then
						set(system_temperature, get(system_1_salon_temp) 
						+ ((1 - get(air_damper_percent)) * (get(in_1_salon_temp) / 2)) 
						+ ((1 - get(warm_salon1_ratio)) * (get(in_1_salon_temp) / 2)) ) --																
				else
						set(system_temperature, get(system_2_salon_temp) 
						+ ((1 - get(air_damper_percent)) * (get(in_2_salon_temp) / 2))
						+ ((1 - get(warm_salon2_ratio)) * (get(in_2_salon_temp) / 2)) ) 
				end
			end

		end
	end

	--[[if apu_air_stt == true then
	  	sasl.logInfo("-----++++++ apu_air_stt : TRUE")	
    else
		sasl.logInfo("-----++++++ apu_air_stt : FALS")
	end--]]
--[[	sasl.logInfo("-----++++++ engn_average_temperature : " .. engn_average_temperature)--]]
	--[[sasl.logInfo("-----++++++ no_bleed_vent_state : " .. no_bleed_vent_state)
		
	sasl.logInfo("-----++++++ cond_system_temperature : " .. cond_system_temperature )--+ get(outside_air_temp_degc)
	sasl.logInfo("-----++++++ temp_befor_vvr : " .. temp_befor_vvr)
	sasl.logInfo("-----++++++ temp_diff_InVVR : " .. temp_diff_InVVR)
	sasl.logInfo("-----++++++ temp_after_vvr : " .. temp_after_vvr)--]]
	--sasl.logInfo("-----++++++ cond_system_temperature : " .. cond_system_temperature)
	--sasl.logInfo("-----++++++ salon1_warm_air : " .. salon1_warm_air)
	--sasl.logInfo("-----++++++ salon2_warm_air : " .. salon2_warm_air)

end

function onAirportLoaded()
	set(vvr_valve_ratio, 0.45)
	set(tx_valve_ratio, 55)
	set(pack_center, 0)
	set(in_1_salon_temp, get(outside_air_temp_degc))
	set(in_2_salon_temp, get(outside_air_temp_degc))
	cond_system_temperature = get(outside_air_temp_degc)
	set(system_1_salon_temp, get(outside_air_temp_degc))
	set(system_2_salon_temp, get(outside_air_temp_degc))
	if get(startup_running) == 1 then
		set(puls_siren_sw, 1)
	else set(puls_siren_sw, 0)
	end
	set(bleed_air_mode, 0)
end