size = {1024, 724}

--defineProperty("bg", loadImage("rsbn.dds", 0, 0, 1024, 724))
--defineProperty("rotary", loadImage("rot_switch.dds"))
--defineProperty("detailed", loadImage("rsbn.dds", 0, 731, 150, 150))
--defineProperty("glass_cap", loadImage("rsbn.dds", 11, 895, 78, 32))

--defineProperty("digitsImage", loadImage("white_digit_strip.png", 0, 0, 16, 196))
--defineProperty("needle1", loadImage("needles.dds", 311, 73, 18, 173))
--defineProperty("needle2", loadImage("rsbn.dds", 205, 774, 22, 158))

--defineProperty("green_led", loadImage("leds.dds", 20, 0, 20, 20)) 
--defineProperty("red_led", loadImage("leds.dds", 40, 0, 20, 20)) 

--defineProperty("tmb_up", loadImage("tumbler_up.dds"))
--defineProperty("tmb_dn", loadImage("tumbler_down.dds"))



--defineProperty("lat", globalPropertyf("sim/flightmodel/position/latitude"))
lat = globalPropertyf("sim/flightmodel/position/latitude")
--defineProperty("lon", globalPropertyf("sim/flightmodel/position/longitude"))
lon = globalPropertyf("sim/flightmodel/position/longitude")
--defineProperty("alt", globalPropertyf("sim/flightmodel/position/elevation"))
alt = globalPropertyf("sim/flightmodel/position/elevation")
--defineProperty("TAS", globalPropertyf("sim/flightmodel/position/true_airspeed"))
TAS = globalPropertyf("sim/flightmodel/position/true_airspeed")


--defineProperty("rsbn_channel", globalPropertyi("sim/custom/xap/An24_rsbn/channel"))
rsbn_channel = globalPropertyi("cust/t134/rsbn/channel")
--defineProperty("rsbn_receive", globalPropertyi("sim/custom/xap/An24_rsbn/receive"))
rsbn_receive = globalPropertyi("cust/t134/rsbn/receive")
--defineProperty("rsbn_lat", globalPropertyf("sim/custom/xap/An24_rsbn/lat"))
rsbn_lat = globalPropertyf("cust/t134/rsbn/rsbn_lat")
--defineProperty("rsbn_lon", globalPropertyf("sim/custom/xap/An24_rsbn/lon"))
rsbn_lon = globalPropertyf("cust/t134/rsbn/rsbn_lon")
--defineProperty("rsbn_elev", globalPropertyf("sim/custom/xap/An24_rsbn/elev"))
rsbn_elev = globalPropertyf("cust/t134/rsbn/rsbn_elev")
--defineProperty("rsbn_deflection", globalPropertyf("sim/custom/xap/An24_rsbn/defl"))
rsbn_deflection = createGlobalPropertyf("cust/t134/rsbn/deflection")
--defineProperty("rsbn_flag", globalPropertyi("sim/custom/xap/An24_rsbn/flag"))
rsbn_flag = createGlobalPropertyi("cust/t134/rsbn/rsbn_flag")

--defineProperty("rsbn_cc", globalPropertyf("sim/custom/xap/An24_rsbn/rsbn_cc"))
rsbn_cc = globalPropertyf("cust/t134/rsbn/rsbn_cc")
--defineProperty("bus_DC_27_volt", globalPropertyf("sim/custom/xap/An24_power/bus_DC_27_volt_emerg")) 
bus_DC_27_volt = globalPropertyf("cust/t134/electro/pt_200c_volt")
--defineProperty("bus_AC_115_volt", globalPropertyf("sim/custom/xap/An24_power/bus_AC_115_volt")) 
bus_AC_115_volt = globalPropertyf("cust/t134/electro/pt_1500c_volt")
--defineProperty("frame_time", globalPropertyf("sim/custom/xap/An24_time/frame_time")) -- time for frames
frame_time = globalPropertyf("sim/time/framerate_period")
rsbn_azs = createGlobalPropertyi("cust/t134/rsbn/rsbn_azs")

