--dr_f_arr_get("left_ENGN_N2", "sim/flightmodel/engine/ENGN_N2_", 1)
--dr_f_arr_get("right_ENGN_N2", "sim/flightmodel/engine/ENGN_N2_", 2) -- todo check dref in .obj
Cdref("engn_n2_left", "cust/t134/engine_sys/engn_n2_left")
Cdref("engn_n2_right", "cust/t134/engine_sys/engn_n2_right")
Cdr_i("PRT_LH", "cust/t134/engine_sys/PRT_LH")  -- 0 is on, 1-off
Cdr_i("PRT_RH", "cust/t134/engine_sys/PRT_RH")
Cdr_i("PRT_LH_cover", "cust/t134/engine_sys/PRT_LH_cover")
Cdr_i("PRT_RH_cover", "cust/t134/engine_sys/PRT_RH_cover")
Cdr_i("PRT_LH_lamp", "cust/t134/engine_sys/PRT_LH_lamp")
Cdr_i("PRT_RH_lamp", "cust/t134/engine_sys/PRT_RH_lamp")
Cdr_i("PRT_LH_flag", "cust/t134/engine_sys/PRT_LH_flag")
Cdr_i("PRT_RH_flag", "cust/t134/engine_sys/PRT_RH_flag")
Cdref("engn_cutoff_left", "cust/t134/engine_sys/engn_cutoff_left")
Cdref("engn_cutoff_right", "cust/t134/engine_sys/engn_cutoff_right")
dr_f_arr_get("mixture_ratio_left", "sim/cockpit2/engine/actuators/mixture_ratio", 1)
dr_f_arr_get("mixture_ratio_right", "sim/cockpit2/engine/actuators/mixture_ratio", 2)
Cdr_i("left_ENGN_runing", "cust/t134/engine_sys/left_ENGN_runing")
Cdr_i("right_ENGN_runing", "cust/t134/engine_sys/right_ENGN_runing")
Cdr_i("APD_left", "cust/t134/engine_sys/APD_left")
Cdr_i("APD_right", "cust/t134/engine_sys/APD_right")
------------ Fire ------------
Cdr_i("fire_engn_LH_lamp", "cust/t134/engine_sys/fire_engn_LH_lamp")
Cdr_i("fire_engn_RH_lamp", "cust/t134/engine_sys/fire_engn_RH_lamp")
Cdr_i("fire_APU_lamp", "cust/t134/engine_sys/fire_APU_lamp")
Cdr_i("fire_test_lamp", "cust/t134/engine_sys/fire_test_lamp")
Cdr_i("fire_ready_1_lamp", "cust/t134/engine_sys/fire_ready_1_lamp")
Cdr_i("fire_ready_2_lamp", "cust/t134/engine_sys/fire_ready_2_lamp")
Cdr_i("fire_ready_3_lamp", "cust/t134/engine_sys/fire_ready_3_lamp")
Cdr_i("fire_system_arm_sw", "cust/t134/engine_sys/fire_system_arm_sw")
dr_i_arr_get("engine_1_fires", "sim/cockpit2/annunciators/engine_fires", 1)
dr_i_arr_get("engine_2_fires", "sim/cockpit2/annunciators/engine_fires", 2)
dr_i("rel_apu_fire", "sim/operation/failures/rel_apu_fire")   -- 0 - 6

