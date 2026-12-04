size={900,85}

Cdr_i("pasngr_row_1", "cust/t134/misc/pasngr_row_1")
Cdr_i("pasngr_row_2", "cust/t134/misc/pasngr_row_2")
Cdr_i("pasngr_row_3", "cust/t134/misc/pasngr_row_3")
Cdr_i("pasngr_row_4", "cust/t134/misc/pasngr_row_4")
Cdr_i("pasngr_row_5", "cust/t134/misc/pasngr_row_5")
Cdr_i("pasngr_row_6", "cust/t134/misc/pasngr_row_6")
Cdr_i("pasngr_row_7", "cust/t134/misc/pasngr_row_7")
Cdr_i("pasngr_row_8", "cust/t134/misc/pasngr_row_8")
Cdr_i("pasngr_row_9", "cust/t134/misc/pasngr_row_9")
Cdr_i("pasngr_row_10", "cust/t134/misc/pasngr_row_10")
Cdr_i("pasngr_row_11", "cust/t134/misc/pasngr_row_11")
Cdr_i("pasngr_row_12", "cust/t134/misc/pasngr_row_12")
Cdr_i("pasngr_row_13", "cust/t134/misc/pasngr_row_13")
Cdr_i("pasngr_row_14", "cust/t134/misc/pasngr_row_14")
Cdr_i("pasngr_row_15", "cust/t134/misc/pasngr_row_15")
Cdr_i("pasngr_row_16", "cust/t134/misc/pasngr_row_16")
Cdr_i("pasngr_row_17", "cust/t134/misc/pasngr_row_17")
Cdr_i("pasngr_row_18", "cust/t134/misc/pasngr_row_18")
Cdr_i("pasngr_row_19", "cust/t134/misc/pasngr_row_19")
Cdr_i("pasngr_row_20", "cust/t134/misc/pasngr_row_20")
Cdr_i("pasngr_row_21", "cust/t134/misc/pasngr_row_21")

d_h_t = sasl.gl.loadFont ( "fonts/digital_heavy.ttf" )
sasl.gl.setFontGlyphSpacingFactor ( d_h_t, 1)
rus_hm = sasl.gl.loadFont ( "fonts/rus_hm.ttf" )

dr_f("cgz_ref_to_default", "sim/flightmodel/misc/cgz_ref_to_default")
dr_f("CG_indicator", "sim/cockpit2/gauges/indicators/CG_indicator")
--dr_f("acf_tank_rat", "sim/aircraft/overflow/acf_tank_rat")
Cdref("required_cg_pos_cm", "cust/t134/misc/required_cg_pos_cm")
Cdref("required_cg_pos_percent", "cust/t134/misc/required_cg_pos_percent")
Cdr_i("payload_sheet_vis", "cust/t134/misc/payload_sheet_vis")
--Cdr_i("payload_sheet_vis_B", "cust/t134/misc/payload_sheet_vis_B")

--Cdref("required_balance", "cust/t134/misc/required_balance") in main.lua

arft_path = sasl.getAircraftPath() .. "/startup_config.ini"
-- main
dr_f_arr_get("tank_1_mass", "sim/flightmodel/weight/m_fuel", 1) -- left
dr_f_arr_get("tank_2_mass", "sim/flightmodel/weight/m_fuel", 3) --right
-- middle
dr_f_arr_get("tank_3_mass", "sim/flightmodel/weight/m_fuel", 4) -- left
dr_f_arr_get("tank_4_mass", "sim/flightmodel/weight/m_fuel", 5) --right
-- console
dr_f_arr_get("tank_5_mass", "sim/flightmodel/weight/m_fuel", 6) -- left
dr_f_arr_get("tank_6_mass", "sim/flightmodel/weight/m_fuel", 7) --right

