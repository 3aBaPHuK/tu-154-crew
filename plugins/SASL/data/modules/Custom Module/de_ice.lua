

dr_f("left_wing_ice", "sim/flightmodel/failures/frm_ice")  	    --ice on the left wing
dr_f("right_wing_ice", "sim/flightmodel/failures/frm_ice2")  	    --ice on the right wing
dr_f_arr_get("inlet_ice_L_engine", "sim/flightmodel/failures/inlet_ice_per_engine", 1)
dr_f_arr_get("inlet_ice_R_engine", "sim/flightmodel/failures/inlet_ice_per_engine", 2)    -- ice on intakes/inlets of engines 0-7
dr_f("pitot_ice_pilot", "sim/flightmodel/failures/pitot_ice" )     --ice on pitot probe, pilot side
dr_f("pitot_ice_copilot", "sim/flightmodel/failures/pitot_ice2")      --ice on pitot tube, copilot side
dr_f("stat_ice_pilot", "sim/flightmodel/failures/stat_ice")      --ice on static port, pilot side
dr_f("stat_ice_copilot", "sim/flightmodel/failures/stat_ice2")     --ice on static port, copilot side
dr_f("aoa_ice", "sim/flightmodel/failures/aoa_ice")     --ice on AOA sensor, pilot side
dr_f("aoa_ice2", "sim/flightmodel/failures/aoa_ice2")

--"sim/flightmodel/failures/window_ice "     --ice on cockpit window, affecting your ability to look outside
--"sim/cockpit2/ice/ice_window_heat_on"
--[[dr_i("pitot_heat_on_pilot", "sim/cockpit2/ice/ice_pitot_heat_on_pilot")
dr_i("pitot_heat_on_copilot", "sim/cockpit2/ice/ice_pitot_heat_on_copilot")--]]
--[[dr_i("static_heat_on_pilot", "sim/cockpit2/ice/ice_static_heat_on_pilot")
dr_i("static_heat_on_copilot", "sim/cockpit2/ice/ice_static_heat_on_copilot")
dr_i("ice_AOA_heat_on", "sim/cockpit2/ice/ice_AOA_heat_on")--]]
--"sim/cockpit2/ice/ice_AOA_heat_on_copilot"

--[[dr_i_arr_get("anti_ice_L_engine", "sim/cockpit2/ice/cowling_thermal_anti_ice_per_engine", 1)
dr_i_arr_get("anti_ice_R_engine", "sim/cockpit2/ice/cowling_thermal_anti_ice_per_engine", 2) --engine TAI on engines 0-7         
dr_i("all_wings_hot_bleed_air_on", "sim/cockpit2/ice/ice_surface_hot_bleed_air_on") --]]             --wing thermal anti-ice each wing
--[[sim/cockpit2/ice/ice_surface_hot_bleed_air_left_on                --wing thermal anti-ice left wing
sim/cockpit2/ice/ice_surface_hot_bleed_air_right_on--]]                --wing thermal anti-ice right wing


Cdr_i("deice_detect_RIO_sw", "cust/t134/instruments/deice_detect_RIO_sw")
dr_i("ice_detect_on", "sim/cockpit2/ice/ice_detect_on")
Cdr_i("ice_detected_lhtboard", "cust/t134/instruments/ice_detected_lhtboard")
--dr_i("ice", "sim/cockpit2/annunciators/ice")

Cdr_i("all_engn_dice", "cust/t134/instruments/all_engn_dice")
dr_i_arr_get("cowling_thermal_anti_ice_per_engine_1", "sim/cockpit2/ice/cowling_thermal_anti_ice_per_engine", 1)
dr_i_arr_get("cowling_thermal_anti_ice_per_engine_2", "sim/cockpit2/ice/cowling_thermal_anti_ice_per_engine", 2)

Cdr_i("all_wings_dice", "cust/t134/instruments/all_wings_dice")
dr_i("ice_surface_hot_bleed_air_on", "sim/cockpit2/ice/ice_surface_hot_bleed_air_on")
Cdr_i("wings_dice_shut_lightboard", "cust/t134/instruments/wings_dice_shut_lightboard")
Cdr_i("wings_dice_open_lightboard", "cust/t134/instruments/wings_dice_open_lightboard")

