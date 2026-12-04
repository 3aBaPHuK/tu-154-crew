
--[[Cdr_i("damper_1_on_off", "cust/t134/damper/damper_1_on_off")   -- in instruments.lua
Cdr_i("damper_2_on_off", "cust/t134/damper/damper_2_on_off2")--]]
Cdr_i("SPU_sw", "cust/t134/radio/SPU_sw")
Cdr_i("spu_mode_lh", "cust/t134/radio/spu_mode_lh")
Cdref("spu_volume_lh", "cust/t134/radio/spu_volume_lh")
Cdr_i("spu_net_lh", "cust/t134/radio/spu_net_lh")
Cdr_i("spu_radio_lh", "cust/t134/radio/spu_radio_lh")
Cdref("spu_volume_rh", "cust/t134/radio/spu_volume_rh")
Cdr_i("spu_mode_rh", "cust/t134/radio/spu_mode_rh")
Cdr_i("spu_net_rh", "cust/t134/radio/spu_net_rh")
Cdr_i("spu_radio_rh", "cust/t134/radio/spu_radio_rh")

dr_i("audio_com_selection", "sim/cockpit2/radios/actuators/audio_com_selection") -- com1==6, com2==7
dr_i("audio_selection_com1", "sim/cockpit2/radios/actuators/audio_selection_com1")  -- bool
dr_i("audio_selection_com2", "sim/cockpit2/radios/actuators/audio_selection_com2")
dr_i("audio_selection_nav1", "sim/cockpit2/radios/actuators/audio_selection_nav1")
dr_i("audio_selection_nav2", "sim/cockpit2/radios/actuators/audio_selection_nav2")
dr_i("audio_selection_adf1", "sim/cockpit2/radios/actuators/audio_selection_adf1")
dr_i("audio_selection_adf2", "sim/cockpit2/radios/actuators/audio_selection_adf2")
dr_i("audio_selection_dme1", "sim/cockpit2/radios/actuators/audio_selection_dme1")
dr_i("audio_selection_dme2", "sim/cockpit2/radios/actuators/audio_selection_dme2")

dr_f("audio_volume_adf1", "sim/cockpit2/radios/actuators/audio_volume_adf1")
dr_f("audio_volume_adf2", "sim/cockpit2/radios/actuators/audio_volume_adf2")
dr_f("audio_volume_dme", "sim/cockpit2/radios/actuators/audio_volume_dme")
dr_f("audio_volume_dme1", "sim/cockpit2/radios/actuators/audio_volume_dme1")
dr_f("audio_volume_dme2", "sim/cockpit2/radios/actuators/audio_volume_dme2")
dr_f("audio_volume_mark", "sim/cockpit2/radios/actuators/audio_volume_mark")
dr_f("audio_volume_nav1", "sim/cockpit2/radios/actuators/audio_volume_nav1")
dr_f("audio_volume_nav2", "sim/cockpit2/radios/actuators/audio_volume_nav2")
dr_f("audio_volume_com1", "sim/cockpit2/radios/actuators/audio_volume_com1")
dr_f("audio_volume_com2", "sim/cockpit2/radios/actuators/audio_volume_com2" )

dr_i("com1_power", "sim/cockpit2/radios/actuators/com1_power")
dr_i("com2_power", "sim/cockpit2/radios/actuators/com2_power")

Cdr_i("adf1_nav1_sw", "cust/t134/navigation/adf1_nav1_sw")
Cdr_i("adf2_nav2_sw", "cust/t134/navigation/adf2_nav2_sw")

dr_i("adf1_power", "sim/cockpit2/radios/actuators/adf1_power") -- 0 = off, 1 = antenna, 2 = on, 3 = tone, 4 = test
dr_i("adf2_power", "sim/cockpit2/radios/actuators/adf2_power") -- 0 = off, 1 = antenna, 2 = on, 3 = tone, 4 = test

dr_i("nav1_power", "sim/cockpit2/radios/actuators/nav1_power")
dr_i("nav2_power", "sim/cockpit2/radios/actuators/nav2_power")

Cdr_i("takeoff_st_flag","cust/t134/misc/takeoff_st_flag")
--dr_i("onground_any", "sim/flightmodel/failures/onground_any") -- in electro_sys.lua
dr_i("onground_all", "sim/flightmodel/failures/onground_all")

