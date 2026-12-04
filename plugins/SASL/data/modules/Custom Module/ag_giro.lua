dr_f("phi_ind_deg3", "sim/cockpit/gyros/phi_ind_deg3")
dr_f("true_roll_pos", "sim/flightmodel/position/phi")
Cdr_i("left_roll_warn", "cust/t134/instruments/left_roll_warn")
Cdr_i("right_roll_warn", "cust/t134/instruments/right_roll_warn")
dr_f("airspeed_kts_pilot", "sim/cockpit2/gauges/indicators/airspeed_kts_pilot")
---------------------------------------------------------------------------------
dr_f("roll_electric_deg_pilot", "sim/cockpit2/gauges/indicators/roll_electric_deg_pilot")
Cdref("roll_AGD_deg_pilot", "cust/t134/flight_insts/roll_AGD_deg_pilot")
Cdref("roll_PP75_deg_pilot", "cust/t134/flight_insts/roll_PP75_deg_pilot")

dr_f("roll_AHARS_deg_pilot", "sim/cockpit2/gauges/indicators/roll_AHARS_deg_pilot")
dr_f("pitch_AHARS_deg_pilot", "sim/cockpit2/gauges/indicators/pitch_AHARS_deg_pilot")

dr_f("pitch_electric_deg_pilot", "sim/cockpit2/gauges/indicators/pitch_electric_deg_pilot")
Cdref("pitch_AGD_deg_pilot", "cust/t134/flight_insts/pitch_AGD_deg_pilot")
Cdref("pitch_PP75_deg_pilot", "cust/t134/flight_insts/pitch_PP75_deg_pilot")

dr_f("roll_AHARS_deg_copilot", "sim/cockpit2/gauges/indicators/roll_AHARS_deg_copilot")
Cdref("roll_PP75_deg_copilot", "cust/t134/flight_insts/roll_PP75_deg_copilot")
dr_f("pitch_AHARS_deg_copilot", "sim/cockpit2/gauges/indicators/pitch_AHARS_deg_copilot")
Cdref("pitch_PP75_deg_copilot", "cust/t134/flight_insts/pitch_PP75_deg_copilot")

Cdr_i("AG_blanc_LH", "cust/t134/flight_insts/AG_blanc_LH")
Cdr_i("AGD_off_lamp", "cust/t134/flight_insts/AGD_off_lamp")
Cdr_i("AG_blanc_RH", "cust/t134/flight_insts/AG_blanc_RH")

Cdr_i("PP_75_arretr", "cust/t134/flight_insts/PP_75_arretr")
Cdr_i("PP_75_arretr_copil", "cust/t134/flight_insts/PP_75_arretr_copil")

--------------------- BKK-18 -----------------------------
Cdr_i("bkk_sw", "cust/t134/flight_insts/bkk_sw")
Cdr_i("bkk_cup", "cust/t134/flight_insts/bkk_cup")
Cdr_i("bkk_control_sw", "cust/t134/flight_insts/bkk_control_sw")
Cdr_i("bkk_control_cup", "cust/t134/flight_insts/bkk_control_cup")
Cdr_i("bkk_ability_lamp", "cust/t134/flight_insts/bkk_ability_lamp")
Cdr_i("lost_contr_AGD_tab", "cust/t134/flight_insts/lost_contr_AGD_tab")
Cdr_i("lost_contr_AG_right_tab", "cust/t134/flight_insts/lost_contr_AG_right_tab")
Cdr_i("lost_contr_AG_left_tab", "cust/t134/flight_insts/lost_contr_AG_left_tab")

Cdr_i("LH_state", "cust/t134/flight_insts/LH_state")
Cdr_i("LH_state_2_p", "cust/t134/flight_insts/LH_state_2_p")
Cdr_i("LH_state_2_r", "cust/t134/flight_insts/LH_state_2_r")
Cdr_i("RH_state_2_p", "cust/t134/flight_insts/RH_state_2_p")
Cdr_i("RH_state_2_r", "cust/t134/flight_insts/RH_state_2_r")
Cdr_i("RH_state", "cust/t134/flight_insts/RH_state")
Cdr_i("LH_arret", "cust/t134/flight_insts/LH_arret")
Cdr_i("RH_arret", "cust/t134/flight_insts/RH_arret")
Cdr_i("LH_ag_anim", "cust/t134/flight_insts/LH_ag_anim")
Cdr_i("RH_ag_anim", "cust/t134/flight_insts/RH_ag_anim")
-------------------------------------------------------------------

