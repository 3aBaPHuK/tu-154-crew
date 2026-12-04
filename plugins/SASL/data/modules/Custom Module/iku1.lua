--------------- NKP ADF Arrow -------------------
Cdref("nkp_arrow_pil", "cust/t134/instruments/nkp_arrow_pil")
Cdr_i("adf_to_nkp_sw", "cust/t134/instruments/adf_to_nkp_sw") -- 0 - adf1, 1-adf2
-------------------------------------------------
Cdr_i("op_mode1_pilot", "cust/t134/instruments/op_mode1_pilot")
Cdr_i("op_mode2_pilot", "cust/t134/instruments/op_mode2_pilot")

dr_f("adf1_dir_degt", "sim/cockpit2/radios/indicators/adf1_bearing_deg_mag")
dr_f("nav1_dir_degt", "sim/cockpit2/radios/indicators/nav1_bearing_deg_mag")
dr_f("adf2_dir_degt", "sim/cockpit2/radios/indicators/adf2_bearing_deg_mag")
dr_f("nav2_dir_degt", "sim/cockpit2/radios/indicators/nav2_bearing_deg_mag")

Cdref("iku_needle_pil", "cust/t134/instruments/iku_needle_pil")
Cdref("iku_needle2_pil", "cust/t134/instruments/iku_needle2_pil")
--defineProperty("iku_needle_pil", createGlobalPropertyf("cust/t134/instruments/iku_needle_pil", 0.0, false, true))
--Cdref("iku_needle2_pil", "cust/t134/instruments/iku_needle2_pil")
--Cdref("nav1_angle_pil", "cust/t134/instruments/nav1_angle_pil")
--Cdref("nav2_angle_pil", "cust/t134/instruments/nav2_angle_pil")

--dr_i("adf1_power", "sim/cockpit2/radios/actuators/adf1_power") -- in systems.lua
--dr_i("adf2_power", "sim/cockpit2/radios/actuators/adf2_power") -- in systems.lua
--[[dr_i("nav1_power", "sim/cockpit2/radios/actuators/nav1_power")  -- in instruments.lua
dr_i("nav2_power", "sim/cockpit2/radios/actuators/nav2_power")--]]

Cdref("power_nav_stt", "cust/t134/instruments/radio/power_nav_stt")

--dr_i_arr_get("adf1_type", "sim/cockpit/radios/nav_type", 2)
--dr_i_arr_get("adf2_type", "sim/cockpit/radios/nav_type", 3)
defineProperty("adf1_type", globalPropertyiae("sim/cockpit/radios/nav_type", 3))  -- NEW TYPE SINTAX OF ARRAYS!!!!
defineProperty("adf2_type", globalPropertyiae("sim/cockpit/radios/nav_type", 4))

--Cdref("test_var", "cust/t134/instruments/test_var")


--defineProperty("adf1_type", globalPropertyi("sim/cockpit/radios/nav_type[2]"))
--defineProperty("adf2_type", globalPropertyi("sim/cockpit/radios/nav_type[3]"))

--dr_i("adf1_type", "sim/cockpit/radios/nav_type[2]") -- 0 - none, 2 - NDB
--dr_i("adf2_type", "sim/cockpit/radios/nav_type[3]") -- 0 - none, 2 - NDB

	--set(adf1_power,1) ----  TODO
	--set(adf2_power,1) ----  TODO
	--set(nav1_power,1) ---- TODO
	--set(nav2_power,1) ---- TODO
	local angle1 = 0
	local angle2 = 0
	local last_angle1 = 0
	local last_angle2 = 0
	local passed = 0.021
	local delta1 = 0
	local delta2 = 0
	local v1 = 0
	local v2 = 0
	set(iku_needle_pil, 90)
	local v1_1 = 0
	local v2_2 = 0
	local delta1_1 = 0
	local last_angle1_1 = 0
	local angle1_1 = 0
	--set(nav1_angle_pil, 90).
	
createCommand("SCS/t134/commands/iku_needle_2_180", "iku_needle_2_180")
iku_needle_2_180 = findCommand("SCS/t134/commands/iku_needle_2_180")
function com_iku_needle_2_180(phase)
  if 0 == phase then
  end
  
    if 1 == phase then
	if get(adf_1_pwr) > 0 then
	v2 = v2 - 0.1
	end
  end
  
    if v2 > 180 then v2 = v2 - 360
			elseif v2 < -180 then v2 = v2 + 360 end

  if 2 == phase then
  end