dr_f_arr_get("deploy_ratio_n", "sim/flightmodel2/gear/deploy_ratio", 1)
dr_f_arr_get("deploy_ratio_1", "sim/flightmodel2/gear/deploy_ratio", 2)
dr_f_arr_get("deploy_ratio_2", "sim/flightmodel2/gear/deploy_ratio", 3)

dr_f("radio_altimeter_height_ft_pilot", "sim/cockpit2/gauges/indicators/radio_altimeter_height_ft_pilot")

dr_f("vvi_fpm_pilot", "sim/cockpit2/gauges/indicators/vvi_fpm_pilot")
Cdref("vvi_z", "cust/test/vvi_z")

Cdr_i("SSOS_ready_lamp", "cust/t134/systems/SSOS_ready_lamp")
Cdr_i("SSOS_warning_on", "cust/t134/systems/SSOS_warning_on")
Cdr_i("SSOS_test_DK", "cust/t134/systems/SSOS_test_DK")
Cdr_i("SSOS_test_HH", "cust/t134/systems/SSOS_test_HH")
Cdr_i("SSOS_test_HV", "cust/t134/systems/SSOS_test_HV")
Cdr_i("ssos_lmp", "cust/t134/instruments/ssos_lmp")

Cdr_i("ra_pwr_pil", "cust/t134/instruments/ra_pwr_pil")
Cdr_i("ra_pwr_copil", "cust/t134/instruments/ra_pwr_copil")

Cdr_i("trim_RV_off_cup", "cust/t134/systems/trim_RV_off_cup")
Cdr_i("trim_RV_off", "cust/t134/systems/trim_RV_off")

Cdref("ailstopper", "cust/t134/instruments/ailstopper")

-------------- Yoke -----------
dr_f("servo_pitch_ratio", "sim/joystick/servo_pitch_ratio")
dr_f("servo_roll_ratio", "sim/joystick/servo_roll_ratio")

dr_f("total_pitch_ratio", "sim/cockpit2/controls/total_pitch_ratio")
dr_f("total_roll_ratio", "sim/cockpit2/controls/total_roll_ratio")

dr_f("yoke_pitch_ratio", "sim/cockpit2/controls/yoke_pitch_ratio")
dr_f("yoke_roll_ratio", "sim/cockpit2/controls/yoke_roll_ratio")
dr_f("yoke_heading_ratio", "sim/cockpit2/controls/yoke_heading_ratio")

Cdref("yoke_ptch_rat", "cust/t134/instruments/yoke_ptch_rat")
Cdref("yoke_rll_rat", "cust/t134/instruments/yoke_rll_rat")
Cdref("yoke_hdng_rat", "cust/t134/instruments/yoke_hdng_rat")
--
dr_i_arr_get("pass_door_open", "sim/cockpit2/switches/door_open", 1)
Cdr_i("doors_open_warn_lmp", "cust/t134/instruments/doors_open_warn_lmp")

Cdr_i("trim_sync_lmp", "cust/t134/instruments/trim_sync_lmp")
Cdr_i("aileron_trim_lamp", "cust/t134/instruments/aileron_trim_lamp")
Cdr_i("rn_booster_trim_lamp", "cust/t134/instruments/rn_booster_trim_lamp")
Cdr_i("rn_trim_lamp", "cust/t134/instruments/rn_trim_lamp")
--------------------------------------------------------------------
dr_i("firewall_closed_left", "sim/cockpit2/fuel/firewall_closed_left")
dr_i("firewall_closed_right", "sim/cockpit2/fuel/firewall_closed_right")
------------------------- MISC -------------------------
Cdref("left_wiper_sw", "cust/t134/systems/left_wiper_sw")
Cdref("right_wiper_sw", "cust/t134/systems/right_wiper_sw")
dr_i("hide_yoke", "sim/graphics/view/hide_yoke")
Cdr_i("wipers_1_flag", "cust/t134/instruments/wipers_1_flag")
dr_i("wiper_speed", "sim/cockpit2/switches/wiper_speed")
dr_f("flap_ratio", "sim/cockpit2/controls/flap_ratio")
Cdr_i("flaps_sw_state", "cust/t134/instruments/flaps_sw_state")  --sim/flight_controls/flaps_up sim/flight_controls/flaps_down
Cdr_i("galley_pwr", "cust/t134/instruments/galley_pwr")