dr_f("payload_weight", "sim/flightmodel/weight/m_fixed")
Cdr_i("rear_luggage", "cust/t134/misc/rear_luggage")
Cdr_i("front_luggage", "cust/t134/misc/front_luggage")
Cdr_i("payload_full_weight", "cust/t134/misc/payload_full_weight")

Cdr_i("payload_route_lingth", "cust/t134/misc/payload_route_lingth")
Cdr_i("payload_alternate_lingth", "cust/t134/misc/payload_alternate_lingth")
Cdr_i("full_fuel_weight", "cust/t134/misc/full_fuel_weight")
Cdr_i("fuel_gr_1", "cust/t134/misc/fuel_gr_1")
Cdr_i("fuel_gr_2", "cust/t134/misc/fuel_gr_2")
Cdr_i("fuel_gr_3", "cust/t134/misc/fuel_gr_3")
Cdr_i("fuel_overfuel_flag", "cust/t134/misc/fuel_overfuel_flag")

Cdr_i("full_flight_weight", "cust/t134/misc/full_flight_weight")

Cdref("culc_CAX", "cust/t134/misc/culc_CAX")
Cdref("actual_CAX", "cust/t134/misc/actual_CAX")

Cdr_i("load_complete", "cust/t134/misc/load_complete")

startup_config = {
	balanse = 0,
	main_left_kg= 0,
	main_right_kg= 0,
	middle_left_kg= 0,
	middle_right_kg= 0,
	console_left_kg= 0,
	console_right_kg= 0,
	payload_kg=0,
}

--startup_config = sasl.readConfig(arft_path, "ini") ----------- !!!!!!!!!!!!!!!!!!!!!!!!!!

local blnc_need = 0 -- required balance in % of chord
local flight_time_route = 0
local flight_time_alternate = 0

set(required_cg_pos_percent, blnc_need)
local x_shft = 0 -- empty plane shift in cm 
local shft_0 = 0 -- difference between default and required balance in % of chord
local req_shft = 0 -- shift with required balance in cm, always negative
local shft_to_load = 0 -- required shift to enter in XP menu

local act_balance = 0 -- actual balance in % chord

local pasngr_mass = 0
local pasngr_CAX = 0
local luggage_and_staff_CAX = 0
local fuel_CAX = 0
local fuel_gr_2_CAX = 0

local culc_flag = 0

local full_flt_wght = 0

sasl.createCommand("SCS/t134/commands/shift_cg_calc", "Calculate CG shift and load fuel")
shift_cg_calc = sasl.findCommand("SCS/t134/commands/shift_cg_calc")
function sh_CG_calc(phase)
	if phase == SASL_COMMAND_BEGIN then
		--[[shft_0 = 49 - get(required_cg_pos_percent) -- 43
		x_shft = shft_0 * 3.99 -- 4.32 cm. in 1% balance
		set(required_cg_pos_cm, x_shft * -1)
		set(required_balance, get(culc_CAX))
		--set(required_balance, startup_config.balanse)--]]
		full_flt_wght = get(full_flight_weight)
		culc_flag = 1
	end 
	if phase == SASL_COMMAND_CONTINUE then
		--[[if math.abs(get(required_cg_pos_cm) - get(CG_indicator) * 100) > 0.01 then --math.abs(get(required_cg_pos_cm)) - math.abs(get(CG_indicator) * 100) > 0.01
			if round(get(CG_indicator) * 100, 2) - get(required_cg_pos_cm) > 0.1 then
				set(cgz_ref_to_default, get(cgz_ref_to_default) - 0.01)
			end
			if round(get(CG_indicator) * 100, 2) - get(required_cg_pos_cm) < -0.1 then           
				set(cgz_ref_to_default, get(cgz_ref_to_default) + 0.01)
			end
		end
		set(tank_1_mass, get(fuel_gr_2)) --4930 get(fuel_gr_2)
		set(tank_2_mass, get(fuel_gr_2)) --4930 get(fuel_gr_2)
		set(tank_3_mass, get(fuel_gr_3)) --1750 get(fuel_gr_3)
		set(tank_4_mass, get(fuel_gr_3)) --1750 get(fuel_gr_3)
		set(tank_5_mass, get(fuel_gr_1)) --920 get(fuel_gr_1)
		set(tank_6_mass, get(fuel_gr_1)) --920 get(fuel_gr_1)
		set(payload_weight, get(payload_full_weight))--]]

		--[[set(tank_1_mass, startup_config.main_left_kg) --4930 get(fuel_gr_2)
		set(tank_2_mass, startup_config.main_right_kg) --4930 get(fuel_gr_2)
		set(tank_3_mass, startup_config.middle_left_kg) --1750 get(fuel_gr_3)
		set(tank_4_mass, startup_config.middle_right_kg) --1750 get(fuel_gr_3)
		set(tank_5_mass, startup_config.console_left_kg) --920 get(fuel_gr_1)
		set(tank_6_mass, startup_config.console_right_kg) --920 get(fuel_gr_1)
		set(payload_weight, startup_config.payload_kg)--]]
	end 
	if phase == SASL_COMMAND_END then
		full_flt_wght = get(full_flight_weight)
	end
	return 1 