end
registerCommandHandler(iku_needle_2_180, 1, com_iku_needle_2_180)

createCommand("SCS/t134/commands/iku_needle_1_180", "iku_needle_1_180")
iku_needle_1_180 = findCommand("SCS/t134/commands/iku_needle_1_180")
function com_iku_needle_1_180(phase)
  if 0 == phase then
  end
  
    if 1 == phase then
		if get(adf_2_pwr) > 0 then
	v1 = v1 + 0.1
		end
  end
  
  if v1 > 180 then v1 = v1 - 360
			elseif v1 < -180 then v1 = v1 + 360 end

  if 2 == phase then
  end
end
registerCommandHandler(iku_needle_1_180, 1, com_iku_needle_1_180)
	
createCommand("SCS/t134/commands/iku_needle_1_plus", "iku_needle_1_plus")
iku_needle_1_plus = findCommand("SCS/t134/commands/iku_needle_1_plus")
function com_iku_needle_1_plus(phase)
  if 0 == phase then
  angle1 = last_angle1
  end
  
    if 1 == phase then
    angle1 = angle1 + 0.212 -- было 0.3
  end

  if 2 == phase then
  end
end
registerCommandHandler(iku_needle_1_plus, 1, com_iku_needle_1_plus)

createCommand("SCS/t134/commands/iku_needle_1_minus", "iku_needle_1_minus")
iku_needle_1_minus = findCommand("SCS/t134/commands/iku_needle_1_minus")
function com_iku_needle_1_minus(phase)
  if 0 == phase then
  angle1 = last_angle1
  end
  
    if 1 == phase then
    angle1 = angle1 - 0.1 -- было 0.3
  end

  if 2 == phase then
  end
end
registerCommandHandler(iku_needle_1_minus, 1, com_iku_needle_1_minus)


createCommand("SCS/t134/commands/iku_needle_2_plus", "iku_needle_2_plus")
iku_needle_2_plus = findCommand("SCS/t134/commands/iku_needle_2_plus")
function com_iku_needle_2_plus(phase)
  if 0 == phase then
  angle2 = last_angle2
  end
  
    if 1 == phase then
    angle2 = angle2 + 0.235 -- было 0.3
  end

  if 2 == phase then
  end
end
registerCommandHandler(iku_needle_2_plus, 1, com_iku_needle_2_plus)

createCommand("SCS/t134/commands/iku_needle_2_minus", "iku_needle_2_minus")
iku_needle_2_minus = findCommand("SCS/t134/commands/iku_needle_2_minus")
function com_iku_needle_2_minus(phase)
  if 0 == phase then
  angle2 = last_angle2
  end
  
    if 1 == phase then
    angle2 = angle2 - 0.1 -- было 0.3
  end

  if 2 == phase then
  end
end
registerCommandHandler(iku_needle_2_minus, 1, com_iku_needle_2_minus)

