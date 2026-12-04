size={800,100} 
--------------- Misc -----------------
Cdr_i("uvid_feet_cup_sw", "cust/t134/instruments/uvid_feet_cup_sw")
Cdr_i("uvid_feet_sw", "cust/t134/instruments/uvid_feet_sw")
Cdr_i("uvid_feet_sw_nav", "cust/t134/instruments/uvid_feet_sw_nav")
Cdr_i("uvid_left_cup_sw", "cust/t134/instruments/uvid_left_cup_sw")
Cdr_i("uvid_left_sw", "cust/t134/instruments/uvid_left_sw")
Cdr_i("uvid_right_cup_sw", "cust/t134/instruments/uvid_right_cup_sw")
Cdr_i("uvid_right_sw", "cust/t134/instruments/uvid_right_sw")
dr_i("rel_ss_alt", "sim/operation/failures/rel_ss_alt")
dr_i("rel_cop_alt", "sim/operation/failures/rel_cop_alt")
--------------------------------------
Cdref("m_10000", "cust/t134/instruments/m_10000")
Cdref("m_1000", "cust/t134/instruments/m_1000")
Cdref("m_100", "cust/t134/instruments/m_100")
Cdref("m_10", "cust/t134/instruments/m_10")
Cdref("m_1", "cust/t134/instruments/m_1")
Cdref("neg_hight", "cust/t134/instruments/neg_hight")
Cdref("alt_metrs_100_pil", "cust/t134/instruments/alt_metrs_100_pil")
--dr_f("altitude_ft_pilot", "sim/cockpit2/gauges/indicators/altitude_ft_pilot") in sard_skv.lua
dr_f("altitude_ft_stby", "sim/cockpit2/gauges/indicators/altitude_ft_stby")

Cdref("m_10000_cop", "cust/t134/instruments/m_10000_cop")
Cdref("m_1000_cop", "cust/t134/instruments/m_1000_cop")
Cdref("m_100_cop", "cust/t134/instruments/m_100_cop")
Cdref("m_10_cop", "cust/t134/instruments/m_10_cop")
Cdref("m_1_cop", "cust/t134/instruments/m_1_cop")
Cdref("alt_metrs_100_cop", "cust/t134/instruments/alt_metrs_100_cop")    -- needle                
Cdref("neg_hight_cop", "cust/t134/instruments/neg_hight_cop")
------- VM -----------
Cdref("vm_m_10000", "cust/t134/instruments/vm_m_10000")
Cdref("vm_m_1000", "cust/t134/instruments/vm_m_1000")
Cdref("vm_m_100", "cust/t134/instruments/vm_m_100")

dr_f("altitude_ft_copilot", "sim/cockpit2/gauges/indicators/altitude_ft_copilot")

Cdr_i("cup_uvid_tog_feet", "cust/t134/instruments/cup_uvid_tog_feet")
Cdr_i("cup_uvid_tog", "cust/t134/instruments/cup_uvid_tog")
Cdr_i("cup_uvid_tog_cop", "cust/t134/instruments/cup_uvid_tog_cop")
------------ UVID F ------------------------
Cdref("m_10000_f", "cust/t134/instruments/m_10000_f")
Cdref("m_1000_f", "cust/t134/instruments/m_1000_f")
Cdref("m_100_f", "cust/t134/instruments/m_100_f")
Cdref("m_10_f", "cust/t134/instruments/m_10_f")
Cdref("m_1_f", "cust/t134/instruments/m_1_f")
Cdref("neg_hight_f", "cust/t134/instruments/neg_hight_f")
Cdref("alt_ft_100_ndl", "cust/t134/instruments/alt_ft_100_ndl")
Cdref("uvid_left_light", "cust/t134/instruments/uvid_left_light")
Cdref("uvid_feet_light", "cust/t134/instruments/uvid_feet_light")
Cdref("uvid_right_light", "cust/t134/instruments/uvid_right_light")