Cdr_i("wipers_2_flag", "cust/t134/instruments/wipers_2_flag")
-- dr_i("wiper_speed_2", "sim/cockpit2/switches/wiper_speed_switch")

-- wiper_speed_2 = globalPropertyfae("sim/cockpit2/switches/wiper_speed_switch", 1)
dr_i("wiper_speed_2", "sim/cockpit2/switches/wiper_speed")

ssos_sygnal = sasl.al.loadSample ("sounds/ssos.wav")

local ssos_lamp_flag = 0
local ssos_toff_stt = 0
local ssos_dcnt_stt = 0
local ssos_gdown_dcnt_stt = 0
local ssos_test_stt = 0
local ssos_lamp_timer = 0
local ssos_test_timer = 0
local vvi_mps = 0
local rad_alt_mtr = 0
local desc_calc = 0

set(spu_volume_lh, 0.5)
set(spu_volume_rh, 0.5)

wipers_1_dn = sasl.findCommand("sim/systems/wipers_1_dn")
wipers_1_up = sasl.findCommand("sim/systems/wipers_1_up")

sasl.createCommand("SCS/t134/commands/wipers_1_shift", "Windshield wipers speed increase")
wipers_1_shift = sasl.findCommand("SCS/t134/commands/wipers_1_shift")
function wip_1_shift(phase)
if phase == SASL_COMMAND_BEGIN then
	if get(left_wiper_sw) < 3 then
		set(left_wiper_sw, get(left_wiper_sw) + 1)
		set(wiper_speed, get(wiper_speed) + 1)
	--[[else
		set(left_wiper_1_sw, 0.3)--]]
	end
end
if phase == SASL_COMMAND_CONTINUE then
	
end
if phase == SASL_COMMAND_END then
  if get(main_gs_press) > 190 then  
   	--commandOnce(wipers_1_up)
   	if get(left_wiper_sw) > 0 and get(left_wiper_sw) < 3 then
   		set(wipers_1_flag, 1)
   	elseif get(left_wiper_sw) == 3 then
   		set(wipers_1_flag, 2)
   	else
   		set(wipers_1_flag, 0)
   	end
  else
   	set(wipers_1_flag, 0)	
  end
end
  return 1
end
sasl.registerCommandHandler(wipers_1_shift, 1, wip_1_shift)

sasl.createCommand("SCS/t134/commands/wipers_1_down", "Windshield wipers speed decrease")
wipers_1_down = sasl.findCommand("SCS/t134/commands/wipers_1_down")
function wip_1_dwn(phase)
if phase == SASL_COMMAND_BEGIN then
	if get(left_wiper_sw) > 0 then
		set(left_wiper_sw, get(left_wiper_sw) - 1)
		set(wiper_speed, get(wiper_speed) - 1)
	--[[else
		set(left_wiper_1_sw, 0)--]]
	end
end
if phase == SASL_COMMAND_CONTINUE then
	
end
if phase == SASL_COMMAND_END then
	if get(main_gs_press) > 190 then  
   	--commandOnce(wipers_1_dn)
   	if get(left_wiper_sw) > 0 and get(left_wiper_sw) < 3 then
   		set(wipers_1_flag, 1)
   	elseif get(left_wiper_sw) == 3 then
   		set(wipers_1_flag, 2)
   	else
   		set(wipers_1_flag, 0)
   	end
   else
   	set(wipers_1_flag, 0)	
  end
end
  return 1
end
sasl.registerCommandHandler(wipers_1_down, 1, wip_1_dwn)

------------------------------------RIGHT-------------------------


sasl.createCommand("SCS/t134/commands/wipers_2_shift", "Windshield wipers speed increase")
wipers_2_shift = sasl.findCommand("SCS/t134/commands/wipers_2_shift")
function wip_2_shift(phase)
if phase == SASL_COMMAND_BEGIN then
	if get(right_wiper_sw) < 3 then
		set(right_wiper_sw, get(right_wiper_sw) + 1)
		set(wiper_speed_2, get(wiper_speed_2) + 1)
	--[[else
		set(right_wiper_2_sw, 0.3)--]]
	end
end
if phase == SASL_COMMAND_CONTINUE then
	