local bkk_war_AGD_flag = 0
local bkk_war_AG_left_flag = 0
local bkk_war_AG_right_flag = 0
local bkk_test_flag = 0
local bkk_test_timer = 0
function update()
	-------------- AGD-1S --------------------
if get(agd_sw) == 1 and get(pt200c_AGD_state) == 1 then
		if get(onground_any) == 1 then
			if get(roll_AGD_deg_pilot) - get(roll_electric_deg_pilot) > 0.5 then -- !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
				 set(roll_AGD_deg_pilot, get(roll_AGD_deg_pilot) - 0.01) -- 0.02
			elseif get(roll_AGD_deg_pilot) - get(roll_electric_deg_pilot) < -0.5 then
				 set(roll_AGD_deg_pilot, get(roll_AGD_deg_pilot) + 0.01) -- 0.02
			else  set(roll_AGD_deg_pilot, get(roll_electric_deg_pilot))
			end
		else  set(roll_AGD_deg_pilot, get(roll_electric_deg_pilot))
		end
	else 
		if get(roll_AGD_deg_pilot) > -0.034 then
			set(roll_AGD_deg_pilot, get(roll_AGD_deg_pilot) - 0.02)
		else  set(roll_AGD_deg_pilot, -0.034)
		end
	end

	if get(agd_sw) == 1 and get(pt200c_AGD_state) == 1 then
		if get(onground_any) == 1 then
			if get(pitch_AGD_deg_pilot) - get(pitch_electric_deg_pilot) > 0.1 then     -- 0.5
				 set(pitch_AGD_deg_pilot, get(pitch_AGD_deg_pilot) - 0.01) -- 0.02
			elseif get(pitch_AGD_deg_pilot) - get(pitch_electric_deg_pilot) < -0.1 then
				 set(pitch_AGD_deg_pilot, get(pitch_AGD_deg_pilot) + 0.01)
			else  set(pitch_AGD_deg_pilot, get(pitch_electric_deg_pilot))
			end
		else	set(pitch_AGD_deg_pilot, get(pitch_electric_deg_pilot))	
		end
	else if get(pitch_AGD_deg_pilot) > 0.24 then
			set(pitch_AGD_deg_pilot, get(pitch_AGD_deg_pilot) - 0.02)
		else  set(pitch_AGD_deg_pilot, 0.24)
		end
	end

	-------------------- PP-75 left ------------------------
