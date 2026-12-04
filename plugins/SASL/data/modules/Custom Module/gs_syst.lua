--include "vc_instruments"
dr_i("rel_flap_act", "sim/operation/failures/rel_flap_act") 
dr_i("rel_gear_act", "sim/operation/failures/rel_gear_act")
dr_i("rel_lbrakes", "sim/operation/failures/rel_lbrakes")
dr_i("rel_rbrakes", "sim/operation/failures/rel_rbrakes")

--dr_f_arr_get("deploy_ratio_n", "sim/flightmodel2/gear/deploy_ratio", 1) -- in systems.lua
--dr_f_arr_get("deploy_ratio_1", "sim/flightmodel2/gear/deploy_ratio", 2) -- in systems.lua
--dr_f_arr_get("deploy_ratio_2", "sim/flightmodel2/gear/deploy_ratio", 3) -- in systems.lua

dr_f("left_brake_ratio", "sim/cockpit2/controls/left_brake_ratio")
dr_f("right_brake_ratio", "sim/cockpit2/controls/right_brake_ratio")
dr_f("parking_brake_ratio", "sim/cockpit2/controls/parking_brake_ratio")

--[[dr_f("flap1_deploy_ratio", "sim/flightmodel2/controls/flap1_deploy_ratio")
dr_f("flap2_deploy_ratio", "sim/flightmodel2/controls/flap2_deploy_ratio")--]]

Cdref("gear_hdl_pos", "cust/t134/control/gear_hdl_pos") -- 0 = up 1 = neutrl 2 = down

Cdr_i("deploy_nose_greenlight", "cust/t134/instruments/deploy_nose_greenlight")   -- gear
Cdr_i("deploy_nose_redlight", "cust/t134/instruments/deploy_nose_redlight")  -- gear
Cdr_i("deploy_LH_greenlight", "cust/t134/instruments/deploy_LH_greenlight")  -- gear
Cdr_i("deploy_LH_redlight", "cust/t134/instruments/deploy_LH_redlight")  -- gear
Cdr_i("deploy_RH_greenlight", "cust/t134/instruments/deploy_RH_greenlight")  -- gear
Cdr_i("deploy_RH_redlight", "cust/t134/instruments/deploy_RH_redlight")  -- gear -- 

Cdref("main_gs_press", "cust/t134/hydraulic/main_gs_press")
Cdref("brake_gs_press", "cust/t134/hydraulic/brake_gs_press")
Cdref("emergency_brake_gs_press", "cust/t134/hydraulic/emergency_brake_gs_press")
Cdref("autunom_gs_press", "cust/t134/hydraulic/autunom_gs_press")

Cdref("main_gs_press_manometer", "cust/t134/hydraulic/main_gs_press_manometer")
Cdref("brake_gs_press_manometer", "cust/t134/hydraulic/brake_gs_press_manometer")
Cdref("emergency_brake_gs_press_manometer", "cust/t134/hydraulic/emergency_brake_gs_press_manometer")
Cdref("autunom_gs_press_manometer", "cust/t134/hydraulic/autunom_gs_press_manometer")

Cdr_i("spo_4_ON", "cust/t134/hydraulic/spo_4_ON")

--Cdr_i("brake_gs_pupm_ON", "cust/t134/hydraulic/brake_gs_pupm_ON") -- in electro_syst.lua

                  ------------ SW KNBs --------------
Cdr_i("brake_gs_pump_manual", "cust/t134/hydraulic/brake_gs_pump_manual")
Cdref("brake_gs_accum_charg", "cust/t134/hydraulic/brake_gs_accum_charg")
Cdr_i("autunom_gs_on_sw", "cust/t134/hydraulic/autunom_gs_on_sw")
Cdr_i("ruder_boost_gs_on_sw", "cust/t134/hydraulic/ruder_boost_gs_on_sw")

                 ----------- lamps -------------
