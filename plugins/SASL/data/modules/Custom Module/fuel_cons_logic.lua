--dr_i("override_fuel_system", "sim/operation/override/override_fuel_system")
dr_f_arr_get("sim_fuel_pump_on_left_engn", "sim/cockpit2/engine/actuators/fuel_pump_on", 1)
dr_f_arr_get("sim_fuel_pump_on_right_engn", "sim/cockpit2/engine/actuators/fuel_pump_on", 2)
dr_i("fuel_tank_selector_left", "sim/cockpit2/fuel/fuel_tank_selector_left")
dr_i("fuel_tank_selector_right", "sim/cockpit2/fuel/fuel_tank_selector_right")
dr_f_arr_get("fuel_tank_1_kg", "sim/cockpit2/fuel/fuel_quantity", 1)
--dr_f_arr_get("fuel_tank_2_kg", "sim/cockpit2/fuel/fuel_quantity", 2)
dr_f_arr_get("fuel_tank_3_kg", "sim/cockpit2/fuel/fuel_quantity", 3)
dr_f_arr_get("fuel_tank_4_kg", "sim/cockpit2/fuel/fuel_quantity", 4)
dr_f_arr_get("fuel_tank_5_kg", "sim/cockpit2/fuel/fuel_quantity", 5)
dr_f_arr_get("fuel_tank_6_kg", "sim/cockpit2/fuel/fuel_quantity", 6)
dr_f_arr_get("fuel_tank_7_kg", "sim/cockpit2/fuel/fuel_quantity", 7)

--[[dr_f_arr_get("1_tank_pump_pres", "sim/cockpit2/fuel/tank_pump_pressure_psi", 1)
dr_f_arr_get("3_tank_pump_pres", "sim/cockpit2/fuel/tank_pump_pressure_psi", 3)
dr_f_arr_get("4_tank_pump_pres", "sim/cockpit2/fuel/tank_pump_pressure_psi", 4)
dr_f_arr_get("5_tank_pump_pres", "sim/cockpit2/fuel/tank_pump_pressure_psi", 5)
dr_f_arr_get("6_tank_pump_pres", "sim/cockpit2/fuel/tank_pump_pressure_psi", 6)
dr_f_arr_get("7_tank_pump_pres", "sim/cockpit2/fuel/tank_pump_pressure_psi", 7)--]]

--[[dr_i("firewall_closed_left", "sim/cockpit2/fuel/firewall_closed_left")
dr_i("firewall_closed_right", "sim/cockpit2/fuel/firewall_closed_right")--]]
--[[dr_i("rel_fuepmp0", "sim/operation/failures/rel_fuepmp0") -- 1 engine
dr_i("rel_fuepmp1", "sim/operation/failures/rel_fuepmp1") -- 2 engine
dr_i("rel_eng_lo0", "sim/operation/failures/rel_eng_lo0") -- pump low pressure engine 1
dr_i("rel_eng_lo1", "sim/operation/failures/rel_eng_lo1") -- pump low pressure engine 2--]]