function update()
	--------------- NKP-4 -----------------------
		if get(electro_emergency_network_flag) == 1 then
			if get(adf_to_nkp_sw) == 0 then
				if get(adf1_type) > 0 and get(adf1_power) > 0 then
					v1_1 = get(adf1_dir_degt)
				else v1_1 = 25
				end
			elseif get(adf_to_nkp_sw) == 1 then
				if get(adf2_type) > 0 and get(adf2_power) > 0 then
					v1_1 = get(adf2_dir_degt)
				else v1_1 = 25
				end
			end
		else v1_1 = 25
		end

		delta1_1 = v1_1 - last_angle1_1
			if delta1_1 > 180 then delta1_1 = delta1_1 - 360
			elseif delta1_1 < -180 then delta1_1 = delta1_1 + 360 end

			angle1_1 = angle1_1 + 3 * delta1_1 * passed   -- 11

			if angle1_1 > 180 then angle1_1 = angle1_1 - 360
			elseif angle1_1 < -180 then angle1_1 = angle1_1 + 360 end
		
			last_angle1_1 = angle1_1

			-- set(nkp_arrow_pil, angle1_1)

		------------- first needle -----------
			if get(adf1_type) > 0 and get(adf1_power) > 0 and get(op_mode1_pilot) == 0 and get(ks8_on) == 1 then 
				v1 = get(adf1_dir_degt)
				commandEnd(iku_needle_1_180)
			elseif get(adf2_type) > 0 and get(adf2_power) > 0 and get(op_mode1_pilot) == 1 and get(ks8_on) == 1 then 
				v1 = get(adf2_dir_degt)
				commandEnd(iku_needle_1_180)
			elseif get(nav2_type) > 0 and get(nav2_power) > 0 and get(op_mode1_pilot) == 2 and get(ks8_on) == 1 then 
				v1 = get(nav2_dir_degt)
				commandEnd(iku_needle_1_180)
			elseif get(nav1_type) > 0 and get(nav1_power) > 0 and get(op_mode1_pilot) == 3 and get(ks8_on) == 1 then 
				v1 = get(nav1_dir_degt)
				commandEnd(iku_needle_1_180)
			-- else v1 = 100 
			else commandBegin(iku_needle_1_180)
			end

			delta1 = v1 - last_angle1
			if delta1 > 180 then delta1 = delta1 - 360
			elseif delta1 < -180 then delta1 = delta1 + 360 end

			angle1 = angle1 + 3 * delta1 * passed   -- 11

			if angle1 > 180 then angle1 = angle1 - 360
			elseif angle1 < -180 then angle1 = angle1 + 360 end
		
			last_angle1 = angle1

			set(iku_needle_pil, angle1)
			
			commandOnce(iku_needle_1_plus)

            if get(jitt_1_status) > math.random(12.5, 25, 50) then
			commandOnce(iku_needle_1_plus)
			set(jitt_1_status, get(jitt_1_status) - math.random(225, 112.5, 56.25))
			commandOnce(iku_needle_1_plus)
			end
			
            if get(jitt_1_status) < math.random(-67.5, -33.75, -16.875) then
			commandOnce(iku_needle_1_minus)
			end

		------- second needle --------------

			if get(adf2_type) > 0 and get(adf2_power) > 0 and  get(op_mode2_pilot) == 0 and get(ks8_on) == 1 then 
				v2 = get(adf2_dir_degt)
				commandEnd(iku_needle_2_180)
			elseif get(adf1_type) > 0 and get(adf1_power) > 0 and get(op_mode2_pilot) == 1 and get(ks8_on) == 1 then 
				v2 = get(adf1_dir_degt)
				commandEnd(iku_needle_2_180)
			elseif get(nav1_type) > 0 and get(nav1_power) > 0 and get(op_mode2_pilot) == 2 and get(ks8_on) == 1 then 
				v2 = get(nav1_dir_degt)
				commandEnd(iku_needle_2_180)
			elseif get(nav2_type) > 0 and get(nav2_power) > 0 and get(op_mode2_pilot) == 3 and get(ks8_on) == 1 then 
				v2 = get(nav2_dir_degt)
				commandEnd(iku_needle_2_180)
			-- else v2 = 115 
			else commandBegin(iku_needle_2_180)
			end
	
			delta2 = v2 - last_angle2                            -- если оставить last_angle1 то получаеся вращение, 
			if delta2 > 180 then delta2 = delta2 - 360
			elseif delta2 < -180 then delta2 = delta2 + 360 end

			angle2 = angle2 + 3 * delta2 * passed   -- 11

			if angle2 > 180 then angle2 = angle2 - 360
			elseif angle2 < -180 then angle2 = angle2 + 360 end

			last_angle2 = angle2

			set(iku_needle2_pil, angle2)
			
			commandOnce(iku_needle_2_plus)
			
			if get(jitt_2_status) > math.random(12.5, 25, 50) then
			commandOnce(iku_needle_2_plus)
			set(jitt_2_status, get(jitt_2_status) - math.random(225, 112.5, 56.25))
			commandOnce(iku_needle_2_plus)
			end
			
            if get(jitt_2_status) < math.random(-67.5, -33.75, -16.875) then
			commandOnce(iku_needle_2_minus)
			end
end