Cdr_i("stab_dice", "cust/t134/instruments/stab_dice")
Cdr_i("stab_dice_lhtboard", "cust/t134/instruments/stab_dice_lhtboard")
Cdr_i("stab_dice_cup", "cust/t134/instruments/stab_dice_cup")
Cdr_i("so_121vm_check", "cust/t134/instruments/so_121vm_check")
Cdr_i("so_121vm_check_cup", "cust/t134/instruments/so_121vm_check_cup")

Cdr_i("pilot_windshld_dice", "cust/t134/instruments/pilot_windshld_dice")
Cdr_i("copilot_windshld_dice", "cust/t134/instruments/copilot_windshld_dice")
dr_i("ice_window_heat_on", "sim/cockpit2/ice/ice_window_heat_on")

Cdr_i("ppd_AOA_pilot_heat", "cust/t134/instruments/ppd_AOA_pilot_heat")
dr_i("ice_pitot_heat_on_pilot", "sim/cockpit2/ice/ice_pitot_heat_on_pilot")
dr_i("ice_static_heat_on_pilot", "sim/cockpit2/ice/ice_static_heat_on_pilot")
dr_i("ice_AOA_heat_on", "sim/cockpit2/ice/ice_AOA_heat_on")

Cdr_i("ppd_AOA_copilot_heat", "cust/t134/instruments/ppd_AOA_copilot_heat")
dr_i("ice_pitot_heat_on_copilot", "sim/cockpit2/ice/ice_pitot_heat_on_copilot")
dr_i("ice_static_heat_on_copilot", "sim/cockpit2/ice/ice_static_heat_on_copilot")
--dr_i("ice_AOA_heat_on_copilot", "sim/cockpit2/ice/ice_AOA_heat_on_copilot")

Cdr_i("ppd_AOA_pilot_heat_test_knob", "cust/t134/instruments/ppd_AOA_pilot_heat_test_knob")
Cdr_i("ppd_AOA_copilot_heat_test_knob", "cust/t134/instruments/ppd_AOA_copilot_heat_test_knob")
Cdr_i("ppd_AOA_pilot_heat_test_lamp", "cust/t134/instruments/ppd_AOA_pilot_heat_test_lamp")
Cdr_i("ppd_AOA_copilot_heat_test_lamp", "cust/t134/instruments/ppd_AOA_copilot_heat_test_lamp")
dr_i("rel_ice_pitot_heat1", "sim/operation/failures/rel_ice_pitot_heat1")
dr_i("rel_ice_pitot_heat2", "sim/operation/failures/rel_ice_pitot_heat2")

dr_f("indicated_airspeed", "sim/flightmodel/position/indicated_airspeed")

Cdref("de_ice_L_engn_tmp_ndl", "cust/t134/instruments/de_ice_L_engn_tmp_ndl")
Cdref("de_ice_R_engn_tmp_ndl", "cust/t134/instruments/de_ice_R_engn_tmp_ndl")
Cdref("de_ice_wings_temp_ndl", "cust/t134/instruments/de_ice_wings_temp_ndl")
dr_f("outside_air_LE_temp_degc", "sim/cockpit2/temperature/outside_air_LE_temp_degc")
Cdref("outside_air_temp_ndl", "cust/t134/instruments/outside_air_temp_ndl")

  local fps_ = 0
  local sec_count = 0
  local num_up = 0
local function sec_counter(count_num)
  if get(frame_rate_proc) ~= 0 then
    fps_ = 1 / get(frame_rate_proc)
  end
  if sec_count <= count_num then  
    num_up = num_up + 1
    sec_count = round(num_up / fps_)
  else sec_count = 0 num_up = 0
  end
return sec_count
end

  local sec_count_ = 0
  local num_up_ = 0
local function sec_counter_(count_num)
  if get(frame_rate_proc) ~= 0 then
    fps_ = 1 / get(frame_rate_proc)
  end
  if sec_count_ <= count_num then  
    num_up_ = num_up_ + 1
    sec_count_ = round(num_up_ / fps_)
  else sec_count_ = 0 num_up_ = 0
  end
