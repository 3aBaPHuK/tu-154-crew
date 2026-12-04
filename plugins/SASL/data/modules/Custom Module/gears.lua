--dr_f_arr_get("tire_steer_command_deg", "sim/flightmodel2/gear/tire_steer_command_deg", )
--dr_i("override_wheel_steer", "sim/operation/override/override_wheel_steer")
--dr_f("flap1_deploy_ratio", "sim/flightmodel2/controls/flap1_deploy_ratio")
--dr_f("flap2_deploy_ratio", "sim/flightmodel2/controls/flap2_deploy_ratio")
dr_f("nw_steerdeg1", "sim/flightmodel/misc/rocket_mode")  -- 55
dr_f("nw_steerdeg2", "sim/flightmodel/misc/rocket_timeout")  -- 8.5
dr_i("nosewheel_steer_on", "sim/cockpit2/controls/nosewheel_steer_on") -- ???
Cdr_i("nweel_str_on", "cust/t134/control/nweel_str_on") -- knob animation
Cdr_i("nweel_stering_sys_arm", "cust/t134/control/nweel_stering_sys_arm") -- pilots sweetch
Cdr_i("nweel_state_flag", "cust/t134/control/nweel_state_flag")
Cdr_i("nweel_steer_on_lamp", "cust/t134/control/nweel_steer_on_lamp")
-- dr_f("tail_lock_rat", "sim/flightmodel/controls/tail_lock_rat")
-- dr_i("override_wheel_steer", "sim/operation/override/override_wheel_steer")

dr_i("gear_handle_down", "sim/cockpit2/controls/gear_handle_down")
--Cdref("gear_hdl_pos", "cust/t134/control/gear_hdl_pos") in gs_syst.lua
dr_f_arr_get("gear_dep_rat_n", "sim/flightmodel2/gear/deploy_ratio", 2)
Cdref("gear_dep_ratio_n_up", "cust/t134/control/gear_dep_ratio_n_up")

-- defineProperty("weel_angle1", globalPropertyf("sim/aircraft/gear/acf_nw_steerdeg1"))
-- defineProperty("weel_angle2", globalPropertyf("sim/aircraft/gear/acf_nw_steerdeg2"))

dr_f("weel_angle1", "sim/aircraft/gear/acf_nw_steerdeg1")
dr_f("weel_angle2", "sim/aircraft/gear/acf_nw_steerdeg2")

dr_i("better_push", "bp/started")