end
sasl.registerCommandHandler(shift_cg_calc, 1, sh_CG_calc)

sasl.createCommand("SCS/t134/commands/datasheet_on_off", "Show hide payload sheet")
datasheet_on_off = sasl.findCommand("SCS/t134/commands/datasheet_on_off")
function datash_on_off(phase)
	if phase == SASL_COMMAND_BEGIN then
		
	end 
	if phase == SASL_COMMAND_CONTINUE then
		if get(payload_sheet_vis) == 0 then
			set(payload_sheet_vis, 1)
		end
	end 

	if phase == SASL_COMMAND_END then
		
	end
	return 1 
end
sasl.registerCommandHandler(datasheet_on_off, 1, datash_on_off)

--startup_config = sasl.readConfig(arft_path, "ini")  -- !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!

--[[blnc_need = get(required_balance) - сумма всех параметров центровки: пассажиры, багажники и топливо - столбец F.
     --]]

function update()
     pasngr_mass = (get(pasngr_row_1) + get(pasngr_row_2) + get(pasngr_row_3) + get(pasngr_row_4) + get(pasngr_row_5) +
     get(pasngr_row_6) + get(pasngr_row_7) + get(pasngr_row_8) + get(pasngr_row_9) + get(pasngr_row_10) + get(pasngr_row_11) +
     get(pasngr_row_12) + get(pasngr_row_13) + get(pasngr_row_14) + get(pasngr_row_15) + get(pasngr_row_16) + get(pasngr_row_17) +
     get(pasngr_row_18) + get(pasngr_row_19) + get(pasngr_row_20) + get(pasngr_row_21)) * 75
     set(payload_full_weight, get(front_luggage) + get(rear_luggage) + pasngr_mass)	

	flight_time_route = get(payload_route_lingth)  / 800
	flight_time_alternate = get(payload_alternate_lingth) / 800

	set(full_fuel_weight, (3600 * flight_time_route) + (3200 * flight_time_alternate))
	if get(full_fuel_weight) / 2 <= 2000 then
		set(fuel_gr_2, get(full_fuel_weight) / 2)
		set(fuel_gr_3, 0)
		fuel_gr_2_CAX = get(fuel_gr_2) * -0.000725 
	elseif get(full_fuel_weight) / 2 > 2000 and get(full_fuel_weight) / 2 <= 3750 then
		set(fuel_gr_3, (get(full_fuel_weight) / 2) - 2000) -- 2000
		set(fuel_gr_2, 2000)
	elseif get(full_fuel_weight) / 2 > 3750 and get(full_fuel_weight) / 2 <= 5680 then
		set(fuel_gr_2, (get(full_fuel_weight) / 2) - 1750) --1750
		set(fuel_gr_1, 0)     
		fuel_gr_2_CAX = get(fuel_gr_2) * -0.000925                                                         ---------!!!!!!!!!!
	elseif get(full_fuel_weight) / 2 > 5680 and get(full_fuel_weight) / 2 <= 6600 then
		set(fuel_gr_1, (get(full_fuel_weight) / 2) - 5680) -- 5680
	elseif get(full_fuel_weight) / 2 > 6600 then
		set(fuel_overfuel_flag, 1)
	end
	if get(full_fuel_weight) / 2 <= 6600 then
		set(fuel_overfuel_flag, 0)
	end
	if get(full_fuel_weight) > 13200 then
		set(full_fuel_weight, 13200)
	end

	set(full_flight_weight, get(full_fuel_weight) + get(payload_full_weight) + 29000)
	-- get(pasngr_row_14) / get(pasngr_row_17) == 0
	pasngr_CAX = (get(pasngr_row_1) * -0.5) + (get(pasngr_row_2) * -0.35) + (get(pasngr_row_3) * -0.35) + (get(pasngr_row_4) * -0.3) + (get(pasngr_row_5) * -0.3) +
     (get(pasngr_row_6) * -0.3) + (get(pasngr_row_7) * -0.25) + (get(pasngr_row_8) * -0.25) + (get(pasngr_row_9) * -0.25) + (get(pasngr_row_10) * -0.225) + (get(pasngr_row_11) * -0.2) +
     (get(pasngr_row_12)* -0.15) + (get(pasngr_row_13) * -0.1) + (get(pasngr_row_18) * 0.1) + (get(pasngr_row_19) * 0.125) + 
     (get(pasngr_row_20) * 0.135) + (get(pasngr_row_21) * 0.15) + (-3) + (-0.8)

     luggage_and_staff_CAX = -1.155 + (get(front_luggage) * -0.007) + (get(rear_luggage) * 0.006)

     fuel_CAX = (get(fuel_gr_1) * 0.001829) + fuel_gr_2_CAX + (get(fuel_gr_3) * 0.000657)

     set(culc_CAX, pasngr_CAX + luggage_and_staff_CAX + 39) -- + fuel_CAX

	blnc_need = get(required_balance)
	local cg_indicator_cm = round(get(CG_indicator) * 100, 2)

	set(required_cg_pos_percent, blnc_need)

	shft_0 = 49 - blnc_need  --43%
	x_shft = shft_0 * 3.99 -- 4.32
	req_shft = x_shft * -1

	--act_balance = 49 - (math.abs(cg_indicator_cm) / 3.99) -- 43%   4.32 cm
	act_balance = 49 - (cg_indicator_cm * -1 / 3.99)

	if get(payload_sheet_vis) == 1 then
		if full_flt_wght == get(full_flight_weight) then
			if math.abs(blnc_need) - math.abs(act_balance) < 0.4 and
				math.abs(blnc_need) - math.abs(act_balance) > -0.4 then
				set(load_complete, 1)
				culc_flag = 0
			else
				set(load_complete, 0)
			end
		else
			set(load_complete, 0)
		end
	else
		set(load_complete, 0)
	end