local kren_otklon = math.random(-70, -1)
	
	if get(ag_left_sw) == 1 and get(pt200c_AG_left_state) == 1 and get(LH_arret) == 1 then
		if get(onground_any) == 1 then
			if get(roll_PP75_deg_pilot) - get(roll_AHARS_deg_pilot) > 0.1 then -- 0.5
				 set(roll_PP75_deg_pilot, get(roll_PP75_deg_pilot) - 0.1) --0.015
				 set(LH_state, 1)
			elseif get(roll_PP75_deg_pilot) - get(roll_AHARS_deg_pilot) < -0.1 then -- -0.5
				 set(roll_PP75_deg_pilot, get(roll_PP75_deg_pilot) + 0.1) --0.015
				 set(LH_state, 1)
			else  set(roll_PP75_deg_pilot, get(roll_AHARS_deg_pilot))
			end
		else set(roll_PP75_deg_pilot, get(roll_AHARS_deg_pilot))	
		end
	else --set(AG_blanc_LH, 1) 
		if get(roll_PP75_deg_pilot) > kren_otklon and get(pt200c_AG_left_state) == 1 and get(ag_left_sw) == 1 and get(LH_state) == 0 then
			set(roll_PP75_deg_pilot, get(roll_PP75_deg_pilot) - 0.115)
		-- else  set(roll_PP75_deg_pilot, kren_otklon)
		end
	end 
	
	----pitch----

	if get(ag_left_sw) == 1 and get(pt200c_AG_left_state) == 1 and get(LH_arret) == 1 then
		if get(onground_any) == 1 then
			if get(pitch_PP75_deg_pilot) - get(pitch_AHARS_deg_pilot) > 0.1 then -- 0.5
				 set(pitch_PP75_deg_pilot, get(pitch_PP75_deg_pilot) - 0.1) -- 0.01
				 set(LH_state, 1)
			elseif get(pitch_PP75_deg_pilot) - get(pitch_AHARS_deg_pilot) < -0.1 then
				 set(pitch_PP75_deg_pilot, get(pitch_PP75_deg_pilot) + 0.1) --0.01
				 set(LH_state, 1)
			else  set(pitch_PP75_deg_pilot, get(pitch_AHARS_deg_pilot))
			end
		else set(pitch_PP75_deg_pilot, get(pitch_AHARS_deg_pilot))
		end
	else if get(pitch_PP75_deg_pilot) > math.random(-70, -1) and get(pt200c_AG_left_state) == 1 and get(ag_left_sw) == 1 and get(LH_state) == 0 then
			set(pitch_PP75_deg_pilot, get(pitch_PP75_deg_pilot) - 0.08)
		-- else  set(pitch_PP75_deg_pilot, -54)
		end
	end

	if get(PP_75_arretr) == 1 and get(ag_left_sw) == 1 and get(pt200c_AG_left_state) == 1 then
		if get(roll_PP75_deg_pilot) - get(roll_AHARS_deg_pilot) > 0.5 then
			 set(roll_PP75_deg_pilot, get(roll_PP75_deg_pilot) - 0.15) --0.25
		elseif get(roll_PP75_deg_pilot) - get(roll_AHARS_deg_pilot) < -0.5 then
			 set(roll_PP75_deg_pilot, get(roll_PP75_deg_pilot) + 0.15) --0.25
		else  set(roll_PP75_deg_pilot, get(roll_AHARS_deg_pilot))
		end
		if get(pitch_PP75_deg_pilot) - get(pitch_AHARS_deg_pilot) > 0.5 then
			 set(pitch_PP75_deg_pilot, get(pitch_PP75_deg_pilot) - 0.15) --0.25
		elseif get(pitch_PP75_deg_pilot) - get(pitch_AHARS_deg_pilot) < -0.5 then
			 set(pitch_PP75_deg_pilot, get(pitch_PP75_deg_pilot) + 0.15) --0.25
		else  set(pitch_PP75_deg_pilot, get(pitch_AHARS_deg_pilot))
		end
	end
	-------------------- PP-75 right ------------------------
	if get(ag_right_sw) == 1 and get(pt_1500c_volt) > 35 and get(RH_arret) == 1 then --get(pt200c_AG_left_state) == 1
		if get(onground_any) == 1 then
			if get(roll_PP75_deg_copilot) - get(roll_AHARS_deg_copilot) > 0.5 then
				 set(roll_PP75_deg_copilot, get(roll_PP75_deg_copilot) - 0.1)
				 set(RH_state, 1)
			elseif get(roll_PP75_deg_copilot) - get(roll_AHARS_deg_copilot) < -0.5 then
				 set(roll_PP75_deg_copilot, get(roll_PP75_deg_copilot) + 0.1)
			else  set(roll_PP75_deg_copilot, get(roll_AHARS_deg_copilot))
			     set(RH_state, 1)
			end
		else set(roll_PP75_deg_copilot, get(roll_AHARS_deg_copilot))
		end
	else --set(AG_blanc_RH, 1) 
		if get(roll_PP75_deg_copilot) < math.random(70, 30) and get(pt_1500c_volt) > 35 and get(ag_right_sw) == 1 and get(RH_state) == 0 then
			set(roll_PP75_deg_copilot, get(roll_PP75_deg_copilot) + 0.115)
		-- else  set(roll_PP75_deg_copilot, 55)
		end
	end 

	if get(ag_right_sw) == 1 and get(pt_1500c_volt) > 35 and get(RH_arret) == 1 then
		if get(onground_any) == 1 then
			if get(pitch_PP75_deg_copilot) - get(pitch_AHARS_deg_pilot) > 0.5 then
				 set(pitch_PP75_deg_copilot, get(pitch_PP75_deg_copilot) - 0.1)
				 set(RH_state, 1)
			elseif get(pitch_PP75_deg_copilot) - get(pitch_AHARS_deg_pilot) < -0.5 then
				 set(pitch_PP75_deg_copilot, get(pitch_PP75_deg_copilot) + 0.1)
				 set(RH_state, 1)
			else  set(pitch_PP75_deg_copilot, get(pitch_AHARS_deg_pilot))
			end
		else set(pitch_PP75_deg_copilot, get(pitch_AHARS_deg_pilot))
		end
	else if get(pitch_PP75_deg_copilot) < math.random(70, 30) and get(pt_1500c_volt) > 35 and get(ag_right_sw) == 1 and get(RH_state) == 0 then
			set(pitch_PP75_deg_copilot, get(pitch_PP75_deg_copilot) + 0.08)
		-- else  set(pitch_PP75_deg_copilot, 32)
		end
	end

	if get(PP_75_arretr_copil) == 1 and get(ag_right_sw) == 1 and get(pt_1500c_volt) > 35 then
		if get(roll_PP75_deg_copilot) - get(roll_AHARS_deg_copilot) > 0.5 then
			 set(roll_PP75_deg_copilot, get(roll_PP75_deg_copilot) - 0.25)
		elseif get(roll_PP75_deg_copilot) - get(roll_AHARS_deg_copilot) < -0.5 then
			 set(roll_PP75_deg_copilot, get(roll_PP75_deg_copilot) + 0.25)
		else  set(roll_PP75_deg_copilot, get(roll_AHARS_deg_copilot))
		end
		if get(pitch_PP75_deg_copilot) - get(pitch_AHARS_deg_pilot) > 0.5 then
			 set(pitch_PP75_deg_copilot, get(pitch_PP75_deg_copilot) - 0.25)
		elseif get(pitch_PP75_deg_copilot) - get(pitch_AHARS_deg_pilot) < -0.5 then
			 set(pitch_PP75_deg_copilot, get(pitch_PP75_deg_copilot) + 0.25)
		else  set(pitch_PP75_deg_copilot, get(pitch_AHARS_deg_pilot))
		end
	end
			------------- BKK-18 -------------------
	if get(bkk_cup) == 0 then
		set(bkk_sw, 1)                          
	end
	if get(bkk_control_sw) == 1 or get(bkk_control_sw) == -1 then
		--set(bkk_ability_lamp, 1)
		set(bkk_control_cup, 1)
	--else set(bkk_ability_lamp, 0)
	end

	if get(bkk_sw) == 1 then
		if get(electro_emergency_network_flag) == 1 then
			if math.abs(get(roll_AGD_deg_pilot)) - math.abs(get(true_roll_pos)) > 7 then
				bkk_war_AGD_flag = 1
			else bkk_war_AGD_flag = 0
			end
			if math.abs(get(roll_PP75_deg_pilot)) - math.abs(get(true_roll_pos)) > 7 then
				bkk_war_AG_left_flag = 1
			else bkk_war_AG_left_flag = 0
			end
			if math.abs(get(roll_PP75_deg_copilot)) - math.abs(get(true_roll_pos)) > 7 then
				bkk_war_AG_right_flag = 1
			else bkk_war_AG_right_flag = 0
			end
		end
	end

	if get(electro_emergency_network_flag) == 1 then
		if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then	
			if get(bkk_sw) == 1 then
				set(lost_contr_AG_left_tab, 0)
				if get(pt_1500c_volt) > 36 then
					set(lost_contr_AG_right_tab, 0)
				else
					set(lost_contr_AG_right_tab, 1)
				end
			else 
				set(lost_contr_AG_left_tab, 1)
				set(lost_contr_AG_right_tab, 1)
			end
		else
			set(lost_contr_AG_left_tab, 1)
			set(lost_contr_AG_right_tab, 1)
		end
	else 
		set(lost_contr_AG_left_tab, 0)
		set(lost_contr_AG_right_tab, 0)
	end

	        ------------ warnings ------------------
	if get(electro_emergency_network_flag) == 1 then
		if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then	
			if bkk_test_flag == 0 then
				if bkk_war_AGD_flag == 1 or (get(agd_sw) == 0 or get(pt200c_AGD_state) == 0) then
					set(AGD_off_lamp, 1) set(lost_contr_AGD_tab, 1)
				else set(AGD_off_lamp, 0) set(lost_contr_AGD_tab, 0)
				end
				if bkk_war_AG_left_flag == 1 or (get(ag_left_sw) == 0 or get(pt200c_AG_left_state) == 0) then
					set(AG_blanc_LH, 1)
				else set(AG_blanc_LH, 0)
				end
				if bkk_war_AG_right_flag == 1 or (get(ag_right_sw) == 0 or get(pt200c_AG_left_state) == 0) then
					set(AG_blanc_RH, 1)
				else set(AG_blanc_RH, 0)
				end
			end
		else
			set(lost_contr_AGD_tab, 1)
		end
	else set(AGD_off_lamp, 0) set(lost_contr_AGD_tab, 0) set(AG_blanc_RH, 1) set(AG_blanc_RH, 1)
	end

	if get(electro_emergency_network_flag) == 1 and get(bkk_sw) == 1 then	
		if get(bkk_control_sw) == 1 or get(bkk_control_sw) == -1 then
			bkk_test_flag = 1
			if bkk_test_timer < 200 then
				bkk_test_timer = bkk_test_timer + 1
			else bkk_test_timer = 200
			end
			if bkk_test_timer > 195 then
			set(AGD_off_lamp, 1) set(lost_contr_AGD_tab, 1) set(AG_blanc_LH, 1) set(AG_blanc_RH, 1) 
			set(left_roll_warn, 1) set(right_roll_warn, 1) set(bkk_ability_lamp, 1)
			end
		else bkk_test_timer = 0 bkk_test_flag = 0 set(bkk_ability_lamp, 0)
		end
		if get(bkk_control_sw) == 0 then
			if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then	
				if get(airspeed_kts_pilot) > 153.89 then  
					if get(roll_electric_deg_pilot) > 33 then set(right_roll_warn, 1) else  set(right_roll_warn, 0) end
					if get(roll_electric_deg_pilot) < -33 then set(left_roll_warn, 1) else  set(left_roll_warn, 0) end
				elseif get(autopilot_mode) == 2 then
					if get(roll_electric_deg_pilot) > 24 then set(right_roll_warn, 1) else  set(right_roll_warn, 0) end
					if get(roll_electric_deg_pilot) < -24 then set(left_roll_warn, 1) else  set(left_roll_warn, 0) end	
				else 			
					if get(roll_electric_deg_pilot) > 15 then set(right_roll_warn, 1) else  set(right_roll_warn, 0) end
					if get(roll_electric_deg_pilot) < -15 then set(left_roll_warn, 1) else  set(left_roll_warn, 0) end	
				end
			else
				set(left_roll_warn, 1) 
				set(right_roll_warn, 1)
			end
		end
	else set(bkk_ability_lamp, 0) set(right_roll_warn, 0) set(right_roll_warn, 0) set(AG_blanc_LH, 1) set(AG_blanc_RH, 1)
	end

	
	if get(ag_left_sw) == 0 then
	set(LH_state, 0)
	end
	
	if get(ag_right_sw) == 0 then
	set(RH_state, 0)
	end
	
	if get(LH_state) == 1 and get(pitch_PP75_deg_pilot) > -0.5 and get(pitch_PP75_deg_pilot) < 0.5 then
	set(LH_state_2_p, 1)

	end
   
    if get(LH_state) == 1 and get(roll_PP75_deg_pilot) > -0.5 and get(roll_PP75_deg_pilot) < 0.5 then
    set(LH_state_2_r, 1)

	end
	
	if get(LH_state_2_p) == 1 then
	set(pitch_PP75_deg_pilot, get(pitch_AHARS_deg_pilot))
	end
		
	if get(LH_state_2_r) == 1 then
	set(roll_PP75_deg_pilot, get(roll_AHARS_deg_pilot))
	end

	if get(RH_state) == 1 and get(pitch_PP75_deg_copilot) > -0.5 and get(pitch_PP75_deg_copilot) < 0.5 then
	set(RH_state_2_p, 1)

	end
   
    if get(RH_state) == 1 and get(roll_PP75_deg_copilot) > -0.5 and get(roll_PP75_deg_copilot) < 0.5 then
    set(RH_state_2_r, 1)

	end
	
	if get(RH_state_2_p) == 1 then
	set(pitch_PP75_deg_copilot, get(pitch_AHARS_deg_copilot))
	end

	if get(RH_state_2_r) == 1 then
	set(roll_PP75_deg_copilot, get(roll_AHARS_deg_copilot))
	end
	
	if get(LH_state) == 1 and get(onground_any) == 0 then
	set(LH_state_2_p, 1)
	set(LH_state_2_r, 1)
	end
    
	if get(RH_state) == 1 and get(onground_any) == 0 then
    set(RH_state_2_p, 1)
	set(RH_state_2_r, 1)
	end

end