return sec_count_
end

  local sec__count_ = 0
  local num__up_ = 0
local function sec__counter_(count_num)
  if get(frame_rate_proc) ~= 0 then
    fps_ = 1 / get(frame_rate_proc)
  end
  if sec__count_ <= count_num then  
    num__up_ = num__up_ + 1
    sec__count_ = round(num__up_ / fps_)
  else sec__count_ = 0 num__up_ = 0
  end
return sec__count_
end

local flag_SO_check = 0

local de_ice_L_engn_temp = 0
local de_ice_R_engn_temp = 0
local de_ice_wings_temp = 0
local ppd1_heat_timer = 0
local ppd1_heat_tik = 0
local ppd2_heat_timer = 0
local ppd2_heat_tik = 0
local ice = 0
local icing_total = 0

function update()
	if get(frame_rate_period) ~= 0 then
		if get(electro_emergency_network_flag) == 1 then
  			if get(stab_dice) == 1 or get(stab_dice) == 0 then
  				set(stab_dice_lhtboard, 0)
			else 
				if sec_counter(120) > 20 and sec_counter(120) <= 120 then
					set(stab_dice_lhtboard, 0)
				else set(stab_dice_lhtboard, 1)
				end
			end
	----------------------------------------------------------------------------------
  			if get(all_engn_dice) == 1 then
  				set(cowling_thermal_anti_ice_per_engine_1, 1)
  				set(cowling_thermal_anti_ice_per_engine_2, 1)
  				if get(inlet_ice_L_engine) > 0.001 then
  					set(inlet_ice_L_engine, get(inlet_ice_L_engine) + 0.00018)
  				elseif get(inlet_ice_L_engine) < 0.00019 then
  					set(inlet_ice_L_engine, 0)
  				end
  				if get(inlet_ice_R_engine) > 0.001 then	
  					set(inlet_ice_R_engine, get(inlet_ice_R_engine) + 0.00018)
  				elseif get(inlet_ice_R_engine) < 0.00019 then
  					set(inlet_ice_R_engine, 0)
  				end

  				de_ice_L_engn_temp = (get(ENGN_ITT_c_LH) + get(outside_air_LE_temp_degc)) / 2
				de_ice_R_engn_temp = (get(ENGN_ITT_c_RH) + get(outside_air_LE_temp_degc)) / 2
				if get(de_ice_L_engn_tmp_ndl) - de_ice_L_engn_temp > 5 then
					set(de_ice_L_engn_tmp_ndl, get(de_ice_L_engn_tmp_ndl) - 1)
				elseif get(de_ice_L_engn_tmp_ndl) - de_ice_L_engn_temp < -5 then
					set(de_ice_L_engn_tmp_ndl, get(de_ice_L_engn_tmp_ndl) + 1)
				else set(de_ice_L_engn_tmp_ndl, de_ice_L_engn_temp)
				end
				if get(de_ice_R_engn_tmp_ndl) - de_ice_R_engn_temp > 5 then
					set(de_ice_R_engn_tmp_ndl, get(de_ice_R_engn_tmp_ndl) - 1)
				elseif get(de_ice_R_engn_tmp_ndl) - de_ice_R_engn_temp < -5 then
					set(de_ice_R_engn_tmp_ndl, get(de_ice_R_engn_tmp_ndl) + 1)
				else set(de_ice_R_engn_tmp_ndl, de_ice_R_engn_temp)
				end

  			else set(cowling_thermal_anti_ice_per_engine_1, 0)
				 set(cowling_thermal_anti_ice_per_engine_2, 0)
  			end
  			set(outside_air_temp_ndl, get(outside_air_LE_temp_degc))
  	----------------------------------------------------------------------------------
  			if get(all_wings_dice) == 1 then
  				set(ice_surface_hot_bleed_air_on, 1)
  				if get(left_wing_ice) > 0.001 then	
  					set(left_wing_ice, get(left_wing_ice) + 0.00018)
  				elseif get(left_wing_ice) < 0.00019 then
  					set(left_wing_ice, 0)
  				end
  				if get(right_wing_ice) > 0.001 then
  					set(right_wing_ice, get(right_wing_ice) + 0.00018)
  				elseif get(right_wing_ice) < 0.00019 then
  					set(right_wing_ice, 0)
  				end

  				de_ice_wings_temp = (get(ENGN_ITT_c_LH) + get(outside_air_LE_temp_degc)) / 3
  				if get(de_ice_wings_temp_ndl) - de_ice_wings_temp > 5 then
					set(de_ice_wings_temp_ndl, get(de_ice_wings_temp_ndl) - 1)
				elseif get(de_ice_wings_temp_ndl) - de_ice_wings_temp < -5 then
					set(de_ice_wings_temp_ndl, get(de_ice_wings_temp_ndl) + 1)
				else set(de_ice_wings_temp_ndl, de_ice_wings_temp)
				end
  			else set(ice_surface_hot_bleed_air_on, 0)
  			end
  	---------------------------------------------------------------------------------		
  			if get(deice_detect_RIO_sw) == 1 then
  				set(ice_detect_on, 1)
  			else set(ice_detect_on, 0)
  			end
  	---------------------------------------------------------------------------------
  			if get(emergency_115_state) == 1 then	
  				if get(ice_detect_on) == 1 and ice == 1 then
  					set(ice_detected_lhtboard, 1)
  				else set(ice_detected_lhtboard, 0) 
  				end			
				
				if get(aoa_ice2) > 0.03 then
					icing_total = sec_counter_(144)
					ice = 1
				end
				if icing_total >= 144 then
					set(aoa_ice2, 0)
					icing_total = 0
					ice = 0
				end