--sasl.logInfo("Actual_balance : ".. act_balance)
	shft_0 = 49 - get(required_cg_pos_percent) -- 43
	x_shft = shft_0 * 3.99 -- 4.32 cm. in 1% balance
	set(required_cg_pos_cm, x_shft * -1)
	set(required_balance, get(culc_CAX))
	--set(required_balance, startup_config.balanse)

	if culc_flag == 1 then
		if math.abs(get(required_cg_pos_cm) - get(CG_indicator) * 100) > 0.01 then --math.abs(get(required_cg_pos_cm)) - math.abs(get(CG_indicator) * 100) > 0.01
			if round(get(CG_indicator) * 100, 2) - get(required_cg_pos_cm) > 0.1 then
				set(cgz_ref_to_default, get(cgz_ref_to_default) - 0.01)
			end
			if round(get(CG_indicator) * 100, 2) - get(required_cg_pos_cm) < -0.1 then           
				set(cgz_ref_to_default, get(cgz_ref_to_default) + 0.01)
			end
		end
		set(tank_1_mass, get(fuel_gr_2)) --4930 get(fuel_gr_2)
		set(tank_2_mass, get(fuel_gr_2)) --4930 get(fuel_gr_2)
		set(tank_3_mass, get(fuel_gr_3)) --1750 get(fuel_gr_3)
		set(tank_4_mass, get(fuel_gr_3)) --1750 get(fuel_gr_3)
		set(tank_5_mass, get(fuel_gr_1)) --920 get(fuel_gr_1)
		set(tank_6_mass, get(fuel_gr_1)) --920 get(fuel_gr_1)
		set(payload_weight, get(payload_full_weight))
	end

	set(actual_CAX, act_balance)  --- Del