Cdr_i("brake_gs_low", "cust/t134/hydraulic/brake_gs_low")
Cdr_i("autunom_gs_low", "cust/t134/hydraulic/autunom_gs_low")
Cdr_i("emergency_brake_gs_low", "cust/t134/hydraulic/emergency_brake_gs_low")
Cdr_i("main_gs_low", "cust/t134/hydraulic/main_gs_low")

Cdr_i("gs_accum_cb", "cust/t134/hydraulic/gs_accum_cb")

---- Ручка шасси -----

gear_command_up = findCommand("sim/flight_controls/landing_gear_up")
gear_command_down = findCommand("sim/flight_controls/landing_gear_down")
gear_toggle = findCommand("sim/flight_controls/landing_gear_toggle")

-- defineProperty("gear1_deploy", globalPropertyf("sim/aircraft/parts/acf_gear_deploy[0]"))  -- deploy of front gear

dr_f("gear1_deploy", "sim/flightmodel/movingparts/gear1def")

defineProperty("gear_handle_1", globalPropertyi("sim/cockpit/switches/gear_handle_status"))
defineProperty("gear_handle_2", globalPropertyi("sim/cockpit2/controls/gear_handle_down"))

---- Ручка шасси -----

local flg_mn_gs = 0
local flg_brk_gs = 0
local flg_emrg_brk_gs = 0
local flg_autunom_gs = 0
local reload_parkbrk_gs = 0

local lb_cf_press = 0
local rb_cf_press = 0
local allb_cf_press = 0
local flg_brk_gs_pump = 0

local chrg_anm_gs_fl = 0

set(gear1_deploy, 1)