--local channel1 = 0
channel1 = createGlobalPropertyi("cust/t134/rsbn/channel1")
--local channel2 = 0
channel2 = createGlobalPropertyi("cust/t134/rsbn/channel2")
--local channel = 0
channel = createGlobalPropertyi("cust/t134/rsbn/channel")
--local orbit = 0
orbit = createGlobalPropertyf("cust/t134/rsbn/orbit")
--local azimut = 0
azimut = createGlobalPropertyf("cust/t134/rsbn/azimut")
--local azimut2 = 0
azimut2 = createGlobalPropertyf("cust/t134/rsbn/azimut2")
--local lat1 = 0
lat1 = createGlobalPropertyf("cust/t134/rsbn/lat1")
--local lon1 = 0
lon1 = createGlobalPropertyf("cust/t134/rsbn/lon1")
--local lat2 = 0
lat2 = createGlobalPropertyf("cust/t134/rsbn/lat2")
--local lon2 = 0
lon2 = createGlobalPropertyf("cust/t134/rsbn/lon2")
--local lat3 = 0
lat3 = createGlobalPropertyf("cust/t134/rsbn/lat3")
--local lon3 = 0
lon3 = createGlobalPropertyf("cust/t134/rsbn/lon3")
--local elev = 0
elev = createGlobalPropertyf("cust/t134/rsbn/elev")
--local mode = 0
mode = createGlobalPropertyi("cust/t134/rsbn/mode")

--0:off 1:azi.to 2:azi.from 3:orbi.left 4:orbi.right 5:zpu

--local set_orbit = 0
set_orbit = createGlobalPropertyf("cust/t134/rsbn/set_orbit")
--local set_azimut = 0
set_azimut = createGlobalPropertyf("cust/t134/rsbn/set_azimut")
--local set_ZPU = 0
set_ZPU = createGlobalPropertyf("cust/t134/rsbn/set_ZPU")
--local set_targetangle = 0
set_targetangle = createGlobalPropertyf("cust/t134/rsbn/set_targetangle")
--local set_targetdist = 0
set_targetdist = createGlobalPropertyf("cust/t134/rsbn/set_targetdist")
--local XTK = 0
XTK = createGlobalPropertyf("cust/t134/rsbn/XTK")
--local SRP_azimut = 0
SRP_azimut = createGlobalPropertyf("cust/t134/rsbn/SRP_azimut")
--local SRP_orbit = 0
SRP_orbit = createGlobalPropertyf("cust/t134/rsbn/SRP_orbit")
--local range = 0
range = createGlobalPropertyf("cust/t134/rsbn/range")


--local red_lamp = 0
red_lamp = createGlobalPropertyf("cust/t134/rsbn/red_lamp")
--local green_lamp = 0
green_lamp = createGlobalPropertyf("cust/t134/rsbn/green_lamp")
--local power = 0
power = createGlobalPropertyi("cust/t134/rsbn/power")
--local power_sw = 0
power_sw = createGlobalPropertyi("cust/t134/rsbn/power_sw")


local angle1 = 0
local angle2 = 0
local angle3 = 0
local angle4 = 0
local angle5 = 0


local last_angle1 = 0
local last_angle2 = 0
local last_angle3 = 0
local last_angle4 = 0
local last_angle5 = 0


local v1 = 0
local v2 = 0

function update()



if get(channel1) < 0 then
channel1 = 0
elseif get(channel1) > 40 then
channel1 = 40
end
if get(channel2) < 0 then
channel2 = 0
elseif get(channel2) > 9 then
channel2 = 9
end
channel = get(channel1) + get(channel2)
set(get(rsbn_channel), channel)
if get(mode) < 0 then
mode = 0
elseif get(mode) > 5 then
mode = 5
end