------------ UVID F navigator ------------------------
Cdref("m_10000_f_nav", "cust/t134/instruments/m_10000_f_nav")
Cdref("m_1000_f_nav", "cust/t134/instruments/m_1000_f_nav")
Cdref("m_100_f_nav", "cust/t134/instruments/m_100_f_nav")
Cdref("m_10_f_nav", "cust/t134/instruments/m_10_f_nav")
Cdref("m_1_f_nav", "cust/t134/instruments/m_1_f_nav")
Cdref("neg_hight_f_nav", "cust/t134/instruments/neg_hight_f_nav")
Cdref("alt_ft_100_ndl_nav", "cust/t134/instruments/alt_ft_100_ndl_nav")


local alt_base = 0
local alt = 0
local x, y = 0
function update()


---------- UVID -------------------
	if get(emergency_115_state) == 1 and get(uvid_left_sw) == 1 then
        set(rel_ss_alt, 0)
    else set(rel_ss_alt, 6)
    end
	
	if get(emergency_115_state) == 1 then
		if get(uvid_left_sw) == 0 then
			set(uvid_left_light, 1)
		else 
			set(uvid_left_light, 0)
		end
	end

    if get(emergency_115_state) == 1 and get(uvid_feet_sw) == 1 then
        set(rel_cop_alt, 0)
    else set(rel_cop_alt, 6)
    end
	
	if get(emergency_115_state) == 1 then
		if get(uvid_feet_sw) == 0 then
			set(uvid_feet_light, 1)
		else 
			set(uvid_feet_light, 0)
		end
	end
	

	
	if get(emergency_115_state) == 1 then
		if get(uvid_right_sw) == 0 then
			set(uvid_right_light, 1)
		else 
			set(uvid_right_light, 0)
		end
	end

       alt = get(altitude_ft_pilot) * 0.3048  -- in meters

        x, y = math.modf (alt)
    
        local x_1, y_1 = math.modf(get(x / 10000))
        set(m_10000, x_1 )-- + y_1
    
        local x_2, y_2 = math.modf(y_1 * 10)
        set(m_1000, x_2 )-- + y_2
    
        local x_3, y_3 = math.modf(y_2 * 10)
        set(m_100, x_3) -- + y_3
        set(alt_metrs_100_pil, x_3 + y_3)
    
        set(m_10, y_3 * 10 + (y / 10))
    
        local x_4, y_4 = math.modf(get(m_10))
    
        set(m_1, y_4 + y)
   
   if get(m_1) < 0 then set(neg_hight, 1) 
    else set(neg_hight, 0) end
  -----------------------------------------
    if get(emergency_115_state) == 1 and get(uvid_right_sw) == 1 then
        local alt_cop = get(altitude_ft_copilot) * 0.3048  -- in meters

        x_cop, y_cop = math.modf (alt_cop)
    
        local x_1_cop, y_1_cop = math.modf(get(x_cop / 10000))
        set(m_10000_cop, x_1_cop )-- + y_1
    
        local x_2_cop, y_2_cop = math.modf(y_1_cop * 10)
        set(m_1000_cop, x_2_cop )-- + y_2
    
        local x_3_cop, y_3_cop = math.modf(y_2_cop * 10)
        set(m_100_cop, x_3_cop) -- + y_3_cop
        set(alt_metrs_100_cop, x_3_cop + y_3_cop)
    
        set(m_10_cop, y_3_cop * 10 + (y_cop / 10))
    
        local x_4_cop, y_4_cop = math.modf(get(m_10_cop))
    
        set(m_1_cop, y_4_cop + y_cop)
   
        if get(m_1_cop) < 0 then set(neg_hight_cop, 1) 
        else set(neg_hight_cop, 0) end
    end        

