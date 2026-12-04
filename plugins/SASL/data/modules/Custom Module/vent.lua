-- addSearchPath (moduleDirectory.. "/sounds/")
-- dr_i("has_sound", "sim/operation/sound/has_sound")
-- defineProperty ("switch_sound_flags", globalPropertyiae("cust134/sounds/switch_sound_flags"))

-- this is cockpit ventilator angle calculations

-- define property table

--defineProperty("vent_1", globalPropertyf("sim/custom/xap/An24_misc/vent_1"))
Cdref("vent_1", "cust/t134/ventilation/vent_1")
--defineProperty("vent_2", globalPropertyf("sim/custom/xap/An24_misc/vent_2"))
Cdref("vent_2", "cust/t134/ventilation/vent_2")
--defineProperty("vent_3", globalPropertyf("sim/custom/xap/An24_misc/vent_3"))
Cdref("vent_3", "cust/t134/ventilation/vent_3")
-- Cdref("window_cap[0]", "cust/t134/ventilation/window_cap[0]")
-- Cdref("window_cap[1]", "cust/t134/ventilation/window_cap[1]")
Cdref("window_cap_0", "cust/t134/ventilation/window_cap_0")
Cdref("window_cap_1", "cust/t134/ventilation/window_cap_1")
Cdref("panel_speed", "cust/t134/ventilation/panel_speed") -- TRYASKA
Cdref("panel_test", "cust/t134/ventilation/panel_test") -- TRYASKA
Cdref("panel_float", "cust/t134/ventilation/panel_float") -- TRYASKA
Cdref("ap_fb", "cust/t134/instruments/ap_move_fb")
Cdref("ap_lr", "cust/t134/instruments/ap_move_lr")
Cdref("ap_move_lock", "cust/test/ap_move_lock")
Cdr_i("yoke_1_vis", "cust/t134/ventilation/yoke_1_vis") -- yoke visibility, if 0, yoke is showing, if 1 - hidden
Cdr_i("yoke_2_vis", "cust/t134/ventilation/yoke_2_vis") -- yoke visibility, if 0, yoke is showing, if 1 - hidden
Cdr_i("vent_1_vis", "cust/t134/ventilation/vent_1_vis")
Cdref("vent_1_vis_rot", "cust/t134/ventilation/vent_1_vis_rot")
Cdr_i("vent_2_vis", "cust/t134/ventilation/vent_2_vis")
Cdref("vent_2_vis_rot", "cust/t134/ventilation/vent_2_vis_rot")
Cdr_i("vent_3_vis", "cust/t134/ventilation/vent_3_vis")
Cdref("vent_3_vis_rot", "cust/t134/ventilation/vent_3_vis_rot")
dr_f("height_v", "sim/cockpit2/gauges/indicators/radio_altimeter_height_ft_pilot")

--defineProperty("vent_1_sw", globalPropertyi("sim/custom/xap/An24_misc/vent_1_sw"))
Cdref("vent_1_sw", "cust/t134/ventilation/vent_1_sw")
--defineProperty("vent_2_sw", globalPropertyi("sim/custom/xap/An24_misc/vent_2_sw"))
Cdref("vent_2_sw", "cust/t134/ventilation/vent_2_sw")
--defineProperty("vent_3_sw", globalPropertyi("sim/custom/xap/An24_misc/vent_3_sw"))
Cdref("vent_3_sw", "cust/t134/ventilation/vent_3_sw")

dr_i("gea", "sim/flightmodel/forces/L_gear")

Cdr_i("shtorka_1_flag", "cust/t134/test/shtorka_1_flag")

Cdr_i("shtorka_2_flag", "cust/t134/test/shtorka_2_flag")


electro_flag = globalPropertyf("cust/t134/electro/electro_main_network_flag")




--defineProperty("bus_DC_27_volt", globalPropertyf("sim/custom/xap/An24_power/bus_DC_27_volt")) 
bus_DC_27_volt = globalPropertyf("cust/t134/electro/pt_1500c_volt")
--defineProperty("frame_time", globalPropertyf("sim/custom/xap/An24_time/frame_time")) -- flight time
frame_time = globalPropertyf("sim/time/framerate_period")
--defineProperty("cam_in_cockpit", globalPropertyi("sim/graphics/view/view_is_external"))
cam_in_cockpit = globalPropertyi("sim/graphics/view/view_is_external")

fan_1_move = createGlobalPropertyf("cust/t134/ventilation/fan_1_move")
fan_2_move = createGlobalPropertyf("cust/t134/ventilation/fan_2_move")
fan_3_move = createGlobalPropertyf("cust/t134/ventilation/fan_3_move")

--local vent1_sound = sasl.al.loadSample('Custom Sounds/cockpit_fan.wav')
--local vent2_sound = sasl.al.loadSample('Custom Sounds/cockpit_fan.wav')

--playSample(vent1_sound, 1) -- fan sound
--setSampleGain(vent1_sound, 0)
--playSample(vent2_sound, 1) -- fan sound
--setSampleGain(vent2_sound, 0)

-- function tryaska()



-- end

-- fan_sound = sasl.al.loadSample ("sounds/cockpit_fan.wav")

function update()

ra_hgt_pil_meters = get(radio_altimeter_height_ft_pilot) / 3.2808

if ra_hgt_pil_meters > 50 then
set(window_cap_0, 0)
elseif get(window_cap_0) > 0.05 then
set(window_cap_0, get(window_cap_0))
end