if get(set_orbit) < 0 then
set_orbit = 0
end
if get(set_targetdist) < 0 then
set_targetdist = 0
end
if get(set_azimut) > 360 then
set_azimut = set_azimut - 360
elseif get(set_azimut) < 0 then
set_azimut = set_azimut + 360
end
if get(set_ZPU) > 360 then
set_ZPU = set_ZPU - 360
elseif get(set_ZPU) < 0 then
set_ZPU = set_ZPU + 360
end
if get(set_targetangle) > 360 then
set_targetangle = set_targetangle - 360
elseif get(set_targetangle) < 0 then
set_targetangle = set_targetangle + 360
end



	if get(power) == 1 and get(rsbn_receive) == 1 then v1 = azimut + (math.random() - 0.49999) * 2 
	elseif power == 1 then v1 = v1 + (math.random() - 0.3) * 2
	end
	
	if v1 > 180 then v1 = v1 - 360
	elseif v1 < -180 then v1 = v1 + 360 end
	
	if power == 1 and get(rsbn_receive) == 1 then v2 = azimut2 + (math.random() - 0.49999) * 2 
	elseif power == 1 then v2 = v2 + (math.random() - 0.3) * 2
	end
	
	if v2 > 180 then v2 = v2 - 360
	elseif v2 < -180 then v2 = v2 + 360 end

	local passed = get(frame_time)
if passed > 0 then
	-- needle 1 smooth
   	local delta1 = v1 - last_angle1
    if delta1 > 180 then delta1 = delta1 - 360
    elseif delta1 < -180 then delta1 = delta1 + 360 end
    angle1 = angle1 + 2 * delta1 * passed
    if angle1 > 180 then angle1 = angle1 - 360
    elseif angle1 < -180 then angle1 = angle1 + 360 end
	
   
	local delta2 = v2 - last_angle2
    if delta2 > 180 then delta2 = delta2 - 360
    elseif delta2 < -180 then delta2 = delta2 + 360 end
    angle2 = angle2 + 2 * delta2 * passed
    if angle2 > 180 then angle2 = angle2 - 360
    elseif angle2 < -180 then angle2 = angle2 + 360 end	

	local delta3 = get(set_azimut) - get(last_angle3)
    if delta3 > 180 then delta3 = delta3 - 360
    elseif delta3 < -180 then delta3 = delta3 + 360 end
    angle3 = angle3 + 15 * delta3 * passed
    if angle3 > 180 then angle3 = angle3 - 360
    elseif angle3 < -180 then angle3 = angle3 + 360 end	

	local delta4 = get(set_ZPU) - get(last_angle4)
    if delta4 > 180 then delta4 = delta4 - 360
    elseif delta4 < -180 then delta4 = delta4 + 360 end
    angle4 = angle4 + 15 * delta4 * passed
    if angle4 > 180 then angle4 = angle4 - 360
    elseif angle4 < -180 then angle4 = angle4 + 360 end	

	local delta5 = get(set_targetangle) - get(last_angle5)
    if delta5 > 180 then delta5 = delta5 - 360
    elseif delta5 < -180 then delta5 = delta5 + 360 end
    angle5 = angle5 + 15 * delta5 * passed
    if angle5 > 180 then angle5 = angle5 - 360
    elseif angle5 < -180 then angle5 = angle5 + 360 end	

	
end
	last_angle1 = angle1
	last_angle2 = angle2
	last_angle3 = angle3
	last_angle4 = angle4
	last_angle5 = angle5


--handle power
	local power27 = get(bus_DC_27_volt) > 10
	local power = get(power)
	if get(power27) == 1 and get(bus_AC_115_volt) > 10 and get(power_sw) == 1 then
		set(power, 1)
	else 
		set(power, 0)
	end
	set(rsbn_cc, power * 3)


--if we got something, we do the calculations much more often than the logic script
if get(rsbn_receive) == 1 and power == 1 then

lat1 = get(lat) * math.pi / 180 
lon1 = get(lon) * math.pi / -180 
lat2 = get(rsbn_lat)
lon2 = get(rsbn_lon)
elev = get(rsbn_elev)