dr_f("acf_max_EGT", "sim/aircraft/engine/acf_max_EGT")
dr_i_arr_get("left_ENGN_N1", "sim/flightmodel/engine/ENGN_N1_", 1) 
dr_i_arr_get("right_ENGN_N1", "sim/flightmodel/engine/ENGN_N1_", 2)
dr_f("temperature_ambient_c", "sim/weather/temperature_ambient_c")
-------------- firewall -----------------
--[[dr_i("firewall_closed_left", "sim/cockpit2/fuel/firewall_closed_left")
dr_i("firewall_closed_right", "sim/cockpit2/fuel/firewall_closed_right")--]] --in systems.lua
Cdr_i("firewall_left_cup", "cust/t134/engine_sys/firewall_left_cup")
Cdr_i("firewall_right_cup", "cust/t134/engine_sys/firewall_right_cup")
Cdr_i("firewall_left_sw", "cust/t134/engine_sys/firewall_left_sw")
Cdr_i("firewall_right_sw", "cust/t134/engine_sys/firewall_right_sw")
dr_i("auto_crossfeed", "sim/cockpit2/fuel/auto_crossfeed") -- 0=Off 1=Auto 2=On cross-feed to both engines.
Cdr_i("cross_feed_cup", "cust/t134/engine_sys/cross_feed_cup")
Cdr_i("cross_feed_sw", "cust/t134/engine_sys/cross_feed_sw")
--[[Cdr_i("firewall_left_lamp", "cust/t134/engine_sys/firewall_left_lamp")
Cdr_i("firewall_right_lamp", "cust/t134/engine_sys/firewall_right_lamp")
Cdr_i("cross_feed_cup", "cust/t134/engine_sys/cross_feed_lamp")--]]
---------------- EGT/PRT------------------
dr_f_arr_get("EGT_deg_left", "sim/cockpit2/engine/indicators/EGT_deg_C", 1)
dr_f_arr_get("EGT_deg_right", "sim/cockpit2/engine/indicators/EGT_deg_C", 2)
Cdref("egt_engn_left", "cust/t134/engine_sys/egt_engn_left")
Cdref("egt_engn_right", "cust/t134/engine_sys/egt_engn_right")
Cdr_i("it_2t_sw", "cust/t134/engine_sys/it_2t_sw")
dr_i_arr_get("fadec_LH_on","sim/cockpit/engine/fadec_on", 1)
dr_i_arr_get("fadec_RH_on","sim/cockpit/engine/fadec_on", 2)
Cdr_i("sot_LH_cup", "cust/t134/engine_sys/sot_LH_cup")
Cdr_i("sot_RH_cup", "cust/t134/engine_sys/sot_RH_cup")
Cdr_i("sot_LH_sw", "cust/t134/engine_sys/sot_LH_sw")
Cdr_i("sot_RH_sw", "cust/t134/engine_sys/sot_RH_sw")
Cdr_i("sot_LH_lamp", "cust/t134/engine_sys/sot_LH_lamp")
Cdr_i("sot_RH_lamp", "cust/t134/engine_sys/sot_RH_lamp")
Cdr_i("it_ctrl_knob_left", "cust/t134/engine_sys/it_ctrl_knob_left")
Cdr_i("it_ctrl_knob_right", "cust/t134/engine_sys/it_ctrl_knob_right")

-------------- START UP -----------------
Cdref("startup_timer_left", "cust/t134/engine_sys/startup_timer_left")
Cdref("startup_timer_right", "cust/t134/engine_sys/startup_timer_right")
Cdr_i("starter_left_go", "cust/t134/engine_sys/starter_left_go")
Cdr_i("starter_left_dummy", "cust/t134/engine_sys/starter_left_dummy")
Cdr_i("starter_right_go", "cust/t134/engine_sys/starter_right_go")
Cdr_i("starter_right_dummy", "cust/t134/engine_sys/starter_right_dummy")
Cdr_i("starter_left_stop", "cust/t134/engine_sys/starter_left_stop")
Cdr_i("starter_right_stop", "cust/t134/engine_sys/starter_right_stop")

Cdr_i("left_start_type_sw", "cust/t134/engine_sys/left_start_type_sw")
Cdr_i("start_main_sw", "cust/t134/engine_sys/start_main_sw")
Cdr_i("right_start_type_sw", "cust/t134/engine_sys/right_start_type_sw")
Cdr_i("left_start_knob", "cust/t134/engine_sys/left_start_knob")
Cdr_i("right_start_knob", "cust/t134/engine_sys/right_start_knob")
Cdr_i("left_stop_knob", "cust/t134/engine_sys/left_stop_knob")
Cdr_i("right_stop_knob", "cust/t134/engine_sys/right_stop_knob")
dr_i_arr_get("left_igniters_on", "sim/cockpit/engine/igniters_on", 1)
dr_i_arr_get("right_igniters_on", "sim/cockpit/engine/igniters_on", 2)

Cdr_i("air_start_left_go", "cust/t134/engine_sys/air_start_left_go")
Cdr_i("air_start_right_go", "cust/t134/engine_sys/air_start_right_go")
Cdr_i("left_air_start_knob", "cust/t134/engine_sys/left_air_start_knob")
Cdr_i("right_air_start_knob", "cust/t134/engine_sys/right_air_start_knob")
------------------ Indicators ----------------
dr_f_arr_get("left_N1_percent", "sim/cockpit2/engine/indicators/N1_percent", 1)
dr_f_arr_get("right_N1_percent", "sim/cockpit2/engine/indicators/N1_percent", 2)
Cdref("left_engn_N1_pert", "cust/t134/engine_sys/left_engn_N1_pert")
Cdref("right_engn_N1_pert", "cust/t134/engine_sys/right_engn_N1_pert")
dr_f_arr_get("N2_percent_left", "sim/flightmodel2/engines/N2_percent", 1)
dr_f_arr_get("N2_percent_right", "sim/flightmodel2/engines/N2_percent", 2)
Cdref("right_N2_percent", "cust/t134/engine_sys/right_N2_percent")
Cdref("left_N2_percent", "cust/t134/engine_sys/left_N2_percent")
             --------- vibro -----------