local fake_command = false -- this is for fixing X-Plane gear bug. (X-Plane does't have 3 position gear handler)



function up_press(init_press_up, tar_press_up, up_cf_up)
	if flg_mn_gs == 0 then
		if get(init_press_up) < tar_press_up then
			set(init_press_up, get(init_press_up) + up_cf_up)
		else set(init_press_up, tar_press_up)
		end
	end
end

function dwn_press(init_press, tar_press, up_cf)
	if flg_mn_gs == 1 then
		if get(init_press) > tar_press then
			set(init_press, get(init_press) - up_cf)
		else set(init_press, tar_press)
		end
	end
end

function up_press_brk_GS(init_press_up, tar_press_up, up_cf_up)
	if flg_brk_gs == 0 then
		if get(init_press_up) < tar_press_up then
			set(init_press_up, get(init_press_up) + up_cf_up)
			--set(brake_gs_pupm_ON, 1)
		end
		if get(init_press_up) >= tar_press_up then
			set(init_press_up, tar_press_up)
			--set(brake_gs_pupm_ON, 0)
		end
	end
end

function dwn_press_brk_GS(init_press, tar_press, up_cf)
	if flg_brk_gs == 1 then
		if get(init_press) > tar_press then
			set(init_press, get(init_press) - up_cf)
		else set(init_press, tar_press)
		end
	end
end

function up_press_emrg_brk(init_press_up, tar_press_up, up_cf_up)
	if flg_emrg_brk_gs == 0 then
		if get(init_press_up) < tar_press_up and get(brake_gs_press) > 2 then
			set(init_press_up, get(init_press_up) + up_cf_up)
			set(brake_gs_press, get(brake_gs_press) - 0.1)
		end
		if get(init_press_up) >= tar_press_up then
			set(init_press_up, tar_press_up)
		end
		end
end

function dwn_press_emrg_brk(init_press, tar_press, up_cf)
	if flg_emrg_brk_gs == 1 then
		if get(init_press) > tar_press then
			set(init_press, get(init_press) - up_cf)
		else set(init_press, tar_press)
		end
	end
end

function up_press_atnm_gs(init_press_up, tar_press_up, up_cf_up)
	if flg_autunom_gs == 0 then
		if get(init_press_up) < tar_press_up then
			set(init_press_up, get(init_press_up) + up_cf_up)
		end
		if get(init_press_up) >= tar_press_up then
			set(init_press_up, tar_press_up)
		end
	end
end

function dwn_press_atnm_gs(init_press, tar_press, up_cf)
	if flg_autunom_gs == 1 then
		if get(init_press) > tar_press then
			set(init_press, get(init_press) - up_cf)
		else set(init_press, tar_press)
		end
	end
end

sasl.createCommand("SCS/t134/commands/emr_brk_gs_accum_charg", "Charging the hydraulic emergency brake accumulators ")
emr_brk_gs_accum_charg = sasl.findCommand("SCS/t134/commands/emr_brk_gs_accum_charg")
function emr_brk_acc_chrg(phase)
		if phase == SASL_COMMAND_CONTINUE then
				-- set(brake_gs_pump_manual, 1)
				set(brake_gs_accum_charg, 1)
				
		end
		if phase == SASL_COMMAND_END then
				set(brake_gs_accum_charg, 0)
				-- set(brake_gs_pump_manual, 0)
		end
	return 1 
end
sasl.registerCommandHandler(emr_brk_gs_accum_charg, 1, emr_brk_acc_chrg)

sasl.createCommand("SCS/t134/commands/gs_pump_manual_on", "Brakes HS: hydraulic pump manual activation")
gs_pump_manual_on = sasl.findCommand("SCS/t134/commands/gs_pump_manual_on")
function gsPump_man_on(phase)
		if phase == SASL_COMMAND_CONTINUE then
				set(brake_gs_pump_manual, 1)		
		end
		if phase == SASL_COMMAND_END then
			set(brake_gs_pump_manual, 0)
		end
	return 1 
end
sasl.registerCommandHandler(gs_pump_manual_on, 1, gsPump_man_on)

---- Ручка шасси -----

function gear_up_handler(phase)
	if 0 == phase then
		if get(gear_hdl_pos) > 0 then set(gear_hdl_pos, get(gear_hdl_pos) - 1) end
		--[[if get(gear_hdl_pos) ~= -1 then set(gear_hdl_pos, -1)
		else set(gear_hdl_pos, 0) end--]]
		if get(gear_hdl_pos) == 0 then
		set(gear_handle_1, 0)
		set(gear_handle_2, 0)
		end
		if get(gear_hdl_pos) < 0 then
		set(gear_hdl_pos, 0)
		end
	end
	return 0
end

function gear_down_handler(phase)
	if 0 == phase then
		if get(gear_hdl_pos) < 2 then set(gear_hdl_pos, get(gear_hdl_pos) + 1) end
		--[[if get(gear_hdl_pos) ~= 1 then set(gear_hdl_pos, 1)
		else set(gear_hdl_pos, 0) end--]]
		if get(gear_hdl_pos) == 2 then
		set(gear_handle_1, 1)
		set(gear_handle_2, 1)
		end
		if get(gear_hdl_pos) > 2 then
		set(gear_hdl_pos, 2)
		end
	end
	return 0
end

function gear_toggle_handler(phase)
	if 0 == phase then
		if get(gear_hdl_pos) ~= 1 then
			if get(gear_hdl_pos) == 2 then
				set(gear_handle_1, 1)
				set(gear_handle_2, 1)
			elseif get(gear_hdl_pos) == 0 then
				set(gear_handle_1, 0)
				set(gear_handle_2, 0)
			end
			set(gear_hdl_pos, 1)
		else
			if get(gear1_deploy) > 0.7 then
				set(gear_hdl_pos, 0)
				set(gear_handle_1, 0)
				set(gear_handle_2, 0)
			elseif get(gear1_deploy) < 0.3 then
			print("<0.3")
				set(gear_hdl_pos, 2)
				set(gear_handle_1, 1)
				set(gear_handle_2, 1)
			end
		end

	
	end
	return 0
end

registerCommandHandler(gear_command_up, 0, gear_up_handler)
registerCommandHandler(gear_command_down, 0, gear_down_handler)
registerCommandHandler(gear_toggle, 0, gear_toggle_handler)



---- Ручка шасси -----
										                                   
function update()                         -- TODO: разряд акб при включении насосов торм. системы!!!! 



	if get(main_gs_press) < 170 then
		set(rel_flap_act, 6)
		set(rel_gear_act, 6)
	else set(rel_flap_act, 0)
		set(rel_gear_act, 0)
	end

	if get(frame_rate_period) ~= 0 then
		
		if get(electro_onboard_flag) == 1 then
			set(spo_4_ON, 1)
		else set(spo_4_ON, 0)
		end

		if get(spo_4_ON) == 1 then
			set(main_gs_press_manometer, get(main_gs_press))
			set(brake_gs_press_manometer, get(brake_gs_press))
			set(emergency_brake_gs_press_manometer, get(emergency_brake_gs_press))
			set(autunom_gs_press_manometer, get(autunom_gs_press))
		else set(main_gs_press_manometer, -0.1)
			set(brake_gs_press_manometer, -0.1)
			set(emergency_brake_gs_press_manometer, -0.1)
			set(autunom_gs_press_manometer, -0.1)
		end
              ----------------- main GS ---------
		if get(electro_onboard_flag) == 1 then
			if get(main_gs_press) < 190 then
				set(main_gs_low, 1)
			else set(main_gs_low, 0)
			end
		else set(main_gs_low, 0)
		end

		if get(ENGN_LH_speed) > 55 or get(ENGN_RH_speed) > 55 then
			if get(gear_hdl_pos) == 1 then
				if flg_mn_gs == 1 then
					flg_mn_gs = 0
				end
				up_press(main_gs_press, 225, 0.25)
			elseif get(gear_hdl_pos) == 2 then
				if flg_mn_gs == 0 then
					flg_mn_gs = 1
				end
				dwn_press(main_gs_press, 195, 0.25)
			elseif get(gear_hdl_pos) == 0 then
				if flg_mn_gs == 0 then
					flg_mn_gs = 1
				end
				dwn_press(main_gs_press, 200, 0.25)
				if get(electro_onboard_flag) == 0 then
        			if flg_brk_gs == 0 then
						flg_brk_gs = 1
					end
				dwn_press(brake_gs_press, 200, 0.1)
				end
			end
		elseif get(ENGN_LH_speed) < 55 and get(ENGN_RH_speed) < 55 then
				if flg_mn_gs == 0 then
					flg_mn_gs = 1
				end
			dwn_press(main_gs_press, 2, 0.1)
		end

--[[		if get(flap1_deploy_ratio) > 0 and get(flap1_deploy_ratio) <= 1 then
			if flg_mn_gs == 0 then
				flg_mn_gs = 1
			end
			local cf_gs_dn = 225 - (get(flap1_deploy_ratio) * 10)
			dwn_press(main_gs_press, cf_gs_dn, 0.5)

		end
		if get(flap1_deploy_ratio) == 0 then
			if flg_mn_gs == 1 then
				flg_mn_gs = 0
			end
			up_press(main_gs_press, 225, 0.25)
		end--]]
          ------------ Brake GS ----------------
		if get(electro_onboard_flag) == 1 then
			if get(brake_gs_press) < 140 then
				set(brake_gs_low, 1)           --------- LAMP
			else set(brake_gs_low, 0)
			end
		else set(brake_gs_low, 0)
		end
        if get(brake_gs_press) > 140 then
        	set(rel_rbrakes, 0) set(rel_lbrakes, 0)                                   
        	lb_cf_press = get(left_brake_ratio) / 35
        	rb_cf_press = get(right_brake_ratio) / 35
        	if get(parking_brake_ratio) < 0.99 then
        		allb_cf_press = get(parking_brake_ratio) / 7
        	end
        	if get(left_brake_ratio) > 0.1 then
        		if flg_brk_gs == 0 then
					flg_brk_gs = 1
				end
				dwn_press_brk_GS(brake_gs_press, 2, lb_cf_press)
				--sasl.logInfo("++++++++++++++++++++++++++ left brakes : "..lb_cf_press.." ++++ ")
			end
			if get(parking_brake_ratio) > 0.01 then
				if flg_brk_gs == 0 then
					flg_brk_gs = 1
				end
				dwn_press_brk_GS(brake_gs_press, 2, allb_cf_press)          -- ????????????????????????????????
				--sasl.logInfo("++++++++++++++++++++++++++ all brakes : "..allb_cf_press.." ++++ ")
			end
		elseif get(brake_gs_press) < 140 and reload_parkbrk_gs == 0 then
		 	if get(parking_brake_ratio) == 1 then
				set(rel_rbrakes, 0) set(rel_lbrakes, 0)
			else reload_parkbrk_gs = 1
			end
		else set(rel_rbrakes, 6) set(rel_lbrakes, 6)
		end

        if get(electro_onboard_flag) == 1 then
        	if get(brake_gs_pump_manual) == 1 and get(gs_accum_cb) == 1 then
        		set(brake_gs_pupm_ON, 1)
        		if flg_brk_gs == 1 then
					flg_brk_gs = 0
				end
				if get(brake_gs_accum_charg) == 0 then
					up_press_brk_GS(brake_gs_press, 210, 0.5)
				else up_press_brk_GS(brake_gs_press, 210, 0.3) --0.169
				end
			else set(brake_gs_pupm_ON, 0)
			end
			if (get(brake_gs_press) > 40 and get(brake_gs_press) <= 170) and 
				get(brake_gs_pump_manual) == 0 then
        		set(brake_gs_pupm_ON, 1)
        		flg_brk_gs_pump = 1
        	end
        	if flg_brk_gs_pump == 1 then
        		if flg_brk_gs == 1 then
					flg_brk_gs = 0
				end
				up_press_brk_GS(brake_gs_press, 210, 0.5)
			end
			if get(brake_gs_press) == 210 then
				flg_brk_gs_pump = 0
				set(brake_gs_pupm_ON, 0)
			end

        	--[[if (get(brake_gs_press) > 40 and get(brake_gs_press) <= 170) or 
        		(get(brake_gs_pump_manual) == 1 and get(brake_gs_accum_charg) == 0)  then
        		flg_brk_gs_pump = 1
        	end
        	if flg_brk_gs_pump == 1 then
        		if flg_brk_gs == 1 then
					flg_brk_gs = 0
				end
				up_press_brk_GS(brake_gs_press, 210, 0.5)
			end
			if get(brake_gs_press) == 210 then
				flg_brk_gs_pump = 0
			end--]]
        end

        if get(electro_onboard_flag) == 0 then
        		if flg_brk_gs == 0 then
					flg_brk_gs = 1
				end
			dwn_press_brk_GS(brake_gs_press, 1, 0.1)
		end

              ---------- Emergency brake ----------
        if get(electro_onboard_flag) == 1 then
			if get(emergency_brake_gs_press) < 170 then
				set(emergency_brake_gs_low, 1)
			else set(emergency_brake_gs_low, 0)
			end

			if get(brake_gs_accum_charg) == 1 then
				if flg_brk_gs == 0 then
					flg_brk_gs = 1
				end
				if get(emergency_brake_gs_press) < 210 then
					dwn_press_brk_GS(brake_gs_press, 1, 0.35) -- 0.17
				end
				if flg_emrg_brk_gs == 1 then
					flg_emrg_brk_gs = 0
				end
				up_press_emrg_brk(emergency_brake_gs_press, 210, 0.4) -- 0.4
			end
		else set(emergency_brake_gs_low, 0)
			if flg_emrg_brk_gs == 0 then
				flg_emrg_brk_gs = 0
			end
			dwn_press_emrg_brk(emergency_brake_gs_press, 1, 0.1)
		end

        ------------- Autunom gs ------------------
        if get(electro_onboard_flag) == 1 then
        	if get(autunom_gs_press) < 40 then
        		set(autunom_gs_low, 1)
        	else set(autunom_gs_low, 0)
        	end
        	if get(autunom_gs_on_sw) == -1 then
	        	if chrg_anm_gs_fl == 0 then	
	        		if flg_autunom_gs == 1 then
						flg_autunom_gs = 0
					end
	        		up_press_atnm_gs(autunom_gs_press, 111, 0.1)  --75, 0.05
	        	end
        	end
        	if get(autunom_gs_on_sw) == 0 then
        		if flg_autunom_gs == 0 then
					flg_autunom_gs = 1
				end
				dwn_press_atnm_gs(autunom_gs_press, 0, 0.025)
        	end
        	if get(ruder_boost_gs_on_sw) == 0 and get(autunom_gs_on_sw) == -1  then
	        	if chrg_anm_gs_fl == 0 then	
	        		if math.abs(get(yoke_heading_ratio)) > 0.1 then
	        			if flg_autunom_gs == 0 then
							flg_autunom_gs = 1
						end
						dwn_press_atnm_gs(autunom_gs_press, 0, 0.25)
						if get(autunom_gs_press) < 76 then
		        			chrg_anm_gs_fl = 1
		        		end
	        		end
	        	end
        	end
        	if chrg_anm_gs_fl == 1 and get(autunom_gs_on_sw) ~= 0 and get(ruder_boost_gs_on_sw) == 0 then
        		if get(autunom_gs_press) > 76 then
        			if flg_autunom_gs == 0 then
						flg_autunom_gs = 1
					end
					dwn_press_atnm_gs(autunom_gs_press, 76, 0.025)
				elseif get(autunom_gs_press) < 76 then
					if flg_autunom_gs == 1 then
						flg_autunom_gs = 0
					end
	        		up_press_atnm_gs(autunom_gs_press, 76, 0.025)
	        	else
	        		set(autunom_gs_press, 76)
        		end
        	end
        else  set(autunom_gs_low, 0)
        	if flg_autunom_gs == 0 then
				flg_autunom_gs = 1
			end
			dwn_press_atnm_gs(autunom_gs_press, 0, 0.05)
        end
	end
	
--	sasl.logInfo("chrg_anm_gs_fl : " .. chrg_anm_gs_fl) 

if get(main_gs_press) > 120 and (get(autunom_gs_on_sw) == 1 or get(autunom_gs_on_sw) == 0) then

set(autunom_gs_press, get(autunom_gs_press) - 0.1)
set(autunom_gs_low, 0)
end

if get(autunom_gs_press) < 0 then
set(autunom_gs_press, 0)
end

set(brake_gs_press, get(brake_gs_press) - 0.0015)
set(emergency_brake_gs_press, get(emergency_brake_gs_press) -  0.0001)

if get(emergency_brake_gs_press) < 0 then
set(emergency_brake_gs_press, 0)
end

if get(brake_gs_press) < 0 then
set(brake_gs_press, 0)
end

end

              
function onAirportLoaded()
	set(rel_rbrakes, 0) set(rel_lbrakes, 0)
	if get(startup_running) == 1 then
		set(autunom_gs_on_sw, 1)
		set(ruder_boost_gs_on_sw, 1)
		set(main_gs_press, 225)
		set(brake_gs_press, 210)
		set(emergency_brake_gs_press, 210)
		set(autunom_gs_press, 75)
	else set(autunom_gs_on_sw, 0)
		set(ruder_boost_gs_on_sw, 0)
		set(main_gs_press, 0)
		set(brake_gs_press, 0)
		set(emergency_brake_gs_press, 0)
		set(autunom_gs_press, 0)
	end
end