--[[sasl.logInfo("++++++++++++++++++ icing_total : "..icing_total)
sasl.logInfo("++++++++++++++++++ ice : "..ice)--]]
  				if get(ice_detect_on) == 0 and get(so_121vm_check) == 1 then
  					flag_SO_check = 1	
  				end
  				if flag_SO_check == 1 then
  					local tyu = sec__counter_(20)
  					if tyu > 2 and tyu < 20 then
  						set(ice_detected_lhtboard, 1)
  					else set(ice_detected_lhtboard, 0)
  					end
  					if tyu >= 20 then
  						flag_SO_check = 0
  					end
  				end
  			end
    --------------------------------------------------------------------------------

  			if get(ppd_AOA_pilot_heat) == 1 then
            	set(ice_pitot_heat_on_pilot, 1)
            	set(ice_static_heat_on_pilot, 1)
            	set(ice_AOA_heat_on, 1)
            	if get(pitot_ice_pilot)	> 0.001 then
            		set(pitot_ice_pilot, get(pitot_ice_pilot) + 0.00018)
            		set(stat_ice_pilot, get(stat_ice_pilot) + 0.00018)
            		set(aoa_ice, get(aoa_ice) + 0.00018)
            	elseif get(pitot_ice_pilot)	< 0.00019 then
            		set(pitot_ice_pilot, 0)
            		set(stat_ice_pilot, 0)
            		set(aoa_ice, 0)
            	end
            else set(ice_pitot_heat_on_pilot, 0)
 				set(ice_static_heat_on_pilot, 0)
 				set(ice_AOA_heat_on, 0)
 			end
 			if get(ppd_AOA_copilot_heat) == 1 then
            	set(ice_pitot_heat_on_copilot, 1)
            	set(ice_static_heat_on_copilot, 1)
            	if get(pitot_ice_copilot)	> 0.001 then
            		set(pitot_ice_copilot, get(pitot_ice_copilot) + 0.00018)
            		set(stat_ice_copilot, get(stat_ice_copilot) + 0.00018)
            	elseif get(pitot_ice_copilot)	< 0.00019 then
            		set(pitot_ice_copilot, 0)
            		set(stat_ice_copilot, 0)
            	end
            else set(ice_pitot_heat_on_copilot, 0)
 				set(ice_static_heat_on_copilot, 0)
 			end
 			if get(ppd_AOA_pilot_heat_test_knob) == 1 and get(rel_ice_pitot_heat1) < 6 then
				set(ppd_AOA_pilot_heat_test_lamp, 1)
			else set(ppd_AOA_pilot_heat_test_lamp, 0)
			end
			 if get(ppd_AOA_copilot_heat_test_knob) == 1 and get(rel_ice_pitot_heat2) < 6 then
				set(ppd_AOA_copilot_heat_test_lamp, 1)
			else set(ppd_AOA_copilot_heat_test_lamp, 0)
			end
	--------------------------------------------------------------------------
			if get(ppd_AOA_pilot_heat) == 1 and get(indicated_airspeed) < 50 then
				ppd1_heat_tik = ppd1_heat_tik + 1
				ppd1_heat_timer = ppd1_heat_tik * (get(frame_rate_proc) / 60)
				if get(outside_air_temp_degc) > 0 then
					if ppd1_heat_timer >= 3 then
						set(rel_ice_pitot_heat1, 6)
					end
				end
				if get(outside_air_temp_degc) < 0 then
					if ppd1_heat_timer >= 10 then
						set(rel_ice_pitot_heat1, 6)
					end
				end
			else ppd1_heat_tik = 0
				if get(rel_ice_pitot_heat1) ~= 6 then
					ppd1_heat_timer = ppd1_heat_timer - 0.001
					if ppd1_heat_timer < 0 then
						ppd1_heat_timer = 0
					end
				else ppd1_heat_timer = 0
				end
			end

			if get(ppd_AOA_copilot_heat) == 1 and get(indicated_airspeed) < 50 then
				ppd2_heat_tik = ppd2_heat_tik + 1
				ppd2_heat_timer = (ppd2_heat_tik * get(frame_rate_proc)) / 60
				if get(outside_air_temp_degc) > 0 then
					if ppd2_heat_timer >= 3 then
						set(rel_ice_pitot_heat2, 6)
					end
				end
				if get(outside_air_temp_degc) < 0 then
					if ppd2_heat_timer >= 10 then
						set(rel_ice_pitot_heat2, 6)
					end
				end
			else ppd2_heat_tik = 0
				if get(rel_ice_pitot_heat2) ~= 6 then
					ppd2_heat_timer = ppd2_heat_timer - 0.001
					if ppd2_heat_timer < 0 then
						ppd2_heat_timer = 0
					end
				else ppd2_heat_timer = 0
				end
			end
			--[[sasl.logInfo("++++++++++++++++++ ppd1_heat_tik : "..ppd1_heat_tik)
			sasl.logInfo("++++++++++++++++++ ppd1_heat_timer : "..ppd1_heat_timer)--]]
	--------------------------------------------------------------------------
		else set(cowling_thermal_anti_ice_per_engine_1, 0)
				set(cowling_thermal_anti_ice_per_engine_2, 0)
				set(ice_surface_hot_bleed_air_on, 0)
				set(ice_detect_on, 0)
				set(ice_pitot_heat_on_pilot, 0)
				set(ice_static_heat_on_pilot, 0)
				set(ice_AOA_heat_on, 0)
				set(ice_pitot_heat_on_copilot, 0)
				set(ice_static_heat_on_copilot, 0)
				set(ppd_AOA_pilot_heat_test_lamp, 0)
				set(ppd_AOA_copilot_heat_test_lamp, 0)
				set(ice_detected_lhtboard, 0)
				set(stab_dice_lhtboard, 0)
				set(outside_air_temp_ndl, -40)
				set(de_ice_L_engn_tmp_ndl, -55)
				set(de_ice_R_engn_tmp_ndl, -55)
  		end
  	--------------------------------------------------------------------------
  		if get(po_4500_main_power) > 110 then
  			if get(pilot_windshld_dice) == -1 or get(pilot_windshld_dice) == 1 then
  				set(ice_window_heat_on, 1)
  			else set(ice_window_heat_on, 0)
  			end
  		else set(ice_window_heat_on, 0)
  		end

  		if get(electro_emergency_network_flag) == 1 then
			if get(all_wings_dice) == 1 then
				set(wings_dice_open_lightboard, 1) 
				set(wings_dice_shut_lightboard, 0)
			else set(wings_dice_open_lightboard, 0)
				set(wings_dice_shut_lightboard, 1) 
			end
		else set(wings_dice_open_lightboard, 0)
			set(wings_dice_shut_lightboard, 0)
		end
	end
end