Cdref("left_vibrospeed", "cust/t134/engine_sys/left_vibrospeed")
Cdref("right_vibrospeed", "cust/t134/engine_sys/right_vibrospeed")
Cdr_i("iv_50_sw", "cust/t134/engine_sys/iv_50_sw")
Cdr_i("iv_50_test_knob", "cust/t134/engine_sys/iv_50_test_knob")
Cdr_i("left_vib_high_tab", "cust/t134/engine_sys/left_vib_high_tab")
Cdr_i("right_vib_high_tab", "cust/t134/engine_sys/right_vib_high_tab")
--------------------------------------------
Cdr_i("left_engn_chips_inoil_lmp", "cust/t134/engine_sys/left_engn_chips_inoil_lmp")
Cdr_i("right_engn_chips_inoil_lmp", "cust/t134/engine_sys/right_engn_chips_inoil_lmp")

dr_i("override_fuel_flow", "sim/operation/override/override_fuel_flow")
--[[Cdr_i("test_fuel_sw", "cust/t134/engine_sys/test_fuel_sw")
dr_f_arr_get("left_ENGN_power", "sim/flightmodel/engine/ENGN_power", 1)
dr_f_arr_get("right_ENGN_power", "sim/flightmodel/engine/ENGN_power", 2)--]]

--[[dr_i_arr_get("left_starter_hit", "sim/cockpit2/engine/actuators/starter_hit", 1)
dr_i_arr_get("right_starter_hit", "sim/cockpit2/engine/actuators/starter_hit", 2)--]]

--[[dr_i("rel_clonoz0", "sim/operation/failures/rel_clonoz0")
dr_i("rel_clonoz1", "sim/operation/failures/rel_clonoz1")--]]

--[[Cdr_i("incockpit_starter_left_go", "cust/t134/engine_sys/incockpit_starter_left_go")
Cdr_i("incockpit_starter_right_go", "cust/t134/engine_sys/incockpit_starter_right_go")
Cdr_i("incockpit_starter_left_stop", "cust/t134/engine_sys/incockpit_starter_left_stop")
Cdr_i("incockpit_starter_right_stop", "cust/t134/engine_sys/incockpit_starter_right_stop")--]]

local eng_startup_flag_left = 0
local eng_startup_flag_right = 0

local left_eng_stop_flag = 0
local right_eng_stop_flag = 0

local left_stop_mixture_flag = 0
local right_stop_mixture_flag = 0

local left_xxx_ = 0
local right_xxx_ = 0

local air_startup_left_timer = 0
local air_startup_right_timer = 0

engage_starter_1 = sasl.findCommand("sim/starters/engage_starter_1")
engage_starter_2 = sasl.findCommand("sim/starters/engage_starter_2")

sasl.createCommand("SCS/t134/commands/left_engn_start_knob", "Left engine start knob")
  left_engn_start_knob = sasl.findCommand("SCS/t134/commands/left_engn_start_knob")

  function lft_engn_st_kn_func(phase)
    if phase == SASL_COMMAND_BEGIN then
    	set(left_start_knob, 1)
    end
    if phase == SASL_COMMAND_CONTINUE then
    	if get(starter_left_stop) == 0 and get(electro_emergency_network_flag) == 1 and get(start_main_sw) == -1 and 
    		get(fire_system_arm_sw) == 1 and get(left_ENGN_runing) == 0 and get(onground_any) == 1 
    		and get(APU_bleed_air_press) > 2 then	
    			set(starter_left_go, 1)
    	end
    end
    if phase == SASL_COMMAND_END then
    	set(left_start_knob, 0)
    end
      return 1
  end
sasl.registerCommandHandler(left_engn_start_knob, 1, lft_engn_st_kn_func)

sasl.createCommand("SCS/t134/commands/left_engn_stop_knob", "Left engine stop knob")
  left_engn_stop_knob = sasl.findCommand("SCS/t134/commands/left_engn_stop_knob")

  function lft_engn_stop_kn_func(phase)
    if phase == SASL_COMMAND_BEGIN then
    	set(left_stop_knob, 1)
    end
    if phase == SASL_COMMAND_CONTINUE then
    	if get(starter_left_go) == 1 then
    		set(starter_left_stop, 1)
    	end
    	--set(rel_clonoz0, 6)
    end
    if phase == SASL_COMMAND_END then
    	set(left_stop_knob, 0)
    end
      return 1
  end