------------- comands------------
sasl.createCommand("SCS/t134/commands/noseweel_steering_on_exl_flp", "nose steering wheel turn 55 excluding flaps")
noseweel_steering_on_exl_flp = sasl.findCommand("SCS/t134/commands/noseweel_steering_on_exl_flp")
function ns_weel_st_on_exlflps(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(nweel_str_on, 1)
	end 
	if phase == SASL_COMMAND_CONTINUE then
		if get(nweel_stering_sys_arm) == 1 and get(onground_any) == 1 and get(main_gs_press) > 110 then
			set(nw_steerdeg1, 55) 
			set(nweel_state_flag, 1)
		end
	end
	if phase == SASL_COMMAND_END then
		set(nweel_str_on, 0)
		--set(nweel_state_flag, 1)
		if get(nweel_stering_sys_arm) == 1 and get(onground_any) == 1 and get(main_gs_press) > 110 then
			if get(groundspeed) < 8.33 then
				set(nw_steerdeg1, 55) 
			else set(nw_steerdeg1, 8.5)
			end
		end
	end
	return 1 
end
sasl.registerCommandHandler(noseweel_steering_on_exl_flp, 1, ns_weel_st_on_exlflps)

sasl.createCommand("SCS/t134/commands/noseweel_steering_on", "nose steering wheel turn 55")
noseweel_steering_on = sasl.findCommand("SCS/t134/commands/noseweel_steering_on")
function ns_weel_st_on(phase)
	if phase == SASL_COMMAND_BEGIN then
		set(nweel_str_on, 1)
	end 
	if phase == SASL_COMMAND_CONTINUE then
		if get(nweel_stering_sys_arm) == 1 and get(onground_any) == 1 and get(main_gs_press) > 110 then
			set(nw_steerdeg1, 55) 
			--set(nw_steerdeg2, 55)
			set(nweel_state_flag, 1)
		end
	end
	if phase == SASL_COMMAND_END then
		set(nweel_str_on, 0)
		set(nweel_state_flag, 0)
		if get(nweel_stering_sys_arm) == 1 and get(onground_any) == 1 and get(main_gs_press) > 110 then
			if get(flap1_deploy_ratio) == 0 and get(flap2_deploy_ratio) == 0 then
				set(nw_steerdeg1, 55) 
				--set(nw_steerdeg2, 55)
			else set(nw_steerdeg1, 8.5) 
				 --set(nw_steerdeg2, 8.5)
			end
		end
	end
	return 1 
end
sasl.registerCommandHandler(noseweel_steering_on, 1, ns_weel_st_on)

sasl.createCommand("SCS/t134/commands/gear_hndl_up", "gear handle up")
gear_hndl_up = sasl.findCommand("SCS/t134/commands/gear_hndl_up")
landing_gear_up = sasl.findCommand("sim/flight_controls/landing_gear_up")
function g_hand_up(phase)
	if phase == SASL_COMMAND_BEGIN then	
		if get(gear_hdl_pos) == 1 then
			set(gear_hdl_pos, 0)
		end
		if get(gear_hdl_pos) == 2 then
			set(gear_hdl_pos, 1)
		end
	end
	if phase == SASL_COMMAND_CONTINUE then

	end
	if phase == SASL_COMMAND_END then
		if get(gear_hdl_pos) == 0 then
			commandOnce(landing_gear_up)
		end
	end
	return 1 
end
sasl.registerCommandHandler(gear_hndl_up, 1, g_hand_up)

sasl.createCommand("SCS/t134/commands/gear_hndl_down", "gear handle down")
gear_hndl_down = sasl.findCommand("SCS/t134/commands/gear_hndl_down")
landing_gear_down = sasl.findCommand("sim/flight_controls/landing_gear_down")
function g_hand_down(phase)
	if phase == SASL_COMMAND_BEGIN then	
		if get(gear_hdl_pos) == 1 then
			set(gear_hdl_pos, 2)
		end
		if get(gear_hdl_pos) == 0 then
			set(gear_hdl_pos, 1)
		end
	end
	if phase == SASL_COMMAND_CONTINUE then

	end
	if phase == SASL_COMMAND_END then
		if get(gear_hdl_pos) == 2 then
			commandOnce(landing_gear_down)
		end
	end
	return 1 
end
sasl.registerCommandHandler(gear_hndl_down, 1, g_hand_down)





function update()
		set(gear_dep_ratio_n_up, get(gear_dep_rat_n) * -1)

		if get(main_gs_press) > 110 then
			-- if get(nweel_stering_sys_arm) ~= 0 then
				set(nosewheel_steer_on, 1)
                set(weel_angle1, 10) set(weel_angle2, 10)
				--set(tail_lock_rat, 1)
			-- else set(nosewheel_steer_on, 0)
				 --set(nw_steerdeg2, 8.5)
				-- set(tail_lock_rat, 0)
			end
	
			if (get(flap1_deploy_ratio) > 0.1 and get(flap2_deploy_ratio) > 0.1) and get(nweel_state_flag) == 0 and get(nweel_stering_sys_arm) ~= 0 then
				set(nw_steerdeg1, 8.5) 
				--set(nw_steerdeg2, 8.5)
			end
	
			-- if get(weel_angle1) == 55   then --and get(nw_steerdeg2) == 55
				-- set(nweel_steer_on_lamp, 1)
			-- else set(nweel_steer_on_lamp, 0)
			-- end 
		-- end 
		
		-- if get(nweel_str_on) == 1 and get(nweel_stering_sys_arm) == 1 and get(main_gs_press) >= 110 then
			-- set(nw_steerdeg1, 55)
		-- else
			-- set(nw_steerdeg1, 8.5)
		-- end
		
if get(main_gs_press) > 110 and get(nweel_str_on) == 1 then
set(weel_angle1, 55) set(weel_angle2, 55)
end

if get(main_gs_press) > 110 and get(nweel_str_on) == 0 and get(nweel_stering_sys_arm) == 1 then
 set(weel_angle1, 10) set(weel_angle2, 10)
 set(nweel_steer_on_lamp, 1)
end

if get(main_gs_press) > 110 and get(nweel_str_on) == 1 and get(nweel_stering_sys_arm) == 0 then
 set(weel_angle1, 10) set(weel_angle2, 10)
 set(nweel_steer_on_lamp, 0)
end

if get(nweel_stering_sys_arm) == 0 then
 set(nweel_steer_on_lamp, 0)
 end

end 

if get(better_push) == 1 then
print("better_push")
set(nosewheel_steer_on, 1)
end

function onAirportLoaded()
	--[[if get(gear_handle_down) == 0 then
		set(gear_hdl_pos, 0)
	end
	if get(gear_handle_down) == 1 then
		set(gear_hdl_pos, 2)
	end--]]
	set(gear_hdl_pos, 1)
	set(nosewheel_steer_on, 0)

end

