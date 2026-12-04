-- this is UVID-15FK logic

--static_fail_L = globalPropertyi("sim/operation/failures/rel_static")  -- static fail

-- time
frame_time = globalPropertyf("sim/time/framerate_period") -- flight time

-- current altitude
msl_alt = globalPropertyf("sim/flightmodel/position/elevation")  -- phisical altitude MSL. meters
msl_press = globalPropertyf("sim/weather/barometer_sealevel_inhg")  -- pressire at sea level in.Hg


-- indication and controls
uvid_nav_needle_left = createGlobalPropertyf ("cust/t134/instruments/uvid_nav_needle_left")  -- стрелка высотомера УВИД КВС
uvid_nav_feet_counter = createGlobalPropertyf ("cust/t134/instruments/uvid_nav_feet_counter")  -- барабанчик счета удиниц футов
uvid_nav_hundreads_counter = createGlobalPropertyf ("cust/t134/instruments/uvid_nav_hundreads_counter")  -- барабанчик счета сотен футов
uvid_nav_thousands_counter = createGlobalPropertyf ("cust/t134/instruments/uvid/uvid_nav_thousands_counter")  -- барабанчик счета тысяч футов
uvid_nav_tens_thousands_counter = createGlobalPropertyf ("cust/t134/instruments/uvid/uvid_nav_tens_thousands_counter") -- барабанчик счета десятков тысяч футов
uvid_nav_pressure_knob = createGlobalPropertyf ("cust/t134/instruments//uvid/uvid_nav_pressure_knob")  -- ручка установки давления
uvid_nav_pressure_one = createGlobalPropertyf ("cust/t134/instruments/uvid/uvid_nav_pressure_one")  -- единицы давления
uvid_nav_pressure_ten = createGlobalPropertyf ("cust/t134/instruments/uvid/uvid_nav_pressure_ten") -- десятки давления
uvid_nav_pressure_hund = createGlobalPropertyf ("cust/t134/instruments/uvid/uvid_nav_pressure_hund")  -- сотни давления
uvid_nav_pressure_thous = createGlobalPropertyf ("cust/t134/instruments/uvid/uvid_nav_pressure_thous")  -- тысячи давления

uvid_on = createGlobalPropertyi("cust/t134/instruments/uvid/uvid_nav_on")  -- выключатель УВИД

sim_barometer_setting = globalPropertyf("sim/cockpit/misc/barometer_setting")  -- лампочка УВИД15
vd15_lamp = createGlobalPropertyf("cust/t134/instruments/uvid/vd15_nav_lamp")  -- лампочка УВИД15

--aircraft_power = globalPropertyi("cust/t134/electro/emergency_115_state")




function update()


local left_MSL = 0
local uvid_alt = 0
local uvid_alt_act = 0
local msl_counter = 0
local msl = 0


	local passed = get(frame_time)
	
	-- calculate altitude
--	local staticFail_left = get(static_fail_L) == 6
    msl_counter = msl_counter +math.random(0.07,0.1)
    if msl_counter > 1 then
       msl_counter = 0
	   msl = get(msl_alt) * 3.28083 -- real alt MSL in feetl
    end


--	if not staticFail_left then
--		left_MSL = msl -- update altitudes for left altimeters
--	end
	
	-- check power
	local power = get(emergency_115_state)
	local sw_on = get(uvid_on) == 1
	local press_set = get(uvid_nav_pressure_knob)
	local press_inHg = press_set * 0.0295300586467
	
	-- sounds
--	if switcher_last ~= sw_on then
--		playSample(switcher_sound, 0)
--	end
--local switcher_last = sw_on
	
	-- calculate indicated altidude
	if get(power) == 1 and get(sw_on) == 0 then
		uvid_alt = left_MSL + (press_inHg - get(msl_press)) * 1000  -- calculate barometric altitude in feet
	end
	
	-- altitude on needle
	uvid_alt_act = uvid_alt_act + (uvid_alt - uvid_alt_act) * passed * 5
	
	-- altitude on first drumm
	local alt_dr_1 = uvid_alt_act % 100
	
	-- altitude hundreds drumm
	local alt_dr_100 = math.floor((uvid_alt_act % 1000) * 0.01) + math.max(math.max((alt_dr_1 - 50), 0) / 50, 0)
	
	-- altitude thousadns drumm
	local alt_dr_1000 = math.floor((uvid_alt_act % 10000) * 0.001) + math.max(math.max((alt_dr_100 - 9), 0), 0)
	
	-- altitude tens thousands drumm
	local alt_dr_10th = math.floor((uvid_alt_act % 100000) * 0.0001) + math.max(math.max((alt_dr_1000 - 9), 0), 0)
	
	
	-- pressure drumms
	-- ones
	local press_1 = press_set % 10
	
	-- tens
	local press_10 = math.floor((press_set % 100) * 0.1) + math.max(math.max((press_1 - 9), 0), 0)
	
	-- hundreads
	local press_100 = math.floor((press_set % 1000) * 0.01) + math.max(math.max((press_10 - 9), 0), 0)
	
	-- thausands
	local press_1000 = math.floor((press_set % 10000) * 0.001) + math.max(math.max((press_100 - 9), 0), 0)
	
--	local lamp_shine = power == 1 and sw_on and (not power115 or uvid_alt > 50000 or press_set < 788 or press_set > 1074)
	
	local lamp_shine = 0
	
	if get(power) == 1 and get(sw_on) == 0 then
			set(lamp_shine, 1)
		else
			set(lamp_shine, 0)
	end
	
	set(get(vd15_lamp), lamp_shine)
	
	-- set results
	set(get(uvid_nav_needle_left), uvid_alt_act * 360 / 1000)
	set(get(uvid_nav_feet_counter), uvid_alt_act)
	set(get(uvid_nav_hundreads_counter), alt_dr_100)
	set(get(uvid_nav_thousands_counter), alt_dr_1000)
	set(get(uvid_nav_tens_thousands_counter), alt_dr_10th)
	
	set(get(uvid_nav_pressure_one), press_1)
	set(get(uvid_nav_pressure_ten), press_10)
	set(get(uvid_nav_pressure_hund), press_100)
	set(get(uvid_nav_pressure_thous), press_1000)
	
	set(get(sim_barometer_setting), press_inHg)

end