end
if phase == SASL_COMMAND_END then
  if get(main_gs_press) > 190 then  
   	--commandOnce(wipers_2_up)
   	if get(right_wiper_sw) > 0 and get(right_wiper_sw) < 3 then
   		set(wipers_2_flag, 1)
   	elseif get(right_wiper_sw) == 3 then
   		set(wipers_2_flag, 2)
   	else
   		set(wipers_2_flag, 0)
   	end
  else
   	set(wipers_2_flag, 0)	
  end
end
  return 1
end
sasl.registerCommandHandler(wipers_2_shift, 1, wip_2_shift)

sasl.createCommand("SCS/t134/commands/wipers_2_down", "Windshield wipers speed decrease")
wipers_2_down = sasl.findCommand("SCS/t134/commands/wipers_2_down")
function wip_2_dwn(phase)
if phase == SASL_COMMAND_BEGIN then
	if get(right_wiper_sw) > 0 then
		set(right_wiper_sw, get(right_wiper_sw) - 1)
		set(wiper_speed_2, get(wiper_speed_2) - 1)
	--[[else
		set(right_wiper_2_sw, 0)--]]
	end
end
if phase == SASL_COMMAND_CONTINUE then
	
end
if phase == SASL_COMMAND_END then
	if get(main_gs_press) > 190 then  
   	--commandOnce(wipers_2_dn)
   	if get(right_wiper_sw) > 0 and get(right_wiper_sw) < 3 then
   		set(wipers_2_flag, 1)
   	elseif get(right_wiper_sw) == 3 then
   		set(wipers_2_flag, 2)
   	else
   		set(wipers_2_flag, 0)
   	end
   else
   	set(wipers_2_flag, 0)	
  end
end
  return 1
end
sasl.registerCommandHandler(wipers_2_down, 1, wip_2_dwn)

function update()

------------------ЗАДЕРЖКА ВАРИОМЕТРА------------------
--set(vvi_z, get(vvi_fpm_pilot))

local vvi_left_ms = 0
local vvi_left_delta = 0

local vvi_left_ms = (get(vvi_fpm_pilot) * 0.00508)*196.8504

local vvi_left_delta = vvi_left_ms - get(vvi_z)

