-- this is RSBN panel

-- controls
rsbn_control_strobe = createGlobalPropertyi ("t134/navigation/rsbn_control_strobe",0)
rsbn_control_azimuth = createGlobalPropertyi ("t134/navigation/rsbn_control_azimuth",0)
rsbn_control_distance = createGlobalPropertyi ("t134/navigation/rsbn_control_distance",0)


rsbn_ch_ten = createGlobalPropertyi("t134/navigation/rsbn_ch_ten",0)
rsbn_ch_one = createGlobalPropertyi("t134/navigation/rsbn_ch_one",0)

rsbn_on = createGlobalPropertyi ("t134/navigation/rsbn_on", 0)
rsbn_recon = createGlobalPropertyi ("t134/navigation/rsbn_recon",0)
test_lamps = createGlobalPropertyi ("t134/navigation/test_lamps",0)
day_night_set = createGlobalPropertyi ("t134/navigation/day_night",0)

-- gauges
rsbn_azimuth_ind = createGlobalPropertyf("t134/navigation/rsbn_azimuth_ind")
rsbn_distance_km = createGlobalPropertyf("t134/navigation/rsbn_distance_km")
rsbn_km_one = createGlobalPropertyf("t134/navigation/rsbn_km_one")
rsbn_km_ten = createGlobalPropertyf("t134/navigation/rsbn_km_ten")
rsbn_km_hun = createGlobalPropertyf("t134/navigation/rsbn_km_hun")
rsbn_km_decimal = createGlobalPropertyf("t134/navigation/rsbn_km_decimal")
-- lamps
dist_autonom = createGlobalPropertyf("t134/navigation/dist_autonom",0)
azimuth_autonom = createGlobalPropertyf ("t134/navigation/azimuth_autonom",0)
set(dist_autonom, 1)
set(azimuth_autonom, 1)

-- sources
distance = createGlobalPropertyf("t134/navigation/distance")
azimuth = createGlobalPropertyf ("t134/navigation/azimuth")

frame_time = globalPropertyf("sim/operation/misc/frame_rate_period") 



-- other sources
button_sound = sasl.al.loadSample('sounds/plastic_btn.wav')
rotary_sound = sasl.al.loadSample('sounds/plastic_switch.wav')


local passed = 1

local but_summ_last = 0

local function buttons()
	local rsbn_control_strobe_sw = get(rsbn_control_strobe)
	local rsbn_control_azimuth_sw = get(rsbn_control_azimuth)
	local rsbn_control_distance_sw = get(rsbn_control_distance)
	local but_summ = rsbn_control_strobe_sw + rsbn_control_azimuth_sw + rsbn_control_distance_sw
	
	if but_summ ~= but_summ_last then sasl.al.playSample(button_sound) end
	
	but_summ_last = but_summ
end

local rot_summ_last = 0

local function rotary()

	local rsbn_ch_ten_sw = get(rsbn_ch_ten)
	local rsbn_ch_one_sw = get(rsbn_ch_one)
	
	local summ = rsbn_ch_ten_sw + rsbn_ch_one_sw
	
	if summ ~= rot_summ_last then sasl.al.playSample(rotary_sound) end
	
	rot_summ_last = summ


end


local azimuth_act = 0
local dist_act = 0

local function gauges()

	local azim = get(azimuth) -- deg
	local passed = 0
	local az_delta = azim - azimuth_act
	if az_delta > 180 then az_delta = az_delta - 360
	elseif az_delta < -180 then az_delta = az_delta + 360 end
	
	
	if az_delta > 1 then azimuth_act = azimuth_act + passed * 30
	elseif az_delta < -1 then azimuth_act = azimuth_act - passed * 30
	else azimuth_act = azimuth_act + az_delta * passed * 30
	end
		
	
	
	
	set(get(rsbn_azimuth_ind), azimuth_act)
	
	
	
	
	
	local dist = get(distance) -- km
	
	local dist_delta = dist - dist_act
	
	if dist_delta > 10 then dist_act = dist_act + passed * 60
	elseif dist_delta < -10 then dist_act = dist_act - passed * 60
	else dist_act = dist_act + dist_delta * passed * 6
	end
	
--	local dist_01 = dist_act % 10
	
--  local dist_one = math.floor((dist_act % 100) * 0.1) + math.max(math.max((dist_01  - 8) / 2, 0), 0)
	
--	local dist_10 = math.floor((dist_act % 1000) * 0.01) + math.max(math.max((dist_one  - 9), 0), 0)
	
--	local dist_100 = math.floor((dist_act % 10000) * 0.001) + math.max(math.max((dist_10 - 9), 0), 0)
	
--	local dist_one = math.floor(dist_act/1) % 10)
--	local dist_10 = math.floor(dist_act/10) % 10)
--	local dist_100 = math.floor(dist_act/100) % 10)
	
	set(rsbn_distance_km, dist)
	set(rsbn_km_one,math.floor (dist/1) % 10)
	set(rsbn_km_ten,math.floor (dist/10) % 10)
	set(rsbn_km_hun,math.floor (dist/100) % 10)
	set(rsbn_km_decimal, math.floor(dist*10) % 10)
	

end


--local function lamps()
	
--	local test_btn = get(test_lamps) * math.max((get(bus27_volt_right) - 10) / 18.5, 0)
--	local day_night = 1 - get(day_night_set) * 0.25
--	local lamps_brt = math.max((math.max(get(bus27_volt_left), get(bus27_volt_right)) - 10) / 18.5, 0) * day_night

--	local dist_autonom_brt = math.max(bool2int(get(distance) == 0) * lamps_brt, test_btn)
---	set(dist_autonom, dist_autonom_brt)
	
--	local azimuth_autonom_brt = math.max(bool2int(get(azimuth) == 0) * lamps_brt, test_btn)
--	set(azimuth_autonom, azimuth_autonom_brt)
	
--end




function update()
	passed = get(frame_time)
	
	buttons()
	rotary()
	gauges()
--	lamps()

end