--[[        local r, b = math.modf (alt_cop)

        local j_1, v_1 = math.modf(get(r / 10000))
        set(m_10000_cop, j_1 )-- + y_1

        local j_2, v_2 = math.modf(v_1 * 10)
        set(m_1000_cop, j_2 )-- + y_2

        local j_3, v_3 = math.modf(v_2 * 10)
        set(m_100_cop, j_3) -- + y_3

        set(m_10_cop, v_3 * 10 + (b / 10))

        local j_4, v_4 = math.modf(get(m_10_cop))

        set(m_1_cop, v_4 * 10 + b)
    end
   
   if get(m_1_cop) < 0 then set(neg_hight_cop, 1) 
    else set(neg_hight_cop, 0) end--]]

 --------------- VM 15 ------------------
 	local alt_vm = get(altitude_ft_stby) * 0.3048  -- in meters

    local x, y = math.modf (alt_vm)
 	local x_1_m, y_1_m = math.modf(get(x / 10000))
    set(vm_m_10000, x_1_m + y_1_m)

    local x_2_m, y_2_m = math.modf(y_1_m * 10)
    set(vm_m_1000, x_2_m + y_2_m)

    local x_3_m, y_3_m = math.modf(y_2_m * 10)
    set(vm_m_100, x_3_m + y_3_m)

    --set(vm_m_10, y_3_m * 10 + x_3_m)
  -------------- UVID F ----------------------
  	local alt_f = get(altitude_ft_copilot)

    local x_f, y_f = math.modf (alt_f)

    local x_1_f, y_1_f = math.modf(get(x_f / 10000))
    set(m_10000_f, x_1_f )-- + y_1_f

    local x_2_f, y_2_f = math.modf(y_1_f * 10)
    set(m_1000_f, x_2_f )-- + y_2_f

    local x_3_f, y_3_f = math.modf(y_2_f * 10)
    set(m_100_f, x_3_f) --+ y_3_f
    set(alt_ft_100_ndl, x_3_f + y_3_f)

    set(m_10_f, y_3_f * 10 + y_f / 10)

    local x_4_f, y_4_f = math.modf(get(m_10_f))
    set(m_1_f, y_4_f * 10 + y_f)
   
   if get(m_1_f) < 0 then set(neg_hight_f, 1) 
    else set(neg_hight_f, 0) end

 -------------- UVID F navigator----------------------
  	local alt_f_nav = get(altitude_ft_pilot)

    local x_f_nav, y_f_nav = math.modf (alt_f_nav)

    local x_1_f_nav, y_1_f_nav = math.modf(get(x_f_nav / 10000))
    set(m_10000_f_nav, x_1_f_nav )-- + y_1_f_nav

    local x_2_f_nav, y_2_f_nav = math.modf(y_1_f_nav * 10)
    set(m_1000_f_nav, x_2_f_nav )-- + y_2_f_nav

    local x_3_f_nav, y_3_f_nav = math.modf(y_2_f_nav * 10)
    set(m_100_f_nav, x_3_f_nav) --+ y_3_f_nav
    set(alt_ft_100_ndl_nav, x_3_f_nav + y_3_f_nav)

    set(m_10_f_nav, y_3_f_nav * 10 + y_f_nav / 10)

    local x_4_f_nav, y_4_f_nav = math.modf(get(m_10_f_nav))
    set(m_1_f_nav, y_4_f_nav * 10 + y_f_nav)
   
   if get(m_1_f_nav) < 0 then set(neg_hight_f_nav, 1) 
    else set(neg_hight_f_nav, 0) end
	
  if get(emergency_115_state) == 1 and get(uvid_feet_sw_nav) == 0 then
    set(m_1000_f_nav, 0) set(m_100_f_nav, 0) set(m_10_f_nav, 0) set(alt_ft_100_ndl_nav, 0)
    end
	
end


function onAirportLoaded()

    if get(startup_running) == 1 then
        set(uvid_feet_cup_sw, 0) set(uvid_feet_sw, 1)
        set(uvid_left_cup_sw, 0) set(uvid_left_sw, 1)
        set(uvid_right_cup_sw, 0) set(uvid_right_sw, 1)
    
    else set(uvid_feet_cup_sw, 1) set(uvid_feet_sw, 0)
        set(uvid_left_cup_sw, 1) set(uvid_left_sw, 0)
        set(uvid_right_cup_sw, 1) set(uvid_right_sw, 0)



    end
end