--orbit = (2 * math.asin(math.sqrt((math.sin((lat1 - lat2) / 2)) ^ 2 + math.cos(lat1) * math.cos(lat2) * (math.sin((lon1 - lon2) / 2)) ^ 2))) * 180 * 60 / math.pi *  1852 + get(alt) - elev
azimut = math.mod(math.atan2(math.sin(lon1 - lon2) * math.cos(lat2), math.cos(lat1) * math.sin(lat2) - math.sin(lat1) * math.cos(lat2) * math.cos(lon1 - lon2)) + math.pi, 2 * math.pi)
orbit = (2 * math.asin(math.sqrt((math.sin((lat1 - lat2) / 2)) ^ 2 + math.cos(lat1) * math.cos(lat2) * (math.sin((lon1 - lon2) / 2)) ^ 2)))

if azimut < 0 then
azimut = azimut + 2 * math.pi
end
--are we out of range?
range = 3.57 * math.sqrt(get(alt)) * 1000
orbit =orbit * 10800 / math.pi *  1852

if orbit > range or orbit < get(alt) then
	set(rsbn_receive, 0)
end

orbit = math.sqrt(orbit ^ 2 + (get(alt) - elev)^2)

azimut = ( azimut * 180 / math.pi )
azimut2 = ( azimut - math.floor(azimut/10) * 10 ) * 36


--are we out of range?


--KPPM outputs
--azimut
if mode == 0 then
XTK = 0
elseif mode == 1 or mode == 2 then

XTK = math.sin( ( set_azimut - azimut ) * math.pi / 180) * ( orbit / 1000 )

--orbit
elseif mode == 3 or mode == 4 then
XTK = ( orbit - set_orbit ) / 1000
--SRP
elseif mode ==5 then
lat3 = math.asin(math.sin(lat2) * math.cos(set_targetdist / 1850 * math.pi / 10800) + math.cos(lat2) * math.sin(set_targetdist / 1850 * math.pi / 10800) * math.cos(set_targetangle * math.pi / 180))
if (math.cos(lat3) == 0) then
lon3 = lon2
else
lon3 = math.mod(lon2 - math.asin(math.sin(set_targetangle * math.pi / 180) * math.sin(set_targetdist / 1850 * math.pi / 10800) / math.cos(lat3)) + math.pi, 2 * math.pi) - math.pi
end
SRP_azimut = math.mod(math.atan2(math.sin(lon1 - lon3) * math.cos(lat3), math.cos(lat1) * math.sin(lat3) - math.sin(lat1) * math.cos(lat3) * math.cos(lon1 - lon3)), 2 * math.pi)
SRP_orbit = (2 * math.asin(math.sqrt((math.sin((lat1 - lat3) / 2)) ^ 2 + math.cos(lat1) * math.cos(lat3) * (math.sin((lon1 - lon3) / 2)) ^ 2)))
if SRP_azimut < 0 then
SRP_azimut = SRP_azimut + 2 * math.pi
end
SRP_azimut = ( SRP_azimut * 180 / math.pi )
SRP_orbit = math.sqrt((SRP_orbit * 10800 / math.pi *  1852)^2 + (get(alt) - elev)^2)

XTK = math.sin( ( set_ZPU - SRP_azimut ) * math.pi / 180) * ( SRP_orbit / 1000 )
end
if mode == 2 or mode == 4 then
XTK = -XTK
end

--2.35 = 4th dot == 5KM
if XTK < 5 and  XTK > -5 then
XTK = XTK * 0.47
elseif XTK > 5 and XTK < 10 then
XTK = XTK * 0.03 + 2.2
elseif XTK < -5 and XTK > -10 then
XTK = XTK * 0.03 - 2.2
elseif XTK > 10 then
XTK = 2.5
else
XTK = -2.5
end

set(rsbn_flag, 1)

set(rsbn_deflection, XTK)

if orbit < ( get(TAS) * 3.6 / 30 * 1000) then
green_lamp = 1
else
green_lamp = 0
end
if ( set_azimut - azimut ) < 1.1 and ( set_azimut - azimut ) > -1.1 and ( orbit - set_orbit ) < 1100 and ( orbit - set_orbit ) > -1100 then
red_lamp = 1
else
red_lamp = 0
end

end
if get(rsbn_receive) ~= 1 then
set(rsbn_flag, 0)
set(rsbn_deflection, 0)
red_lamp = 0
green_lamp = 0
end
end