Cdr_i("engn_fuel_pump_1_5_LH", "cust/t134/fuel_system/engn_fuel_pump_1_5_LH")
--Cdr_i("engn_fuel_pump_2_6_LH", "cust/t134/fuel_system/engn_fuel_pump_2_6_LH") -- in electro_syst.lua
Cdr_i("engn_fuel_pump_1_5_RH", "cust/t134/fuel_system/engn_fuel_pump_1_5_RH")
Cdr_i("engn_fuel_pump_2_6_RH", "cust/t134/fuel_system/engn_fuel_pump_2_6_RH")
Cdr_i("fuel_consn_auto_LH", "cust/t134/fuel_system/fuel_consn_auto_LH")
Cdr_i("fuel_consn_auto_RH", "cust/t134/fuel_system/fuel_consn_auto_RH")
--[[Cdr_i("fuel_consn_order_manl_I", "cust/t134/fuel_system/fuel_consn_order_manl_I")
Cdr_i("fuel_consn_order_manl_III", "cust/t134/fuel_system/fuel_consn_order_manl_III")--]]
Cdr_i("fuel_transf_auto_manl", "cust/t134/fuel_system/fuel_transf_auto_manl")
Cdr_i("fuel_transf_manl_turn_I", "cust/t134/fuel_system/fuel_transf_manl_turn_I")
Cdr_i("fuel_transf_manl_turn_III", "cust/t134/fuel_system/fuel_transf_manl_turn_III")
Cdr_i("lh_1_5_pump_lamp", "cust/t134/fuel_system/1_5_pump_lamp_LH")
Cdr_i("lh_2_6_pump_lamp", "cust/t134/fuel_system/2_6_pump_lamp_LH")
Cdr_i("lh_3_4_pump_lamp", "cust/t134/fuel_system/3_4_pump_lamp_LH")
Cdr_i("lh_7_8_pump_lamp", "cust/t134/fuel_system/7_8_pump_lamp_LH")
Cdr_i("rh_1_5_pump_lamp", "cust/t134/fuel_system/1_5_pump_lamp_RH")
Cdr_i("rh_2_6_pump_lamp", "cust/t134/fuel_system/2_6_pump_lamp_RH")
Cdr_i("rh_3_4_pump_lamp", "cust/t134/fuel_system/3_4_pump_lamp_RH")
Cdr_i("rh_7_8_pump_lamp", "cust/t134/fuel_system/7_8_pump_lamp_RH")
Cdr_i("lamp_I_turn", "cust/t134/fuel_system/lamp_I_turn")
Cdr_i("lamp_IIa_turn", "cust/t134/fuel_system/lamp_IIa_turn")
Cdr_i("lamp_IIb_trn", "cust/t134/fuel_system/lamp_IIb_trn")
Cdr_i("lamp_III_tn", "cust/t134/fuel_system/lamp_III_tn")
Cdr_i("fuel_indkr_sw", "cust/t134/fuel_system/fuel_indkr_sw")

Cdr_i("fuel_ind_ndl_1", "cust/t134/fuel_system/fuel_ind_ndl_1")
Cdr_i("fuel_ind_ndl_2", "cust/t134/fuel_system/fuel_ind_ndl_2")
Cdr_i("fuel_ind_ndl_1_sum", "cust/t134/fuel_system/fuel_ind_ndl_1_sum")
Cdr_i("fuel_ind_ndl_2_sum", "cust/t134/fuel_system/fuel_ind_ndl_2_sum")

Cdr_i("trn_1_flag", "cust/t134/fuel_system/trn_1_flag")
Cdr_i("trn_2_flag", "cust/t134/fuel_system/trn_2_flag")
Cdr_i("trn_3_flag", "cust/t134/fuel_system/trn_3_flag")
Cdr_i("trn_4_flag", "cust/t134/fuel_system/trn_4_flag")


local auto_mod = 0
local group_2_flag = 0
--local trn_2_flag = 0
--local trn_3_flag = 0
--local trn_4_flag = 0
local fuel_sum_left = 0
local fuel_sum_right = 0


set(engn_fuel_pump_1_5_LH, 1) set(engn_fuel_pump_2_6_LH, 1)
set(engn_fuel_pump_1_5_RH, 1) set(engn_fuel_pump_2_6_RH, 1)



function update()