if vvi_left_delta > 0 then
set(vvi_z, get(vvi_z) + math.abs(vvi_left_delta) * 0.2 * get(frame_rate_period))
elseif vvi_left_delta < 0 then
set(vvi_z, get(vvi_z) - math.abs(vvi_left_delta) * 0.2 * get(frame_rate_period))
end
------------------ЗАДЕРЖКА ВАРИОМЕТРА------------------

	if get(main_gs_press) > 190 then  
   	if get(left_wiper_sw) > 0 and get(left_wiper_sw) < 3 then
   		set(wipers_1_flag, 1)
   	elseif get(left_wiper_sw) == 3 then
   		set(wipers_1_flag, 2)
   	else
   		set(wipers_1_flag, 0)
   	end
  else
   	set(wipers_1_flag, 0)	
  end
  
  
  	if get(main_gs_press) > 190 then  
   	if get(right_wiper_sw) > 0 and get(right_wiper_sw) < 3 then
   		set(wipers_2_flag, 1)
   	elseif get(right_wiper_sw) == 3 then
   		set(wipers_2_flag, 2)
   	else
   		set(wipers_2_flag, 0)
   	end
  else
   	set(wipers_2_flag, 0)	
  end

	
	-------- electrotrimmer off ---------------
	if get(trim_RV_off_cup) == 0 then
		set(trim_RV_off, 0)
	end

	if get(electro_onboard_flag) == 1 then
		if get(pass_door_open) == 1 then
			set(doors_open_warn_lmp, 1)
		else
			set(doors_open_warn_lmp, 0)
		end
		if get(aileron_trim_lamp) == 1 and (get(rn_booster_trim_lamp) == 1 or get(rn_trim_lamp) == 1) then
			set(trim_sync_lmp, 1)
		else
			set(trim_sync_lmp, 0)
		end
	end

	if get(onground_all) == 1 then
		set(takeoff_st_flag, 1)
	end
	if get(onground_all) == 0 and get(onground_any) == 1 then
		if get(takeoff_st_flag) == 1 then
			set(takeoff_st_flag, 2)
		end
	end
	if get(radio_altimeter_height_ft_pilot) < 820.21 then	
		if get(takeoff_st_flag) == 2 and get(deploy_ratio_n) == 0 and get(deploy_ratio_1) == 0 and get(deploy_ratio_2) == 0 then
			set(takeoff_st_flag, 3)
		end
	else
		set(takeoff_st_flag, 0)
	end

	ssos_test_stt = get(SSOS_test_DK) + get(SSOS_test_HH) + get(SSOS_test_HV)
	if get(frame_rate_period) ~= 0 and get(view_is_external) == 0 then
		if get(puls_siren_sw) == 1	then
			if get(SSOS_warning_on) == 1 then 
		        sasl.al.setSampleGain (ssos_sygnal, 350)
		        if not sasl.al.isSamplePlaying (ssos_sygnal) then 
		          	sasl.al.playSample(ssos_sygnal)
		        end
		    else
		    	sasl.al.pauseSample(ssos_sygnal)
	          	sasl.al.stopSample(ssos_sygnal)
	        end
	    else
	    	sasl.al.pauseSample(ssos_sygnal)
	        sasl.al.stopSample(ssos_sygnal)
	    end
	else
		sasl.al.pauseSample(ssos_sygnal)
	    sasl.al.stopSample(ssos_sygnal)
	end

	if get(electro_onboard_flag) == 1 and (get(po_4500_main_power) > 113 or get(po_500_power) > 113) 
		and get(pt_1500c_volt) > 35 and (get(ra_pwr_pil) == 1 or get(ra_pwr_copil) == 1) then
			vvi_mps = get(vvi_fpm_pilot) * 0.00508
			rad_alt_mtr = get(radio_altimeter_height_ft_pilot) * 0.3048
			if get(takeoff_st_flag) == 3 then
				if get(radio_altimeter_height_ft_pilot) > 164 and get(radio_altimeter_height_ft_pilot) < 820.21 
				and get(vvi_fpm_pilot) < -314.96063 then
					if ssos_gdown_dcnt_stt == 0 and ssos_dcnt_stt == 0 and ssos_test_stt == 0 then
						set(SSOS_warning_on, 1)
						ssos_lamp_flag = 1
						ssos_toff_stt = 1
					end
				else
					ssos_toff_stt = 0
				end
			elseif get(takeoff_st_flag) ~= 1 and get(takeoff_st_flag) ~= 3 and ssos_test_stt == 0 then
				if get(radio_altimeter_height_ft_pilot) < 820.21
				and get(deploy_ratio_n) == 0 and get(deploy_ratio_1) == 0 
				and get(deploy_ratio_2) == 0 and get(vvi_fpm_pilot) < 0 then
					if ssos_toff_stt == 0 and ssos_dcnt_stt == 0 then
						set(SSOS_warning_on, 1)
						ssos_lamp_flag = 1
						ssos_gdown_dcnt_stt = 1
					end
				else
					ssos_gdown_dcnt_stt = 0
				end
			end	
			desc_calc = vvi_mps <= ((rad_alt_mtr - 100) / 20) * -1 
			if get(radio_altimeter_height_ft_pilot) > 164 and get(radio_altimeter_height_ft_pilot) < 1968.5 then
				if (desc_calc and rad_alt_mtr > 300) or (rad_alt_mtr < 300 and vvi_mps < -7.5)  then
					if ssos_toff_stt == 0 and ssos_gdown_dcnt_stt == 0 and ssos_test_stt == 0 then
						set(SSOS_warning_on, 1)
						ssos_lamp_flag = 1
						ssos_dcnt_stt = 1
					end
				else
					ssos_dcnt_stt = 0
				end
			else
				ssos_dcnt_stt = 0					
			end
	
			if ssos_dcnt_stt + ssos_gdown_dcnt_stt + ssos_toff_stt == 0 and ssos_test_stt == 0 then
				set(SSOS_warning_on, 0)
				ssos_lamp_flag = 0
			end
			
		    if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then    
		        if ssos_lamp_flag == 1 then
		        	if ssos_lamp_timer < 2 then
		        		ssos_lamp_timer = ssos_lamp_timer + 0.05
		        	else
		        		ssos_lamp_timer = 0
		        	end
		        	if ssos_lamp_timer > 0 and ssos_lamp_timer < 1 then
		        		set(ssos_lmp, 1)
		        	elseif ssos_lamp_timer > 1 then
		        		set(ssos_lmp, 0)
		        	end
		        else
		        	ssos_lamp_timer = 0
		        	set(ssos_lmp, 0)		
		        end
		    end
			if get(ra_pwr_pil) == 1 or get(ra_pwr_copil) == 1 then   
				set(SSOS_ready_lamp, 1) 
			    if get(radio_altimeter_height_ft_pilot) < 2  then
			        if ssos_test_stt ~= 0 and get(takeoff_st_flag) == 1 then
			        	if ssos_test_timer < 10 then
			        		ssos_test_timer = ssos_test_timer + 0.05
			        		set(SSOS_warning_on, 1)
			        		ssos_lamp_flag = 1
			        	else
			        		ssos_test_timer = 10
			        		set(SSOS_warning_on, 0)
			        		ssos_lamp_flag = 0
			        	end
			        else
			        	ssos_test_timer = 0
			        end 
			    end
			else
				set(SSOS_ready_lamp, 0)
			end
	else
		set(SSOS_ready_lamp, 0)
		set(ssos_lmp, 0)
	end	
	
		if get(electro_emergency_network_flag) == 1 then
		if get(spu_mode_rh) == 0 then --com2
			set(audio_volume_com2, get(spu_volume_rh))
			-- set(audio_com_selection, 7)
			-- set(audio_selection_com2, get(com2_power))
			-- set(audio_selection_com1, 0)
			-- set(audio_selection_nav1, 0)
			-- set(audio_selection_nav2, 0) 
			-- set(audio_selection_adf1, 0)
			-- set(audio_selection_adf2, 0)
        	-- set(audio_selection_dme1, 0)
        	-- set(audio_selection_dme2, 0)
        elseif get(spu_mode_rh) == 2 then -- com1
        	set(audio_volume_com1, get(spu_volume_rh))
			-- set(audio_com_selection, 6)
			-- set(audio_selection_com1, get(com1_power))
			-- set(audio_selection_com2, 0)
			-- set(audio_selection_nav1, 0)
			-- set(audio_selection_nav2, 0) 
			-- set(audio_selection_adf1, 0)
			-- set(audio_selection_adf2, 0)
        	-- set(audio_selection_dme1, 0)
        	-- set(audio_selection_dme2, 0)
        -- elseif get(spu_mode_rh) == 4 then
        	-- if get(adf1_nav1_sw) == 0 then
	        	-- if get(adf1_power) == 3 then -- 2
	        		-- --set(audio_volume_adf1, get(spu_volume_rh)) 
	                -- set(audio_selection_com1, 0)
	                -- set(audio_selection_com2, 0)
	                -- set(audio_selection_nav1, 0)
	                -- set(audio_selection_nav2, 0)
	                -- set(audio_selection_adf1, 1)
	                -- set(audio_selection_adf2, 0)
	                -- set(audio_selection_dme1, 0)
	                -- set(audio_selection_dme2, 0)
	            -- else
	                -- set(audio_selection_com1, 0)
	                -- set(audio_selection_com2, 0)
	                -- set(audio_selection_nav1, 0)
	                -- set(audio_selection_nav2, 0)
	                -- set(audio_selection_adf1, 0)
	                -- set(audio_selection_adf2, 0)
	                -- set(audio_selection_dme1, 0)
	                -- set(audio_selection_dme2, 0)
	            -- end
	        -- else
	        	-- if get(nav1_power) == 1 then
		        	-- --set(audio_volume_nav1, get(spu_volume_rh)) 
	                -- set(audio_selection_com1, 0)
	                -- set(audio_selection_com2, 0)
	                -- set(audio_selection_nav1, 1)
	                -- set(audio_selection_nav2, 0)
	                -- set(audio_selection_adf1, 0)
	                -- set(audio_selection_adf2, 0)
	                -- set(audio_selection_dme1, 0)
	                -- set(audio_selection_dme2, 0)
	            -- else
	            	-- set(audio_selection_com1, 0)
	                -- set(audio_selection_com2, 0)
	                -- set(audio_selection_nav1, 0)
	                -- set(audio_selection_nav2, 0)
	                -- set(audio_selection_adf1, 0)
	                -- set(audio_selection_adf2, 0)
	                -- set(audio_selection_dme1, 0)
	                -- set(audio_selection_dme2, 0)
	            -- end
	        -- end
        -- elseif get(spu_mode_rh) == 5 then
			-- if get(adf2_nav2_sw) == 0 then
	        	-- if get(adf2_power) == 3 then
	        		-- --set(audio_volume_adf2, get(spu_volume_rh)) 
	                -- set(audio_selection_com1, 0)
	                -- set(audio_selection_com2, 0)
	                -- set(audio_selection_nav1, 0)
	                -- set(audio_selection_nav2, 0)
	                -- set(audio_selection_adf1, 0)
	                -- set(audio_selection_adf2, 1)
	                -- set(audio_selection_dme1, 0)
	                -- set(audio_selection_dme2, 0)
	            -- else
	                -- set(audio_selection_com1, 0)
	                -- set(audio_selection_com2, 0)
	                -- set(audio_selection_nav1, 0)
	                -- set(audio_selection_nav2, 0)
	                -- set(audio_selection_adf1, 0)
	                -- set(audio_selection_adf2, 0)
	                -- set(audio_selection_dme1, 0)
	                -- set(audio_selection_dme2, 0)
	            -- end
	        -- else
	        	-- if get(nav2_power) == 1 then
		        	-- --set(audio_volume_nav1, get(spu_volume_rh)) 
	                -- set(audio_selection_com1, 0)
	                -- set(audio_selection_com2, 0)
	                -- set(audio_selection_nav1, 0)
	                -- set(audio_selection_nav2, 1)
	                -- set(audio_selection_adf1, 0)
	                -- set(audio_selection_adf2, 0)
	                -- set(audio_selection_dme1, 0)
	                -- set(audio_selection_dme2, 0)
	            -- else
	            	-- set(audio_selection_com1, 0)
	                -- set(audio_selection_com2, 0)
	                -- set(audio_selection_nav1, 0)
	                -- set(audio_selection_nav2, 0)
	                -- set(audio_selection_adf1, 0)
	                -- set(audio_selection_adf2, 0)
	                -- set(audio_selection_dme1, 0)
	                -- set(audio_selection_dme2, 0)
	            -- end
	        -- end
		-- else
			-- set(audio_selection_com1, 0)
            -- set(audio_selection_com2, 0)
            -- set(audio_selection_nav1, 0)
            -- set(audio_selection_nav2, 0)
            -- set(audio_selection_adf1, 0)
            -- set(audio_selection_adf2, 0)
            -- set(audio_selection_dme1, 0)
            -- set(audio_selection_dme2, 0)
		-- end
	-- else
		-- set(audio_selection_com1, 0)
        -- set(audio_selection_com2, 0)
        -- set(audio_selection_nav1, 0)
        -- set(audio_selection_nav2, 0)
        -- set(audio_selection_adf1, 0)
        -- set(audio_selection_adf2, 0)
        -- set(audio_selection_dme1, 0)
        -- set(audio_selection_dme2, 0)
	end
	end

	if get(electro_emergency_network_flag) == 1 then
		if get(spu_mode_lh) == 0 then --com2
			set(audio_volume_com2, get(spu_volume_lh))
			set(audio_com_selection, 7)
			set(audio_selection_com2, get(com2_power))
			set(audio_selection_com1, 0)
			set(audio_selection_nav1, 0)
			set(audio_selection_nav2, 0) 
			set(audio_selection_adf1, 0)
			set(audio_selection_adf2, 0)
        	set(audio_selection_dme1, 0)
        	set(audio_selection_dme2, 0)
        elseif get(spu_mode_lh) == 2 then -- com1
        	set(audio_volume_com1, get(spu_volume_lh))
			set(audio_com_selection, 6)
			set(audio_selection_com1, get(com1_power))
			set(audio_selection_com2, 0)
			set(audio_selection_nav1, 0)
			set(audio_selection_nav2, 0) 
			set(audio_selection_adf1, 0)
			set(audio_selection_adf2, 0)
        	set(audio_selection_dme1, 0)
        	set(audio_selection_dme2, 0)
        elseif get(spu_mode_lh) == 4 then
        	if get(adf1_nav1_sw) == 0 then
	        	if get(adf1_power) == 3 then -- 2
	        		--set(audio_volume_adf1, get(spu_volume_lh)) 
	                set(audio_selection_com1, 0)
	                set(audio_selection_com2, 0)
	                set(audio_selection_nav1, 0)
	                set(audio_selection_nav2, 0)
	                set(audio_selection_adf1, 1)
	                set(audio_selection_adf2, 0)
	                set(audio_selection_dme1, 0)
	                set(audio_selection_dme2, 0)
	            else
	                set(audio_selection_com1, 0)
	                set(audio_selection_com2, 0)
	                set(audio_selection_nav1, 0)
	                set(audio_selection_nav2, 0)
	                set(audio_selection_adf1, 0)
	                set(audio_selection_adf2, 0)
	                set(audio_selection_dme1, 0)
	                set(audio_selection_dme2, 0)
	            end
	        else
	        	if get(nav1_power) == 1 then
		        	--set(audio_volume_nav1, get(spu_volume_lh)) 
	                set(audio_selection_com1, 0)
	                set(audio_selection_com2, 0)
	                set(audio_selection_nav1, 1)
	                set(audio_selection_nav2, 0)
	                set(audio_selection_adf1, 0)
	                set(audio_selection_adf2, 0)
	                set(audio_selection_dme1, 0)
	                set(audio_selection_dme2, 0)
	            else
	            	set(audio_selection_com1, 0)
	                set(audio_selection_com2, 0)
	                set(audio_selection_nav1, 0)
	                set(audio_selection_nav2, 0)
	                set(audio_selection_adf1, 0)
	                set(audio_selection_adf2, 0)
	                set(audio_selection_dme1, 0)
	                set(audio_selection_dme2, 0)
	            end
	        end
        elseif get(spu_mode_lh) == 5 then
			if get(adf2_nav2_sw) == 0 then
	        	if get(adf2_power) == 3 then
	        		--set(audio_volume_adf2, get(spu_volume_lh)) 
	                set(audio_selection_com1, 0)
	                set(audio_selection_com2, 0)
	                set(audio_selection_nav1, 0)
	                set(audio_selection_nav2, 0)
	                set(audio_selection_adf1, 0)
	                set(audio_selection_adf2, 1)
	                set(audio_selection_dme1, 0)
	                set(audio_selection_dme2, 0)
	            else
	                set(audio_selection_com1, 0)
	                set(audio_selection_com2, 0)
	                set(audio_selection_nav1, 0)
	                set(audio_selection_nav2, 0)
	                set(audio_selection_adf1, 0)
	                set(audio_selection_adf2, 0)
	                set(audio_selection_dme1, 0)
	                set(audio_selection_dme2, 0)
	            end
	        else
	        	if get(nav2_power) == 1 then
		        	--set(audio_volume_nav1, get(spu_volume_lh)) 
	                set(audio_selection_com1, 0)
	                set(audio_selection_com2, 0)
	                set(audio_selection_nav1, 0)
	                set(audio_selection_nav2, 1)
	                set(audio_selection_adf1, 0)
	                set(audio_selection_adf2, 0)
	                set(audio_selection_dme1, 0)
	                set(audio_selection_dme2, 0)
	            else
	            	set(audio_selection_com1, 0)
	                set(audio_selection_com2, 0)
	                set(audio_selection_nav1, 0)
	                set(audio_selection_nav2, 0)
	                set(audio_selection_adf1, 0)
	                set(audio_selection_adf2, 0)
	                set(audio_selection_dme1, 0)
	                set(audio_selection_dme2, 0)
	            end
	        end
		else
			set(audio_selection_com1, 0)
            set(audio_selection_com2, 0)
            set(audio_selection_nav1, 0)
            set(audio_selection_nav2, 0)
            set(audio_selection_adf1, 0)
            set(audio_selection_adf2, 0)
            set(audio_selection_dme1, 0)
            set(audio_selection_dme2, 0)
		end
	else
		set(audio_selection_com1, 0)
        set(audio_selection_com2, 0)
        set(audio_selection_nav1, 0)
        set(audio_selection_nav2, 0)
        set(audio_selection_adf1, 0)
        set(audio_selection_adf2, 0)
        set(audio_selection_dme1, 0)
        set(audio_selection_dme2, 0)
	end
end

function onAirportLoaded()
	set(hide_yoke, 0)
	set(left_wiper_sw, 0)
  set(right_wiper_sw, 0)
	if get(startup_running) == 1 then
		set(damper_1_on_off, 1)
		set(damper_2_on_off, 1)
		set(SPU_sw, 1)
		set(trim_RV_off_cup, 1)
		set(trim_RV_off, 1)
	else set(damper_1_on_off, 0)
		set(damper_2_on_off, 0)
		set(SPU_sw, 0)

	end
end