end

function onAirportLoaded()
	set(pasngr_row_10, 4)
	set(pasngr_row_11, 4)
	set(pasngr_row_12, 4)
	set(pasngr_row_13, 4)
	set(pasngr_row_14, 4)
	set(pasngr_row_15, 4)
	set(pasngr_row_16, 4)
	set(pasngr_row_17, 4)
	--startup_config = sasl.readConfig(arft_path, "ini") ---------------------- !!!!!!!!!!!!!!!!!
end 

 --[[function draw()
	drawAll(components)               --105  -206
			sasl.gl.drawText(rus_hm, 105, 206, round(blnc_need, 1), 14, true, false, TEXT_ALIGN_LEFT, 0.3, 0.6, 1, 1 )  -- 0.13, 0.32, 0.96, 1
			sasl.gl.drawText(rus_hm, 89, 182, round(startup_config.payload_kg, 1), 14, true, false, TEXT_ALIGN_LEFT, 0.3, 0.6, 1, 1 )
			sasl.gl.drawText(rus_hm, 104, 163, round(act_balance, 1), 14, true, false, TEXT_ALIGN_LEFT, 0.3, 0.6, 1, 1 )  --0.46, 0.46, 0.98, 1
			sasl.gl.drawText(rus_hm, 91, 149, round(startup_config.console_left_kg, 1), 14, true, false, TEXT_ALIGN_LEFT, 0.3, 0.6, 1, 1)
			sasl.gl.drawText(rus_hm, 91, 115, round(startup_config.console_right_kg, 1), 14, true, false, TEXT_ALIGN_LEFT, 0.3, 0.6, 1, 1 )
			sasl.gl.drawText(rus_hm, 91, 90, round(startup_config.middle_left_kg, 1), 14, true, false, TEXT_ALIGN_LEFT, 0.3, 0.6, 1, 1 )
			sasl.gl.drawText(rus_hm, 91, 65, round(startup_config.middle_right_kg, 1), 14, true, false, TEXT_ALIGN_LEFT, 0.3, 0.6, 1, 1 )
			sasl.gl.drawText(rus_hm, 91, 41, round(startup_config.main_left_kg, 1), 14, true, false, TEXT_ALIGN_LEFT, 0.3, 0.6, 1, 1 )
			sasl.gl.drawText(rus_hm, 91, 17, round(startup_config.main_right_kg, 1), 14, true, false, TEXT_ALIGN_LEFT, 0.3, 0.6, 1, 1)
			if math.abs(blnc_need) - math.abs(act_balance) < 0.4 or --and 
				math.abs(blnc_need) - math.abs(act_balance) > -0.4 then
				sasl.gl.drawText(rus_hm, 126, -30, "V", 15, true, false, TEXT_ALIGN_CENTER, 0.3, 0.6, 1, 1) --114
			end 
end--]]