--[[	round(get(fuel_tank_1_kg), 0)
	round(get(fuel_tank_3_kg), 0)
	round(get(fuel_tank_4_kg), 0)
	round(get(fuel_tank_5_kg), 0)
	round(get(fuel_tank_6_kg), 0)
	round(get(fuel_tank_7_kg), 0)--]]

	set(fuel_tank_selector_right, 3)
	set(fuel_tank_selector_left, 1)

	tank_pump_pres = globalPropertyfa("sim/cockpit2/fuel/tank_pump_pressure_psi")
	local tank_pump_pres_1 = get(tank_pump_pres, 1)
	local tank_pump_pres_3 = get(tank_pump_pres, 3)
	local tank_pump_pres_4 = get(tank_pump_pres, 4)
	local tank_pump_pres_5 = get(tank_pump_pres, 5)
	local tank_pump_pres_6 = get(tank_pump_pres, 6)
	local tank_pump_pres_7 = get(tank_pump_pres, 7)

	
		if get(electro_onboard_flag) == 1 then
			if get(engn_fuel_pump_1_5_LH) == 1 or get(engn_fuel_pump_2_6_LH) == 1 then
				set(fuel_tank_selector_left, 1) set(sim_fuel_pump_on_left_engn, 1)
			else set(fuel_tank_selector_left, 0) set(sim_fuel_pump_on_left_engn, 0)	
			end

			if get(engn_fuel_pump_1_5_RH) == 1 or get(engn_fuel_pump_2_6_RH) == 1 then
				set(fuel_tank_selector_right, 3) set(sim_fuel_pump_on_right_engn, 1)
			else set(fuel_tank_selector_right, 0) set(sim_fuel_pump_on_right_engn, 0)
			end

	 		auto_mod = get(fuel_consn_auto_LH, 1) + get(fuel_consn_auto_RH, 1)

	 		if auto_mod > 0 and get(fuel_transf_auto_manl) == 0 then
	 			--if (get(fuel_tank_6_kg) + get(fuel_tank_7_kg)) > 320 and (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) >= 3840 then
	 			if (get(fuel_tank_6_kg) + get(fuel_tank_7_kg)) > 320 and (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) >= 7680 then
	 				set(tank_pump_pres, {1, 0, 1, 0, 0, 15, 15, 0, 0})                                         -- I turn
	 			end
	 			if (get(fuel_tank_6_kg) + get(fuel_tank_7_kg)) <= 320 and (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) < 7680 then -- IIA turn -- 3840
	 				set(tank_pump_pres, {15, 0, 15, 0, 0, 0, 0, 0, 0})
	 			end 
	 			if (get(fuel_tank_6_kg) + get(fuel_tank_7_kg)) <= 320 and (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) >= 7680 then -- IIA turn -- 3840
	 	 			set(tank_pump_pres, {15, 0, 15, 0, 0, 1, 1, 0, 0})                                           
	 			end
	 			if (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) <= 4000 and (get(fuel_tank_4_kg) + get(fuel_tank_5_kg)) > 200 then
	 				set(tank_pump_pres, {1, 0, 1, 15, 15, 0, 0, 0, 0}) group_2_flag = 0                           -- III turn
	 			end                                         
	 	
	 			if (get(fuel_tank_4_kg) + get(fuel_tank_5_kg)) <= 200 and group_2_flag == 0 then                                    
	 				set(tank_pump_pres, {15, 0, 15, 1, 1, 0, 0, 0, 0})                                            -- IIB turn
	 			end                                            
	 			if (get(fuel_tank_1_kg) + get(fuel_tank_3_kg) + get(fuel_tank_4_kg) + get(fuel_tank_5_kg) + get(fuel_tank_6_kg) + get(fuel_tank_7_kg)) <= 2400 then
	 				set(tank_pump_pres, {15, 0, 15, 0, 0, 0, 0, 0, 0})
	 				group_2_flag = 1
	 			end
	 		elseif auto_mod == 0 and get(fuel_transf_auto_manl) == 0 then
	 				set(tank_pump_pres, {15, 0, 15, 0, 0, 0, 0, 0, 0})
	 		end
------------ manual transfer ---------
			if get(fuel_transf_auto_manl) == 1 then
				if get(fuel_transf_manl_turn_I) == 0 and get(fuel_transf_manl_turn_III) == 0 then
				set(tank_pump_pres, {15, 0, 15, 0, 0, 0, 0, 0, 0})
				end 
				if get(fuel_transf_manl_turn_I) == 1 then
				set(tank_pump_pres, {0, 0, 0, 0, 0, 15, 15, 0, 0})
				end
				if get(fuel_transf_manl_turn_III) == 1 then
				set(tank_pump_pres, {0, 0, 0, 15, 15, 0, 0, 0, 0})
				end
				if get(fuel_transf_manl_turn_I) == 1 and get(fuel_transf_manl_turn_III) == 1 then
					set(tank_pump_pres, {15, 0, 15, 0, 0, 0, 0, 0, 0})
				end
			end
		end