sasl.registerCommandHandler(left_engn_stop_knob, 1, lft_engn_stop_kn_func)


sasl.createCommand("SCS/t134/commands/right_engn_start_knob", "Right engine start knob")
  right_engn_start_knob = sasl.findCommand("SCS/t134/commands/right_engn_start_knob")

  function rght_engn_st_kn_func(phase)
    if phase == SASL_COMMAND_BEGIN then
    	set(right_start_knob, 1)
    end
    if phase == SASL_COMMAND_CONTINUE then
    	if get(starter_right_stop) == 0 and get(electro_emergency_network_flag) == 1 and get(start_main_sw) == 1 and 
    		get(fire_system_arm_sw) == 1 and get(right_ENGN_runing) == 0 and get(onground_any) == 1
    		and get(APU_bleed_air_press) > 2 then
    		set(starter_right_go, 1)
    	end
    end
    if phase == SASL_COMMAND_END then
    	set(right_start_knob, 0)
    end
      return 1
  end
sasl.registerCommandHandler(right_engn_start_knob, 1, rght_engn_st_kn_func)

sasl.createCommand("SCS/t134/commands/right_engn_stop_knob", "Right engine stop knob")
  right_engn_stop_knob = sasl.findCommand("SCS/t134/commands/right_engn_stop_knob")

  function rght_engn_stop_kn_func(phase)
    if phase == SASL_COMMAND_BEGIN then
    	set(right_stop_knob, 1)
    end
    if phase == SASL_COMMAND_CONTINUE then
    	if get(starter_right_go) == 1 then
    		set(starter_right_stop, 1)
    	end
    	--set(rel_clonoz1, 6)
    end
    if phase == SASL_COMMAND_END then
    	set(right_stop_knob, 0)
    end
      return 1
  end
sasl.registerCommandHandler(right_engn_stop_knob, 1, rght_engn_stop_kn_func)

sasl.createCommand("SCS/t134/commands/left_engn_air_start_knob", "Left engine airstart knob")
  left_engn_air_start_knob = sasl.findCommand("SCS/t134/commands/left_engn_air_start_knob")

  function lft_engn_airst_kn_func(phase)
    if phase == SASL_COMMAND_BEGIN then
    	set(left_air_start_knob, 1)
    end
    if phase == SASL_COMMAND_CONTINUE then
    	if get(starter_left_stop) == 0 and get(electro_emergency_network_flag) == 1 and get(start_main_sw) == 0 and 
    		get(fire_system_arm_sw) == 1 and get(onground_any) == 0 and get(left_start_type_sw) == 1 and 
    		get(ENGN_LH_speed) < 20 then
    			set(air_start_left_go, 1)
    	end
    end
    if phase == SASL_COMMAND_END then
    	set(left_air_start_knob, 0)
    end
      return 1
  end
sasl.registerCommandHandler(left_engn_air_start_knob, 1, lft_engn_airst_kn_func)

sasl.createCommand("SCS/t134/commands/right_engn_air_start_knob", "Right engine airstart knob")
  right_engn_air_start_knob = sasl.findCommand("SCS/t134/commands/right_engn_air_start_knob")

  function rght_engn_airst_kn_func(phase)
    if phase == SASL_COMMAND_BEGIN then
    	set(right_air_start_knob, 1)
    end
    if phase == SASL_COMMAND_CONTINUE then
    	if get(starter_right_stop) == 0 and get(electro_emergency_network_flag) == 1 and get(start_main_sw) == 0 and 
    		get(fire_system_arm_sw) == 1 and get(onground_any) == 0 and get(right_start_type_sw) == 1 and
    		get(ENGN_RH_speed) < 20 then	
    			set(air_start_right_go, 1)
    	end
    end
    if phase == SASL_COMMAND_END then
    	set(right_air_start_knob, 0)
    end
      return 1
  end
sasl.registerCommandHandler(right_engn_air_start_knob, 1, rght_engn_airst_kn_func)


function update()