if ra_hgt_pil_meters > 50 then
set(window_cap_1, 0)
elseif get(window_cap_1) > 0.05 then
set(window_cap_1, get(window_cap_1))
end

if get(shtorka_1_flag) > 1 then
set(shtorka_1_flag, 1)
end

if get(shtorka_1_flag) < 0 then
set(shtorka_1_flag, 0)
end

if get(shtorka_2_flag) > 1 then
set(shtorka_2_flag, 1)
end

if get(shtorka_2_flag) < 0 then
set(shtorka_2_flag, 0)
end

local vent1_spd = 0
local vent2_spd = 0
local vent3_spd = 0

local UP_SPD = 300
local DN_SPD = 100
local MAX_SPD = 1000  -- deg per second


local spd_up = 200
local spd_dn = 100



-- if get(electro_flag) == 1 and get(vent_1_sw) == 1 then
-- sasl.al.playSample(fan_sound, false) 
-- end

-- if get(electro_flag) == 1 and get(vent_2_sw) == 1 then
-- sasl.al.playSample(fan_sound, false) 
-- end

-- if get(electro_flag) == 1 and get(vent_3_sw) == 1 then
-- sasl.al.playSample(fan_sound, false) 
-- end


	if get(fan_1_move) > 20 then
		set(fan_1_move, 20)
	end
	
	if get(fan_1_move) < -20 then
		set(fan_1_move, -20)
	end
	
	if get(fan_2_move) > 20 then
		set(fan_2_move, 20)
	end
	
	if get(fan_2_move) < -20 then
		set(fan_2_move, -20)
	end
	
	if get(fan_3_move) > 20 then
		set(fan_3_move, 20)
	end
	
	if get(fan_3_move) < -20 then
		set(fan_3_move, -20)
	end


	local passed = math.random(23.250, 24.500, 25.750, 30.250, 50.525)/100
	--0.23
	
	local power = get(bus_DC_27_volt) > 21
	
----TRYASKA----

local speed = get(ind_airspeed_kph_pil) --Airspeed according to indicator
local float1 = math.random(135, 140, 145, 160)/10000
local float2 = math.random(105, 140, 141, 150, 151, 210)/10000
local gear = get(gea)


if speed > 100 and speed < 210 and gear ~= 0 then set(panel_test, 2)
elseif speed > 210 and speed < 340 and gear ~= 0 then set(panel_test, 1)
else set(panel_test, 0)
end

if get(panel_test) == 2 then set(panel_speed, -2.6 + spd_up * float1) -- MID
elseif get(panel_test) == 1 then set(panel_speed, -1 + spd_dn * float2) -- BIG
else set(panel_speed, 0)
end

-- if get(panel_speed) > 1 then set(panel_speed, 1)
-- end

-- if get(panel_speed) < -0.5 then set(panel_speed, 0)
-- end

----TRYASKA---


	if get(electro_flag) == 1 then
		if get(vent_1_sw) == 1 then
			set(vent_1, get(vent_1) + 1)
	end
end


		 -- fan 1 movement
	if get(vent_1) > 4 then
		set(vent_1_vis, 1)
	else
		set(vent_1_vis, 0)
	end


	if get(vent_1) > 5 then
		set(vent_1, 5)
	end

	if get(vent_1) < 0 then
		set(vent_1, 0)
	end


	if get(vent_1) == 5 then
		set(vent_1_vis_rot, get(vent_1_vis_rot) + 0.1)
	end
	

	if get(vent_1_vis_rot) > 20 then
		set(vent_1_vis_rot, get(vent_1_vis_rot) - 14)
	end

	if get(vent_1_sw) == 0 and get(vent_1) == 5 then
		set(vent_1, get(vent_1) - 5)
	end


	if get(electro_flag) == 1 then
		if get(vent_2_sw) == 1 then
			set(vent_2, get(vent_2) + 1)
	end
end


		 -- fan 2 movement
	if get(vent_2) > 4 then
		set(vent_2_vis, 1)
	else
		set(vent_2_vis, 0)
	end


	if get(vent_2) > 5 then
		set(vent_2, 5)
	end

	if get(vent_2) < 0 then
		set(vent_2, 0)
	end


	if get(vent_2) == 5 then
		set(vent_2_vis_rot, get(vent_2_vis_rot) + 0.1)
	end
	

	if get(vent_2_vis_rot) > 20 then
		set(vent_2_vis_rot, get(vent_2_vis_rot) - 14)
	end

	if get(vent_2_sw) == 0 and get(vent_2) == 5 then
		set(vent_2, get(vent_2) - 5)
	end


	if get(electro_flag) == 1 then
		if get(vent_3_sw) == 1 then
			set(vent_3, get(vent_3) + 1)
	end
end


		 -- fan 3 movement
	if get(vent_3) > 4 then
		set(vent_3_vis, 1)
	else
		set(vent_3_vis, 0)
	end


	if get(vent_3) > 5 then
		set(vent_3, 5)
	end

	if get(vent_3) < 0 then
		set(vent_3, 0)
	end


	if get(vent_3) == 5 then
		set(vent_3_vis_rot, get(vent_3_vis_rot) + 0.1)
	end
	

	if get(vent_3_vis_rot) > 20 then
		set(vent_3_vis_rot, get(vent_3_vis_rot) - 14)
	end

	if get(vent_3_sw) == 0 and get(vent_3) == 5 then
		set(vent_3, get(vent_3) - 5)
	end




	
	-- vent loudness



end

-- do_every_frame ("tryaska()")