---------------- lamps -------------------
			
				if get(engn_fuel_pump_1_5_LH) == 1 and get(electro_emergency_network_flag) == 1 then
					set(lh_1_5_pump_lamp, 1)
				else set(lh_1_5_pump_lamp, 0)
				end
				if get(engn_fuel_pump_2_6_LH) == 1 and get(electro_emergency_network_flag) == 1 then
					set(lh_2_6_pump_lamp, 1)
				else set(lh_2_6_pump_lamp, 0)
				end
				if get(engn_fuel_pump_1_5_RH) == 1 and get(electro_emergency_network_flag) == 1 then
					set(rh_1_5_pump_lamp, 1)
				else set(rh_1_5_pump_lamp, 0)
				end
				if get(engn_fuel_pump_2_6_RH) == 1 and get(electro_emergency_network_flag) == 1 then
					set(rh_2_6_pump_lamp, 1)
				else set(rh_2_6_pump_lamp, 0)
				end
	
	
				if tank_pump_pres_6 > 0 and get(electro_emergency_network_flag) == 1 then
					set(lh_3_4_pump_lamp, 1)
				else set(lh_3_4_pump_lamp, 0)
				end
				if tank_pump_pres_7 > 0 and get(electro_emergency_network_flag) == 1 then
					set(rh_3_4_pump_lamp, 1)
				else set(rh_3_4_pump_lamp, 0)
				end
	
				if tank_pump_pres_4 > 0 and get(electro_emergency_network_flag) == 1 then
					set(lh_7_8_pump_lamp, 1)
				else set(lh_7_8_pump_lamp, 0)
				end
				if tank_pump_pres_5 > 0 and get(electro_emergency_network_flag) == 1 then
					set(rh_7_8_pump_lamp, 1)
				else set(rh_7_8_pump_lamp, 0)
				end
				
			--[[if get(electro_emergency_network_flag) == 1 then
				if (get(fuel_tank_6_kg) + get(fuel_tank_7_kg)) > 320 and (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) >= 3840 then
					set(lamp_I_turn, 1)
				else set(lamp_I_turn, 0)
				end 
				if ((get(fuel_tank_6_kg) + get(fuel_tank_7_kg)) < 320 and 
				(get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) > 2240) then
					set(lamp_IIa_turn, 1)
				else set(lamp_IIa_turn, 0)
				end
				if (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) <= 2240 and (get(fuel_tank_4_kg) + get(fuel_tank_5_kg)) > 200 then
					set(lamp_III_tn, 1)
				else set(lamp_III_tn, 0)
				end
				if (get(fuel_tank_4_kg) + get(fuel_tank_5_kg)) <= 200 and (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) <= 2240  then 
					set(lamp_IIb_trn, 1)
				else set(lamp_IIb_trn, 0)
				end
			else set(lamp_I_turn, 0) set(lamp_IIa_turn, 0) set(lamp_III_tn, 0) set(lamp_IIb_trn, 0)
			end--]]
			if get(electro_emergency_network_flag) == 1 then
				if (get(fuel_tank_6_kg) + get(fuel_tank_7_kg)) > 320 and (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) >= 7680 then
					set(lamp_I_turn, 1)
				else set(lamp_I_turn, 0)
				end 
				if ((get(fuel_tank_6_kg) + get(fuel_tank_7_kg)) < 320 and 
				(get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) > 4000) then
					set(lamp_IIa_turn, 1)
				else set(lamp_IIa_turn, 0)
				end
				if (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) <= 4000 and (get(fuel_tank_4_kg) + get(fuel_tank_5_kg)) > 200 then
					set(lamp_III_tn, 1)
				else set(lamp_III_tn, 0)
				end
				if (get(fuel_tank_4_kg) + get(fuel_tank_5_kg)) <= 200 and (get(fuel_tank_1_kg) + get(fuel_tank_3_kg)) <= 4000  then 
					set(lamp_IIb_trn, 1)
				else set(lamp_IIb_trn, 0)
				end
			else set(lamp_I_turn, 0) set(lamp_IIa_turn, 0) set(lamp_III_tn, 0) set(lamp_IIb_trn, 0)
			end

		------------------- fuel indicator -------------------
			fuel_sum_left = get(fuel_tank_3_kg) + get(fuel_tank_5_kg) + get(fuel_tank_7_kg)
			fuel_sum_right = get(fuel_tank_1_kg) + get(fuel_tank_4_kg) + get(fuel_tank_6_kg)

			if get(electro_emergency_network_flag) == 1 then
				if get(fuel_indkr_sw) == 0 then
					set(trn_1_flag, 1)
					set(trn_3_flag, 0)
					if fuel_sum_left - get(fuel_ind_ndl_1_sum) > 5 then
						set(fuel_ind_ndl_1_sum, get(fuel_ind_ndl_1_sum) + 100)
					else set(fuel_ind_ndl_1_sum, fuel_sum_left)
					end
					if fuel_sum_right - get(fuel_ind_ndl_2_sum) > 5 then
						set(fuel_ind_ndl_2_sum, get(fuel_ind_ndl_2_sum) + 100)
					else set(fuel_ind_ndl_2_sum, fuel_sum_right)
					end
				end

				if get(fuel_indkr_sw) == 1 then
					set(trn_2_flag, 1)
					set(trn_4_flag, 0)
					if get(trn_1_flag) > get(trn_3_flag) then
						if get(fuel_ind_ndl_2_sum) - get(fuel_tank_6_kg) > 5 then
							set(fuel_ind_ndl_2_sum, get(fuel_ind_ndl_2_sum) - 100)
							set(fuel_ind_ndl_2, get(fuel_ind_ndl_2_sum) / 2) 
						else set(fuel_ind_ndl_2, get(fuel_tank_6_kg))
						end
						if get(fuel_ind_ndl_1_sum) - get(fuel_tank_7_kg) > 5 then
							set(fuel_ind_ndl_1_sum, get(fuel_ind_ndl_1_sum) - 100)
							set(fuel_ind_ndl_1, get(fuel_ind_ndl_1_sum) / 2)
						else set(fuel_ind_ndl_1, get(fuel_tank_7_kg))
						end
					end
	
					if get(trn_1_flag) < get(trn_3_flag) then
						if get(fuel_ind_ndl_2) - get(fuel_tank_6_kg) > 50 then
							set(fuel_ind_ndl_2, get(fuel_ind_ndl_2) - 100)
						elseif get(fuel_tank_6_kg) - get(fuel_ind_ndl_2)  > 5 then
							set(fuel_ind_ndl_2, get(fuel_ind_ndl_2) + 100)
						else set(fuel_ind_ndl_2, get(fuel_tank_6_kg))
						end 
						if get(fuel_ind_ndl_1) - get(fuel_tank_7_kg) > 50 then
							set(fuel_ind_ndl_1, get(fuel_ind_ndl_1) - 100)
						elseif get(fuel_tank_7_kg) - get(fuel_ind_ndl_1)  > 50 then
							set(fuel_ind_ndl_1, get(fuel_ind_ndl_1) + 100)
						else set(fuel_ind_ndl_1, get(fuel_tank_7_kg))
						end
					end
				end
				if get(fuel_indkr_sw) == 2 then
					set(trn_3_flag, 1)
					set(trn_1_flag, 0)
					if get(trn_2_flag) > get(trn_4_flag) then
						if get(fuel_tank_1_kg) - get(fuel_ind_ndl_2) > 50 then
							set(fuel_ind_ndl_2, get(fuel_ind_ndl_2) + 100)
						elseif  get(fuel_ind_ndl_2) - get(fuel_tank_1_kg) > 50 then
							set(fuel_ind_ndl_2, get(fuel_ind_ndl_2) - 100)
						else set(fuel_ind_ndl_2, get(fuel_tank_1_kg))
						end 
						if get(fuel_tank_3_kg) - get(fuel_ind_ndl_1) > 50 then
						set(fuel_ind_ndl_1, get(fuel_ind_ndl_1) + 100)
						elseif get(fuel_ind_ndl_1) - get(fuel_tank_3_kg)  > 50 then
						set(fuel_ind_ndl_1, get(fuel_ind_ndl_1) - 100)
						else set(fuel_ind_ndl_1, get(fuel_tank_3_kg))
						end		
					end
	
					if get(trn_2_flag) < get(trn_4_flag) then
						if get(fuel_tank_1_kg) - get(fuel_ind_ndl_2) > 50 then
							set(fuel_ind_ndl_2, get(fuel_ind_ndl_2) + 100)
						elseif  get(fuel_ind_ndl_2) - get(fuel_tank_1_kg) > 50 then
							set(fuel_ind_ndl_2, get(fuel_ind_ndl_2) - 100)
						else set(fuel_ind_ndl_2, get(fuel_tank_1_kg))
						end 
						if get(fuel_tank_3_kg) - get(fuel_ind_ndl_1) > 50 then
							set(fuel_ind_ndl_1, get(fuel_ind_ndl_1) + 100)
						elseif get(fuel_ind_ndl_1) - get(fuel_tank_3_kg)  > 50 then
							set(fuel_ind_ndl_1, get(fuel_ind_ndl_1) - 100)
						else set(fuel_ind_ndl_1, get(fuel_tank_3_kg))
						end		
					end
				end
				if get(fuel_indkr_sw) == 3 then
					set(trn_4_flag, 1)
					set(trn_2_flag, 0)
	
					if get(fuel_tank_4_kg) - get(fuel_ind_ndl_2) > 50 then
							set(fuel_ind_ndl_2, get(fuel_ind_ndl_2) + 100)
					elseif  get(fuel_ind_ndl_2) - get(fuel_tank_4_kg) > 50 then
							set(fuel_ind_ndl_2, get(fuel_ind_ndl_2) - 100)
					else set(fuel_ind_ndl_2, get(fuel_tank_4_kg))                    
					end 
					if get(fuel_tank_5_kg) - get(fuel_ind_ndl_1) > 50 then
							set(fuel_ind_ndl_1, get(fuel_ind_ndl_1) + 100)
					elseif get(fuel_ind_ndl_1) - get(fuel_tank_5_kg)  > 50 then
							set(fuel_ind_ndl_1, get(fuel_ind_ndl_1) - 100)
					else set(fuel_ind_ndl_1, get(fuel_tank_5_kg))
					end	
				end
			end

			if get(electro_emergency_network_flag) == 0 then
				if get(fuel_ind_ndl_1_sum) > 0 then
					set(fuel_ind_ndl_1_sum, get(fuel_ind_ndl_1_sum) - 100)
				else set(fuel_ind_ndl_1_sum, 0)
				end
				if get(fuel_ind_ndl_2_sum) > 0 then
					set(fuel_ind_ndl_2_sum, get(fuel_ind_ndl_2_sum) - 100)
				else set(fuel_ind_ndl_2_sum, 0)
				end
				if get(fuel_ind_ndl_1) > 0 then
					set(fuel_ind_ndl_1, get(fuel_ind_ndl_1) - 100)
				else set(fuel_ind_ndl_1, 0)
				end
				if get(fuel_ind_ndl_2) > 0 then
					set(fuel_ind_ndl_2, get(fuel_ind_ndl_2) - 100)
				else set(fuel_ind_ndl_2, 0)
				end
			end
		

	 		--get(tank_pump_pres, 1, 7)
			--sasl.logInfo("----------- " .. get(trn_1_flag) .. "----" .. get(trn_3_flag))
			--sasl.logInfo("----------- " .. trn_1_flag .. "--------" .. trn_3_flag .. " -----------")

end

function onAirportLoaded()

	if get(startup_running) == 1 then
		set(engn_fuel_pump_1_5_LH, 1) set(engn_fuel_pump_1_5_RH, 1) set(engn_fuel_pump_2_6_RH, 1)
		set(fuel_consn_auto_LH, 1) set(fuel_consn_auto_RH, 1)

	else set(engn_fuel_pump_1_5_LH, 0) set(engn_fuel_pump_1_5_RH, 0) set(engn_fuel_pump_2_6_RH, 0)
		set(fuel_consn_auto_LH, 0) set(fuel_consn_auto_RH, 0)
	end
end