--[[	if get(test_fuel_sw) == 1 then
		set(left_ENGN_power, get(left_ENGN_power) - 1000)
		set(right_ENGN_power, get(right_ENGN_power) - 1000)
	end--]]
	----------- Indicators -----------------
	---------- N2 ---------------
	if get(electro_emergency_network_flag) == 1 then
		if get(ENGN_LH_speed) > 50 then
			set(left_N2_percent, get(N2_percent_left))
		end
		if get(ENGN_RH_speed) > 50 then
			set(right_N2_percent, get(N2_percent_right))	
		end	
	else
		set(left_N2_percent, 0)
		set(right_N2_percent, 0)
	end
	---------- N1 ---------------
	if get(electro_emergency_network_flag) == 1 then
		set(left_engn_N1_pert, get(left_N1_percent))
		set(right_engn_N1_pert, get(right_N1_percent))
	else set(left_engn_N1_pert, 0) set(right_engn_N1_pert, 0)
	end 
	--------- vibration ------------
	if get(emergency_115_state) == 1 and get(iv_50_sw) == 1 and get(iv_50_test_knob) == 0 then
		Interp_vibn = selfInterpolator ({0, 70, 100}, {{0, 30, 47}}) -- N1:vibro
		left_vibrn = Interp_vibn.interpolate (get(left_N1_percent))
		right_vibrn = Interp_vibn.interpolate (get(right_N1_percent))
		set(left_vibrospeed, left_vibrn)
		set(right_vibrospeed, right_vibrn)
	elseif get(iv_50_test_knob) == 1 and get(emergency_115_state) == 1 then
		set(left_vibrospeed, 85)
		set(right_vibrospeed, 85)
		set(left_vib_high_tab, 1)
		set(right_vib_high_tab, 1)
	else set(left_vibrospeed, 0)
		set(right_vibrospeed, 0)
		set(left_vib_high_tab, 0)
		set(right_vib_high_tab, 0)
	end

	if get(emergency_115_state) == 1 and get(iv_50_sw) == 1 then
		if get(left_vibrospeed) > 50 then
			set(left_vib_high_tab, 1)
		else set(left_vib_high_tab, 0)
		end
		if get(right_vibrospeed) > 50 then
			set(right_vib_high_tab, 1)
		else set(right_vib_high_tab, 0)
		end
	else set(left_vib_high_tab, 0)
		set(right_vib_high_tab, 0)
	end
	-------------------------------
	if get(electro_emergency_network_flag) == 1 then
		if get(left_start_type_sw) ~= 1 then
			set(left_igniters_on, 0)
		else set(left_igniters_on, 1)
		end
	else set(left_igniters_on, 0)
	end
	if get(electro_emergency_network_flag) == 1 then
		if get(right_start_type_sw) ~= 1 then
			set(right_igniters_on, 0)
		else set(right_igniters_on, 1)
		end
	else set(right_igniters_on, 0)
	end

	if get(ENGN_FF_LH) > 0 and get(ENGN_LH_speed) > 15 then
		set(left_ENGN_runing, 1)
	else set(left_ENGN_runing, 0)
	end
	if get(ENGN_FF_RH) > 0 and get(ENGN_RH_speed) > 15 then
		set(right_ENGN_runing, 1)
	else set(right_ENGN_runing, 0)
	end
	--------- cutoff ---------
	if (left_stop_mixture_flag == 0 and get(APD_left) == 1) or get(ENGN_LH_speed) > 0 then	--or get(cutoff_left_set) == 1
			set(mixture_ratio_left, get(engn_cutoff_left))
	--[[elseif get(ENGN_LH_speed) > 0 then
		set(mixture_ratio_left, get(engn_cutoff_left))--]]
		--else set(mixture_ratio_left, 0)
	end
	if (right_stop_mixture_flag == 0 and get(APD_right) == 1) or get(ENGN_RH_speed) > 0 then	--or get(cutoff_right_set) == 1
		set(mixture_ratio_right, get(engn_cutoff_right))
--[[		set(mixture_ratio_right, get(engn_cutoff_right))
	elseif get(ENGN_RH_speed) == 0 then
		set(mixture_ratio_right, 0)--]]
	end
		
	if get(APD_left) == 1 then
		if get(left_start_type_sw) == -1 then           -- холодная прокрутка
			set(mixture_ratio_left, 0)
			left_stop_mixture_flag = 1
		end
	else left_stop_mixture_flag = 0 
	end
	if get(APD_right) == 1 then
		if get(right_start_type_sw) == -1  then
			set(mixture_ratio_right, 0)
			right_stop_mixture_flag = 1
		end
	else right_stop_mixture_flag = 0 
	end

	-------- ENGN Startup -----------
	if get(frame_rate_period) ~= 0 and get(is_in_replay) ~= 1 then
		if get(APU_bleed_air_press) > 2 and get(ailstopper) < 0.15 and get(aileron_trim_lamp) == 1 and get(engine_covers) == 0 then -- 
			------- sterter and sound ---------
			if get(starter_left_stop) == 1 then
				left_eng_stop_flag = left_eng_stop_flag + 1
				if left_eng_stop_flag > 650 then
					set(starter_left_stop, 0)
					left_eng_stop_flag = 0
				end
			end
			if get(starter_left_stop) == 1 and get(starter_left_go) == 1 then
				eng_startup_flag_left = eng_startup_flag_left + 1
				if eng_startup_flag_left >= 15 then                      ---------------------- !!!!!!!!!!!!!!!!!!!!!!!!
				set(starter_left_go, 0)
				eng_startup_flag_left = 0
				end
			end
				-------- startup left----------
			if get(left_start_type_sw) == 1 or get(left_start_type_sw) == 0 then
				if get(starter_left_go) == 1 then
					set(startup_timer_left, get(startup_timer_left) + 1)
					if get(startup_timer_left) > 2250 then  -- 2400
						set(starter_left_stop, 1)
					end
					if get(starter_left_stop) == 1 then
						set(startup_timer_left, 0)
					end
				end

				if get(startup_timer_left) > 900 and get(startup_timer_left) < 1300 then
						if get(left_N2_percent) < 12  then
							set(left_N2_percent, get(left_N2_percent) + 0.83)
						else
							set(left_N2_percent, 12)
						end
		--[[		elseif get(startup_timer_left) > 1400 and get(N2_percent_left) <= 12 then
						if get(left_N2_percent) <= 12 and get(left_N2_percent) > 0 then
							set(left_N2_percent, get(left_N2_percent) - 0.5)
						else
							set(left_N2_percent, get(N2_percent_left))
						end--]]
				else
						set(left_N2_percent, get(N2_percent_left))
				end
		
				if get(startup_timer_left) > 1000 and get(startup_timer_left) < 2000 then -- 1000
					sasl.commandBegin(engage_starter_1)
				end
				if get(startup_timer_left) > 2000 or get(starter_left_stop) == 1 then 
					sasl.commandEnd(engage_starter_1)
				end
			end
		end --sasl.logInfo("------------ "..left_stop_mixture_flag.." ---------")
	end 	 
		          ------------ cold turn left----------------
	if (get(frame_rate_period) ~= 0 and get(is_in_replay) ~= 1) then
		if get(APU_bleed_air_press) > 2 and get(ailstopper) < 0.15 and get(aileron_trim_lamp) == 1 and get(engine_covers) == 0 then
			if get(left_start_type_sw) == -1 then
				if get(starter_left_go) == 1 then
					set(startup_timer_left, get(startup_timer_left) + 1)
					if get(startup_timer_left) > 1100 then
						set(starter_left_stop, 1)
					end
					if get(starter_left_stop) == 1 then
						set(startup_timer_left, 0)
					end
				end
		
				if get(startup_timer_left) > 350 and get(startup_timer_left) < 900 then
					sasl.commandBegin(engage_starter_1)
				end
				if get(startup_timer_left) > 900 or get(starter_left_stop) == 1 then 
					sasl.commandEnd(engage_starter_1)
				end
			end
		end
	end
                  -----------
  if (get(frame_rate_period) ~= 0 and get(is_in_replay) ~= 1) then
  	if get(APU_bleed_air_press) > 2 and get(ailstopper) < 0.15 and get(aileron_trim_lamp) == 1 and get(engine_covers) == 0 then
			if get(starter_right_stop) == 1 then
				right_eng_stop_flag = right_eng_stop_flag + 1
				if right_eng_stop_flag > 650 then
					set(starter_right_stop, 0)
					right_eng_stop_flag = 0
				end
			end
			if get(starter_right_stop) == 1 and get(starter_right_go) == 1 then
				eng_startup_flag_right = eng_startup_flag_right + 1
				if eng_startup_flag_right == 15 then
					set(starter_right_go, 0)
					eng_startup_flag_right = 0
				end
			end
                     -------- startup right ----------
			if get(starter_right_go) == 1 then
				set(startup_timer_right, get(startup_timer_right) + 1)
				if get(startup_timer_right) > 2200 then
					set(starter_right_stop, 1)
				end
				if get(starter_right_stop) == 1 then
					set(startup_timer_right, 0)
				end
			end

			if get(startup_timer_right) > 900 and get(startup_timer_right) < 1300 then
				if get(right_N2_percent) < 12  then
					set(right_N2_percent, get(right_N2_percent) + 0.83)
				else
					set(right_N2_percent, 12)
				end
			--[[elseif get(startup_timer_right) > 1400 and get(N2_percent_right) <= 12 then
					if get(right_N2_percent) <= 12 and get(right_N2_percent) > 0 then
						set(right_N2_percent, get(right_N2_percent) - 0.5)
					else
						set(right_N2_percent, get(N2_percent_right))
					end--]]
			else
						set(right_N2_percent, get(N2_percent_right))
			end

			if get(startup_timer_right) > 1000 and get(startup_timer_right) < 2000 then
				sasl.commandBegin(engage_starter_2)
			end
			if get(startup_timer_right) > 2000 or get(starter_right_stop) == 1 then
				sasl.commandEnd(engage_starter_2)
			end
		end
	end 
				  ------------ folse start right ----------------
	if (get(frame_rate_period) ~= 0 and get(is_in_replay) ~= 1) then
		if get(APU_bleed_air_press) > 2 and get(ailstopper) < 0.15 and get(aileron_trim_lamp) == 1 and get(engine_covers) == 0 then
			if get(right_start_type_sw) == -1 then
				if get(starter_right_go) == 1 then
					set(startup_timer_right, get(startup_timer_right) + 1)
					if get(startup_timer_right) > 1100 then
						set(starter_right_stop, 1)
					end
					if get(starter_right_stop) == 1 then
						set(startup_timer_right, 0)
					end
				end
		
				if get(startup_timer_right) > 350 and get(startup_timer_right) < 900 then
					sasl.commandBegin(engage_starter_2)
				end
				if get(startup_timer_right) > 900 or get(starter_right_stop) == 1 then 
					sasl.commandEnd(engage_starter_2)
				end
			end
		end
	end
	               --------- air startup left ------------
	if get(frame_rate_period) ~= 0 and get(is_in_replay) ~= 1 then
		if get(electro_emergency_network_flag) == 1 then
			if get(air_start_left_go) == 1 then
				air_startup_left_timer = air_startup_left_timer + 1  -- 1200
				if air_startup_left_timer > 600 then
					sasl.commandBegin(engage_starter_1)
				end
				if air_startup_left_timer > 1400 then
					sasl.commandEnd(engage_starter_1)
					air_startup_left_timer = 0
					set(air_start_left_go, 0)
				end
			end
		end
	end
				--------- air startup right ------------
	if get(frame_rate_period) ~= 0 and get(is_in_replay) ~= 1 then
		if get(electro_emergency_network_flag) == 1 then
			if get(air_start_right_go) == 1 then
				air_startup_right_timer = air_startup_right_timer + 1  -- 1200
				if air_startup_right_timer > 600 then
					sasl.commandBegin(engage_starter_2)
				end
				if air_startup_right_timer > 1400 then
					sasl.commandEnd(engage_starter_2)
					air_startup_right_timer = 0
					set(air_start_right_go, 0)
				end
			end
		end
	end
	                  -------- APD ----------
	    if get(electro_emergency_network_flag) == 1 then
		    if get(lamp_check_knob)	== 0 and get(lamp_check_knob_RH) == 0 then
		    	if ((get(starter_left_go) + eng_startup_flag_left) ~= 0) or get(APD_APU_left) == 1 or air_startup_left_timer > 0 then
		    		set(APD_left, 1)
		    	else left_xxx_ = left_xxx_ + 1
		    		if left_xxx_ > 550  then -- 800 or left_xxx_ == 0
		    			set(APD_left, 0)
		    			left_xxx_ = 0
		    		end
		    	end
		    	if (get(starter_right_go) + eng_startup_flag_right) ~= 0 or air_startup_right_timer > 0 then
		    		set(APD_right, 1)
		    	else right_xxx_ = right_xxx_ + 1
		    		if right_xxx_ > 550  then -- 800 or right_xxx_ == 0
		    			set(APD_right, 0)
		    			right_xxx_ = 0
		    		end
		    	end
		    else
		    	set(APD_left, 1)
					set(APD_right, 1)
		    end
	    end

	---------------------------------

	if get(electro_emergency_network_flag) ==  1 then
		if get(firewall_left_sw) == 1 then
			set(firewall_closed_left, 0)
		else set(firewall_closed_left, 1) 
		end
		if get(firewall_right_sw) == 1 then
			set(firewall_closed_right, 0)
		else set(firewall_closed_right, 1) 
		end
		if get(cross_feed_sw) == 1 then
			set(auto_crossfeed, 2)
		else set(auto_crossfeed, 0)
		end

		if get(fire_system_arm_sw) == 1 then
			set(fire_ready_1_lamp, 1) set(fire_ready_2_lamp, 1) set(fire_ready_3_lamp, 1)
		else set(fire_ready_1_lamp, 0) set(fire_ready_2_lamp, 0) set(fire_ready_3_lamp, 0)
		end

		if get(rel_apu_fire) == 6 or get(fire_test_lamp) == 1 then
			set(fire_APU_lamp, 1)
		else set(fire_APU_lamp, 0)
		end
		if get(engine_1_fires) == 1 or get(fire_test_lamp) == 1 then
			set(fire_engn_LH_lamp, 1)
		else set(fire_engn_LH_lamp, 0)
		end
		if get(engine_2_fires) == 1 or get(fire_test_lamp) == 1 then
			set(fire_engn_RH_lamp, 1)
		else set(fire_engn_RH_lamp, 0)
		end
	else set(fire_APU_lamp, 0) set(fire_engn_LH_lamp, 0) set(fire_engn_RH_lamp, 0)
		 set(fire_ready_1_lamp, 0) set(fire_ready_2_lamp, 0) set(fire_ready_3_lamp, 0) set(auto_crossfeed, 0)
		 --set(firewall_closed_left, 1) set(firewall_closed_right, 1)                 ------ stops the ENGINES !!!!!!!!!!!!!!!!!!!!!!!!!!!
	end


		--[[Interp_N1_N2 = selfInterpolator ({63, 66, 69.5, 75, 78.5, 89.5, 91.5} ,{{83, 85, 86.5, 90, 91.5, 97.5, 100}})

		func_N2_N1_left = Interp_N1_N2.interpolate (get(left_ENGN_N1))
		func_N2_N1_right = Interp_N1_N2.interpolate (get(right_ENGN_N1))

		set(engn_n2_left, Interp_N1_N2.interpolate (get(left_ENGN_N1)))
		set(engn_n2_right, Interp_N1_N2.interpolate (get(right_ENGN_N1)))

--]]             ------------ PRT and EGT ------------
	if get(emergency_115_state) == 1 and get(it_2t_sw) == 1 then
		set(egt_engn_left, get(EGT_deg_left))
		set(egt_engn_right, get(EGT_deg_right))
	else set(egt_engn_left, 0) set(egt_engn_right, 0)
	end

	if get(electro_emergency_network_flag)  == 1 then
		Interp_max_EGT_C = selfInterpolator ({-20, -10, 0, 10, 20}, {{600, 594, 584, 574, 564}})
			if (get(PRT_LH) == 0 or get(PRT_RH) == 0) and get(electro_emergency_network_flag) == 1 then
				set(fadec_LH_on, 1)
				set(fadec_RH_on, 1)
				set(acf_max_EGT, Interp_max_EGT_C.interpolate (get(temperature_ambient_c)))
			else 
				set(acf_max_EGT, 660)
			end

				set(PRT_LH_lamp, get(PRT_LH))
				set(PRT_RH_lamp, get(PRT_RH))

			if get(PRT_LH) == 0 then
				set(fadec_LH_on, 1)
			else
				set(fadec_LH_on, 0)
			end
			if get(PRT_RH) == 0 then
				set(fadec_RH_on, 1)
			else
				set(fadec_RH_on, 0)
			end

		if get(sot_LH_sw) == 0 and get(start_main_sw) == -1 then
			set(sot_LH_lamp, 1)
		elseif get(start_main_sw) == 0 then
			set(sot_LH_lamp, 0)
		end
		if get(sot_RH_sw) == 0 and get(start_main_sw) == 1 then
			set(sot_RH_lamp, 1)
		elseif get(start_main_sw) == 0 then
			set(sot_RH_lamp, 0)
		end
			
			--[[set(PRT_LH_flag, get(PRT_LH_cover))
			set(PRT_RH_flag, get(PRT_RH_cover))--]]  --?????????????
	else
		set(sot_LH_lamp, 0)
		set(sot_RH_lamp, 0)
		set(PRT_LH_lamp, 0) 
		set(PRT_RH_lamp, 0)
	end
end

function onAirportLoaded()

	set(sot_LH_sw, 1)
	set(sot_RH_sw, 1)

	if get(startup_running) == 1 then
		set(firewall_left_sw, 1) set(firewall_left_cup, 0) set(firewall_closed_left, 0)
		set(firewall_right_sw, 1) set(firewall_right_cup, 0) set(firewall_closed_right, 0)
		set(fire_system_arm_sw, 1)
		set(it_2t_sw, 1)
		set(engn_cutoff_left, 1)
		set(engn_cutoff_right, 1)
		set(iv_50_sw, 1)

	else set(firewall_left_sw, 0) set(firewall_left_cup, 1) set(firewall_closed_left, 1)
		set(firewall_right_sw, 0) set(firewall_right_cup, 1) set(firewall_closed_right, 1)
		set(fire_system_arm_sw, 0)
		set(it_2t_sw, 0)
		set(engn_cutoff_left, 0)
		set(engn_cutoff_right, 0)
		set(iv_50_sw, 0)
		set(PRT_LH, 1)
		set(PRT_RH, 1)
		set(PRT_RH_cover, 1)
		set(PRT_LH_cover, 1)


	end
end
