-- панель РСБН для Ту-134А-3 



-- dataref calls
lat = globalPropertyf("sim/flightmodel/position/latitude")
lon = globalPropertyf("sim/flightmodel/position/longitude")
alt = globalPropertyf("sim/flightmodel/position/elevation")
TAS = globalPropertyf("sim/flightmodel/position/true_airspeed")
-- rsbn_channel = globalPropertyi("cust/t134/rsbn/channel")
Cdr_i("rsbn_channel", "cust/t134/rsbn/channel")
rsbn_receive = globalPropertyi("cust/t134/rsbn/receive")
rsbn_lat = globalPropertyf("cust/t134/rsbn/lat")
rsbn_lon = globalPropertyf("cust/t134/rsbn/lon")
rsbn_elev = globalPropertyf("cust/t134/rsbn/elev")
rsbn_cc = globalPropertyf("cust/t134/rsbn/rsbn_cc")
bus_DC_27_volt = globalPropertyf("cust/t134/instruments/volt_bat_ndl_pil")
bus_AC_115_volt = globalPropertyf("cust/t134/electro/po_4500_main_power")
frame_time = globalPropertyf("sim/time/framerate_period")

-- created datarefs
rsbn_deflection = createGlobalPropertyf("cust/t134/rsbn/rsbn_deflection")
rsbn_flag = createGlobalPropertyf("cust/t134/rsbn/rsbn_flag")
-- rsbn_channel_selector_1 = createGlobalPropertyi("cust/t134/rsbn/rsbn_channel_selector_1")
-- rsbn_channel_selector_2 = createGlobalPropertyi("cust/t134/rsbn/rsbn_channel_selector_2")
Cdr_i("rsbn_channel_selector_1", "cust/t134/rsbn/rsbn_channel_selector_1")
Cdr_i("rsbn_channel_selector_2", "cust/t134/rsbn/rsbn_channel_selector_2")
-- rsbn_mode_selector = createGlobalPropertyi("cust/t134/rsbn/rsbn_mode_selector")
Cdr_i("rsbn_mode_selector", "cust/t134/rsbn/rsbn_mode_selector")
rsbn_orbit_selector = createGlobalPropertyf("cust/t134/rsbn/rsbn_orbit_selector")
rsbn_targetdistance_selector = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetdistance_selector")
rsbn_zpu_selector = createGlobalPropertyf("cust/t134/rsbn/rsbn_zpu_selector")
rsbn_targetangle_selector = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetangle_selector")
rsbn_azimut_selector = createGlobalPropertyf("cust/t134/rsbn/rsbn_azimut_selector")
rsbn_power_sw = createGlobalPropertyi("cust/t134/rsbn/rsbn_power")
-- rsbn_azs_nav = createGlobalPropertyi("cust/t134/rsbn/rsbn_azs_nav")
Cdr_i("rsbn_azs_nav", "cust/t134/rsbn/rsbn_azs_nav")
-- rsbn_azs_overhead = createGlobalPropertyi("cust/t134/rsbn/rsbn_azs_overhead")
Cdr_i("rsbn_azs_overhead", "cust/t134/rsbn/rsbn_azs_overhead")

rsbn_azimut_selector_lock = createGlobalPropertyi("cust/t134/rsbn/rsbn_azimut_selector_lock")
Cdr_i("rsbn_azimut_selector_lock", "cust/t134/rsbn/rsbn_azimut_selector_lock")
rsbn_orbit_selector_lock = createGlobalPropertyi("cust/t134/rsbn/rsbn_orbit_selector_lock")
rsbn_zpu_selector_lock = createGlobalPropertyi("cust/t134/rsbn/rsbn_zpu_selector_lock")
rsbn_targetangle_selector_lock = createGlobalPropertyi("cust/t134/rsbn/rsbn_targetangle_selector_lock")
rsbn_targetdistance_selector_lock = createGlobalPropertyi("cust/t134/rsbn/rsbn_targetdistance_selector_lock")

-- rsbn_mode = createGlobalPropertyi("cust/t134/rsbn/rsbn_mode")
Cdr_i("rsbn_mode", "cust/t134/rsbn/rsbn_mode")

rsbn_azimut_angle = createGlobalPropertyf("cust/t134/rsbn/rsbn_azimut_angle")
-- rsbn_xtk = createGlobalPropertyf("cust/t134/rsbn/rsbn_xtk")
Cdref("rsbn_xtk", "cust/t134/rsbn/rsbn_xtk")
rsbn_orbit = createGlobalPropertyf("cust/t134/rsbn/rsbn_orbit")
rsbn_distance = createGlobalPropertyf("cust/t134/rsbn/rsbn_distance")

rsbn_distance_tape_1 = createGlobalPropertyi("cust/t134/rsbn/rsbn_distance_tape_1")
rsbn_distance_tape_2 = createGlobalPropertyi("cust/t134/rsbn/rsbn_distance_tape_2")
rsbn_distance_tape_3 = createGlobalPropertyi("cust/t134/rsbn/rsbn_distance_tape_3")
rsbn_distance_tape_4 = createGlobalPropertyi("cust/t134/rsbn/rsbn_distance_tape_4")

rsbn_targetdistance_tape_1 = createGlobalPropertyi("cust/t134/rsbn/rsbn_targetdistance_tape_1")
rsbn_targetdistance_tape_2 = createGlobalPropertyi("cust/t134/rsbn/rsbn_targetdistance_tape_2")
rsbn_targetdistance_tape_3 = createGlobalPropertyi("cust/t134/rsbn/rsbn_targetdistance_tape_3")
rsbn_targetdistance_tape_4 = createGlobalPropertyi("cust/t134/rsbn/rsbn_targetdistance_tape_4")

rsbn_srp_azimut = createGlobalPropertyf("cust/t134/rsbn/rsbn_srp_azimut")
rsbn_srp_orbit = createGlobalPropertyf("cust/t134/rsbn/rsbn_srp_orbit")

rsbn_lamp_red = createGlobalPropertyi("cust/t134/rsbn/rsbn_lamp_red")
rsbn_lamp_green = createGlobalPropertyi("cust/t134/rsbn/rsbn_lamp_green")
rsbn_kpp_lamp = createGlobalPropertyi("cust/t134/rsbn/rsbn_kpp_lamp")

rsbn_azimut_set = createGlobalPropertyf("cust/t134/rsbn/rsbn_azimut_set")
rsbn_zpu_set = createGlobalPropertyf("cust/t134/rsbn/rsbn_zpu_set")
rsbn_orbit_set = createGlobalPropertyf("cust/t134/rsbn/rsbn_orbit_set")
-- rsbn_targetdistance_set = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetangle_selector")
-- rsbn_targetangle_set = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetdistance_set")

rsbn_targetangle_set = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetangle_set")
rsbn_targetdistance_set = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetdistance_set")

rsbn_orbit_set_tape_1 = createGlobalPropertyf("cust/t134/rsbn/rsbn_orbit_set_tape_1")
rsbn_orbit_set_tape_2 = createGlobalPropertyf("cust/t134/rsbn/rsbn_orbit_set_tape_2")
rsbn_orbit_set_tape_3 = createGlobalPropertyf("cust/t134/rsbn/rsbn_orbit_set_tape_3")
rsbn_orbit_set_tape_4 = createGlobalPropertyf("cust/t134/rsbn/rsbn_orbit_set_tape_4")

rsbn_targetdistance_set_tape_1 = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetdistance_set_tape_1")
rsbn_targetdistance_set_tape_2 = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetdistance_set_tape_2")
rsbn_targetdistance_set_tape_3 = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetdistance_set_tape_3")
rsbn_targetdistance_set_tape_4 = createGlobalPropertyf("cust/t134/rsbn/rsbn_targetdistance_set_tape_4")

rsbn_dalnost = createGlobalPropertyi("cust/t134/rsbn/rsbn_dalnost")

Cdr_i("LBU_control", "cust/t134/rsbn/LBU_control")
Cdr_i("vih_v_spu_nav", "cust/t134/rsbn/vih_v_spu_nav")
Cdr_i("kppm_mode", "cust/t134/rsbn/kppm_mode")
Cdr_i("stabil_ga_main", "cust/t134/rsbn/stabil_ga_main")
Cdr_i("stabil_ga_reserv", "cust/t134/rsbn/stabil_ga_reserv")
dr_f("nav1_hdef_dot2", "sim/cockpit/radios/nav1_hdef_dot2")
dr_f("nav2_hdef_dot2", "sim/cockpit/radios/nav2_hdef_dot2")
dr_f("nav1_vdef_dot2", "sim/cockpit/radios/nav1_vdef_dot2")
dr_f("nav2_vdef_dot2", "sim/cockpit/radios/nav2_vdef_dot2")
Cdref("rsbn_vtk", "cust/t134/rsbn/rsbn_vtk")
Cdref("NKP_copilot", "cust/t134/rsbn/NKP_copilot")

------------- MyNL ---------------
defineProperty("sc_curse_angleMy", globalPropertyf("sim/custom/xap/An24_gauges/sc_ZK_curse_angleMy"))
Cdr_i("scale_angle", "cust/t134/test/scale_angle")
Cdr_i("timer_XFO", "cust/t134/test/timer_XFO")
-- ----------- MyNL ---------------
defineProperty("rsbn_channel_c", globalPropertyi("sim/custom/xap/An24_rsbn/channel"))
defineProperty("rsbn_channel_a", globalPropertyi("sim/custom/xap/An24_rsbn/channel1"))
defineProperty("rsbn_channel_b", globalPropertyi("sim/custom/xap/An24_rsbn/channel2"))
defineProperty("regim", globalPropertyi("sim/custom/xap/An24_rsbn/regim"))
defineProperty("azimut24", globalPropertyi("sim/custom/xap/An24_rsbn/azimut24"))
defineProperty("orbita", globalPropertyi("sim/custom/xap/An24_rsbn/orbita"))
defineProperty("zpu", globalPropertyi("sim/custom/xap/An24_rsbn/zpu"))
defineProperty("uceli", globalPropertyi("sim/custom/xap/An24_rsbn/uceli"))
defineProperty("dceli", globalPropertyi("sim/custom/xap/An24_rsbn/dceli"))

electro_flag = globalPropertyf("cust/t134/electro/electro_main_network_flag")

-- rsbn_channel_c = globalPropertyi("sim/custom/xap/An24_rsbn/channel")
-- rsbn_channel_a = globalPropertyi("sim/custom/xap/An24_rsbn/channel1")
-- rsbn_channel_b = globalPropertyi("sim/custom/xap/An24_rsbn/channel2")
-- regim = globalPropertyi("sim/custom/xap/An24_rsbn/regim")
-- azimut24 = globalPropertyi("sim/custom/xap/An24_rsbn/azimut24")
-- orbita = globalPropertyi("sim/custom/xap/An24_rsbn/orbita")
-- zpu = globalPropertyi("sim/custom/xap/An24_rsbn/zpu")
-- uceli = globalPropertyi("sim/custom/xap/An24_rsbn/uceli")
-- dceli = globalPropertyi("sim/custom/xap/An24_rsbn/dceli")
------------- MyNL END---------------

-- locals

local channel1 = 0
local channel2 = 0
local channel = 0
local orbit = 0
local azimut = 0
local azimut2 = 0
local lat1 = 0
local lon1 = 0
local lat2 = 0
local lon2 = 0
local lat3 = 0
local lon3 = 0
local elev = 0
local mode = 0
--0:off 1:azi.to 2:azi.from 3:orbi.left 4:orbi.right 5:zpu

local set_orbit = 0
local set_azimut = 0
local set_ZPU = 0
local set_targetangle = 0
local set_targetdist = 0
local XTK = 0
local SRP_azimut = 0
local SRP_orbit = 0
local range = 0

local red_lamp = 0
local green_lamp = 0
local power = 0
local power_sw = 0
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

sasl.createCommand("SCS/t134/commands/rsbn/azimut_up_fast", "Azimut selector up fast")
AzimutUpFast = findCommand("SCS/t134/commands/rsbn/azimut_up_fast")
function AzUpFast (phase)
	if 1 == phase and get(rsbn_azimut_selector_lock) == 1 then
		set(rsbn_azimut_set, get(rsbn_azimut_set) + 1) 
		set(rsbn_azimut_selector, get(rsbn_azimut_selector) + 1)
	end
	return 1
end
sasl.registerCommandHandler(AzimutUpFast, 1, AzUpFast)

sasl.createCommand("SCS/t134/commands/rsbn/azimut_dn_fast", "Azimut selector dn fast")
AzimutDnFast = findCommand("SCS/t134/commands/rsbn/azimut_dn_fast")
function AzDnFast (phase)
	if 1 == phase and get(rsbn_azimut_selector_lock) == 1 then
		set(rsbn_azimut_set, get(rsbn_azimut_set) - 1) 
		set(rsbn_azimut_selector, get(rsbn_azimut_selector) - 1)
	end
	return 1
end
sasl.registerCommandHandler(AzimutDnFast, 1, AzDnFast)

sasl.createCommand("SCS/t134/commands/rsbn/orbit_dn_fast", "Orbit selector dn fast")
OrbitDnFast = findCommand("SCS/t134/commands/rsbn/orbit_dn_fast")
function OrDnFast (phase)
	if 1 == phase and  get(rsbn_orbit_selector_lock) == 1 then
		set(rsbn_orbit_set,get(rsbn_orbit_set) - 500) 
		set(rsbn_orbit_selector, get(rsbn_orbit_selector) - 500)
	end
	return 1
end
sasl.registerCommandHandler(OrbitDnFast, 1, OrDnFast)

sasl.createCommand("SCS/t134/commands/rsbn/orbit_up_fast", "Orbit selector up fast")
OrbitUpFast = findCommand("SCS/t134/commands/rsbn/orbit_up_fast")
function OrUpFast (phase)
	if 1 == phase and get(rsbn_orbit_selector_lock) == 1 then
		set(rsbn_orbit_set,get(rsbn_orbit_set) + 500) 
		set(rsbn_orbit_selector, get(rsbn_orbit_selector) + 500)
	end
	return 1
end
sasl.registerCommandHandler(OrbitUpFast, 1, OrUpFast)


sasl.createCommand("SCS/t134/commands/rsbn/zpu_up_fast", "zpu selector up fast")
zpuUpFast = findCommand("SCS/t134/commands/rsbn/zpu_up_fast")
function ZpuUpFast (phase)
	if 1 == phase and get(rsbn_zpu_selector_lock) == 1 then
		set(rsbn_zpu_set, get(rsbn_zpu_set) + 1) 
		set(rsbn_zpu_selector, get(rsbn_zpu_selector) + 1)
	end
	return 1
end
sasl.registerCommandHandler(zpuUpFast, 1, ZpuUpFast)

sasl.createCommand("SCS/t134/commands/rsbn/zpu_dn_fast", "zpu selector dn fast")
zpuDnFast = findCommand("SCS/t134/commands/rsbn/zpu_dn_fast")
function ZpuDnFast (phase)
	if 1 == phase and get(rsbn_zpu_selector_lock) == 1 then
		set(rsbn_zpu_set, get(rsbn_zpu_set) - 1) 
		set(rsbn_zpu_selector, get(rsbn_zpu_selector) - 1)
	end
	return 1
end
sasl.registerCommandHandler(zpuDnFast, 1, ZpuDnFast)

sasl.createCommand("SCS/t134/commands/rsbn/targetangle_up_fast", "targetangle selector up fast")
targetangleUpFast = findCommand("SCS/t134/commands/rsbn/targetangle_up_fast")
function com_targetangleUpFast (phase)
	if 1 == phase and get(rsbn_targetangle_selector_lock) == 1 then
		set(rsbn_targetangle_set, get(rsbn_targetangle_set) + 1) 
		set(rsbn_targetangle_selector, get(rsbn_targetangle_selector) + 1)
	end
	return 1
end
sasl.registerCommandHandler(targetangleUpFast, 1, com_targetangleUpFast)

sasl.createCommand("SCS/t134/commands/rsbn/targetangle_dn_fast", "targetangle selector dn fast")
targetangleDnFast = findCommand("SCS/t134/commands/rsbn/targetangle_dn_fast")
function com_targetangleDnFast (phase)
	if 1 == phase and get(rsbn_targetangle_selector_lock) == 1 then
		set(rsbn_targetangle_set, get(rsbn_targetangle_set) - 1) 
		set(rsbn_targetangle_selector, get(rsbn_targetangle_selector) - 1)
	end
	return 1
end
sasl.registerCommandHandler(targetangleDnFast, 1, com_targetangleDnFast)

sasl.createCommand("SCS/t134/commands/rsbn/targetdistance_up_fast", "targetdistance selector up fast")
targetdistanceUpFast = findCommand("SCS/t134/commands/rsbn/targetdistance_up_fast")
function com_targetdistanceUpFast (phase)
	if 1 == phase and get(rsbn_targetdistance_selector_lock) == 1 then
		set(rsbn_targetdistance_set, get(rsbn_targetdistance_set) + 500) 
		set(rsbn_targetdistance_selector, get(rsbn_targetdistance_selector) + 500)
	end
	return 1
end
sasl.registerCommandHandler(targetdistanceUpFast, 1, com_targetdistanceUpFast)

sasl.createCommand("SCS/t134/commands/rsbn/targetdistance_dn_fast", "targetdistance selector dn fast")
targetdistanceDnFast = findCommand("SCS/t134/commands/rsbn/targetdistance_dn_fast")
function com_targetdistanceDnFast (phase)
	if 1 == phase and get(rsbn_targetdistance_selector_lock) == 1 then
		set(rsbn_targetdistance_set, get(rsbn_targetdistance_set) - 500) 
		set(rsbn_targetdistance_selector, get(rsbn_targetdistance_selector) - 500)
	end
	return 1
end
sasl.registerCommandHandler(targetdistanceDnFast, 1, com_targetdistanceDnFast)

-- commands 

sasl.createCommand("SCS/t134/commands/rsbn/channel_1_up", "RSBN channel selector 1 up")
Channel_1_up = findCommand("SCS/t134/commands/rsbn/channel_1_up")
function Chan_1_up (phase)
	if phase == SASL_COMMAND_BEGIN then
		set(rsbn_channel_selector_1,get(rsbn_channel_selector_1) + 10) 
	end
end
sasl.registerCommandHandler(Channel_1_up, 1, Chan_1_up)

sasl.createCommand("SCS/t134/commands/rsbn/channel_1_dn", "RSBN channel selector 1 dn")
Channel_1_dn = findCommand("SCS/t134/commands/rsbn/channel_1_dn")
function Chan_1_dn (phase)
	if phase == SASL_COMMAND_BEGIN then
		set(rsbn_channel_selector_1,get(rsbn_channel_selector_1) - 10) 
	end
end
sasl.registerCommandHandler(Channel_1_dn, 1, Chan_1_dn)

sasl.createCommand("SCS/t134/commands/rsbn/channel_2_up", "RSBN channel selector 2 up")
Channel_2_up = findCommand("SCS/t134/commands/rsbn/channel_2_up")
function Chan_2_up (phase)
	if phase == SASL_COMMAND_BEGIN then
		set(rsbn_channel_selector_2,get(rsbn_channel_selector_2) + 1) 
	end
end
sasl.registerCommandHandler(Channel_2_up, 1, Chan_2_up)

sasl.createCommand("SCS/t134/commands/rsbn/channel_2_dn", "RSBN channel selector 2 dn")
Channel_2_dn = findCommand("SCS/t134/commands/rsbn/channel_2_dn")
function Chan_2_dn (phase)
	if phase == SASL_COMMAND_BEGIN then
		set(rsbn_channel_selector_2,get(rsbn_channel_selector_2) - 1) 
	end
end
sasl.registerCommandHandler(Channel_2_dn, 1, Chan_2_dn)

sasl.createCommand("SCS/t134/commands/rsbn/azimut_up", "Azimut selector up")
AzimutUp = findCommand("SCS/t134/commands/rsbn/azimut_up")
function AzUp (phase)
	if 1 == phase and get(rsbn_azimut_selector_lock) == 1 then
		set(rsbn_azimut_set, get(rsbn_azimut_set) + 0.1) 
		set(rsbn_azimut_selector, get(rsbn_azimut_selector) + 0.1)
	end
	return 1
end
sasl.registerCommandHandler(AzimutUp, 1, AzUp)

sasl.createCommand("SCS/t134/commands/rsbn/azimut_dn", "Azimut selector dn")
AzimutDn = findCommand("SCS/t134/commands/rsbn/azimut_dn")
function AzDn (phase)
	if 1 == phase and get(rsbn_azimut_selector_lock) == 1 then
		set(rsbn_azimut_set, get(rsbn_azimut_set) - 0.1) 
		set(rsbn_azimut_selector, get(rsbn_azimut_selector) - 0.1)
	end
	return 1
end
sasl.registerCommandHandler(AzimutDn, 1, AzDn)

sasl.createCommand("SCS/t134/commands/rsbn/orbit_dn", "Orbit selector dn")
OrbitDn = findCommand("SCS/t134/commands/rsbn/orbit_dn")
function OrDn (phase)
	if 1 == phase and  get(rsbn_orbit_selector_lock) == 1 then
		set(rsbn_orbit_set,get(rsbn_orbit_set) - 50) 
		set(rsbn_orbit_selector, get(rsbn_orbit_selector) - 50)
	end
	return 1
end
sasl.registerCommandHandler(OrbitDn, 1, OrDn)

sasl.createCommand("SCS/t134/commands/rsbn/orbit_up", "Orbit selector up")
OrbitUp = findCommand("SCS/t134/commands/rsbn/orbit_up")
function OrUp (phase)
	if 1 == phase and get(rsbn_orbit_selector_lock) == 1 then
		set(rsbn_orbit_set,get(rsbn_orbit_set) + 50) 
		set(rsbn_orbit_selector, get(rsbn_orbit_selector) + 50)
	end
	return 1
end
sasl.registerCommandHandler(OrbitUp, 1, OrUp)


sasl.createCommand("SCS/t134/commands/rsbn/zpu_up", "zpu selector up")
zpuUp = findCommand("SCS/t134/commands/rsbn/zpu_up")
function ZpuUp (phase)
	if 1 == phase and get(rsbn_zpu_selector_lock) == 1 then
		set(rsbn_zpu_set, get(rsbn_zpu_set) + 0.1) 
		set(rsbn_zpu_selector, get(rsbn_zpu_selector) + 0.1)
	end
	return 1
end
sasl.registerCommandHandler(zpuUp, 1, ZpuUp)

sasl.createCommand("SCS/t134/commands/rsbn/zpu_dn", "zpu selector dn")
zpuDn = findCommand("SCS/t134/commands/rsbn/zpu_dn")
function ZpuDn (phase)
	if 1 == phase and get(rsbn_zpu_selector_lock) == 1 then
		set(rsbn_zpu_set, get(rsbn_zpu_set) - 0.1) 
		set(rsbn_zpu_selector, get(rsbn_zpu_selector) - 0.1)
	end
	return 1
end
sasl.registerCommandHandler(zpuDn, 1, ZpuDn)

sasl.createCommand("SCS/t134/commands/rsbn/targetangle_up", "targetangle selector up")
targetangleUp = findCommand("SCS/t134/commands/rsbn/targetangle_up")
function com_targetangleUp (phase)
	if 1 == phase and get(rsbn_targetangle_selector_lock) == 1 then
		set(rsbn_targetangle_set, get(rsbn_targetangle_set) + 0.1) 
		set(rsbn_targetangle_selector, get(rsbn_targetangle_selector) + 0.1)
	end
	return 1
end
sasl.registerCommandHandler(targetangleUp, 1, com_targetangleUp)

sasl.createCommand("SCS/t134/commands/rsbn/targetangle_dn", "targetangle selector dn")
targetangleDn = findCommand("SCS/t134/commands/rsbn/targetangle_dn")
function com_targetangleDn (phase)
	if 1 == phase and get(rsbn_targetangle_selector_lock) == 1 then
		set(rsbn_targetangle_set, get(rsbn_targetangle_set) - 0.1) 
		set(rsbn_targetangle_selector, get(rsbn_targetangle_selector) - 0.1)
	end
	return 1
end
sasl.registerCommandHandler(targetangleDn, 1, com_targetangleDn)

sasl.createCommand("SCS/t134/commands/rsbn/targetdistance_up", "targetdistance selector up")
targetdistanceUp = findCommand("SCS/t134/commands/rsbn/targetdistance_up")
function com_targetdistanceUp (phase)
	if 1 == phase and get(rsbn_targetdistance_selector_lock) == 1 then
		set(rsbn_targetdistance_set, get(rsbn_targetdistance_set) + 50) 
		set(rsbn_targetdistance_selector, get(rsbn_targetdistance_selector) + 50)
	end
	return 1
end
sasl.registerCommandHandler(targetdistanceUp, 1, com_targetdistanceUp)

sasl.createCommand("SCS/t134/commands/rsbn/targetdistance_dn", "targetdistance selector dn")
targetdistanceDn = findCommand("SCS/t134/commands/rsbn/targetdistance_dn")
function com_targetdistanceDn (phase)
	if 1 == phase and get(rsbn_targetdistance_selector_lock) == 1 then
		set(rsbn_targetdistance_set, get(rsbn_targetdistance_set) - 50) 
		set(rsbn_targetdistance_selector, get(rsbn_targetdistance_selector) - 50)
	end
	return 1
end
sasl.registerCommandHandler(targetdistanceDn, 1, com_targetdistanceDn)

testTimerID = sasl.createTimer ()
sasl.startTimer (testTimerID)

function onModuleInit()

-- set(timer_XFO, 1)

-- if getElapsedSeconds(testTimerID) > 2 and get(timer_XFO) == 1 then
-- stopTimer(testTimerID)
-- set(timer_XFO, 2)
-- resetTimer(testTimerID)
-- end

end

function update ()

set(rsbn_mode, get(rsbn_mode_selector))

dg_first_second = findCommand("SCS/t134/commands/dg_first_second")

set(timer_XFO, 2)

-- --------------- MyNL ---------------
		   		   
		   if get(timer_XFO) == 2 and get(sc_curse_angleMy) > 0 then
           set(scale_angle, get(sc_curse_angleMy))
		   set(sc_curse_angleMy, 0)
		   set(kppm_course, 360 - get(scale_angle))
		   set(map_angle, 360 - get(scale_angle))
		   set(nas_c_coord, 0)
		   commandOnce(dg_first_second)
		   end
		  

-- ------------------ch1
if get(timer_XFO) == 2 and get(rsbn_channel_a) >= 0 then
set(rsbn_channel_selector_1, get(rsbn_channel_a))
set(rsbn_channel_a,-1)
end
if get(timer_XFO) == 2 and get(rsbn_channel_selector_1) < 0 then
set(rsbn_channel_selector_1 ,0)
elseif get(rsbn_channel_selector_1) > 40 then
set(rsbn_channel_selector_1, 40)
end

-- ------------------ch2
if get(timer_XFO) == 2 and get(rsbn_channel_b) >= 0 then
set(rsbn_channel_selector_2, get(rsbn_channel_b))
set(rsbn_channel_b,-1)
end
if get(timer_XFO) == 2 and get(rsbn_channel_selector_2) < 0 then
set(rsbn_channel_selector_2, 0)
elseif get(timer_XFO) == 2 and get(rsbn_channel_selector_2) > 9 then
set(rsbn_channel_selector_2, 9)
end

shannel = get(rsbn_channel_selector_1) + get(rsbn_channel_selector_2)
set(rsbn_channel_c, shannel)

-- --------------------mode
if get(timer_XFO) == 2 and get(regim) > 0 then 
set(rsbn_mode, get(regim))
set(rsbn_mode_selector, get(regim))
set(regim,0)
end
if get(timer_XFO) == 2 and get(rsbn_mode) < 0 then
set(rsbn_mode, 0)
set(rsbn_mode_selector, 0)
elseif get(timer_XFO) == 2 and get(rsbn_mode) > 5 then
set(rsbn_mode, 5)
set(rsbn_mode_selector, 5)
end

-- -------------------orbita
if get(timer_XFO) == 2 and get(orbita) >= 0 then
set(rsbn_orbit_set, get(orbita))
-- set(rsbn_orbit_selector, get(orbita))
set(orbita,-1)
end
if get(timer_XFO) == 2 and get(rsbn_orbit_set) < 0 then
set(rsbn_orbit_set, 0)
-- set(rsbn_orbit_selector, 0)
end

-- -------------------targetdist
if get(timer_XFO) == 2 and get(dceli) >= 0 then
set(rsbn_targetdistance_set, get(dceli))
set(dceli,-1)
end
if get(timer_XFO) == 2 and get(rsbn_targetdistance_set) < 0 then
set(rsbn_targetdistance_set, 0)
end

-- --------------------- azimut
if get(timer_XFO) == 2 and get(azimut24) >= 0 then
set(rsbn_azimut_set, get(azimut24))
set(azimut24,-1)
end
if get(timer_XFO) == 2 and get(rsbn_azimut_set) > 360 then
set(rsbn_azimut_set, get(rsbn_azimut_set) - 360)
elseif get(timer_XFO) == 2 and get(rsbn_azimut_set) < 0 then
set(rsbn_azimut_set, get(rsbn_azimut_set) + 360)
end

-- ----------------------zpu
if get(timer_XFO) == 2 and get(zpu) >= 0 then
set(rsbn_zpu_set, get(zpu))
-- set(map_angle, get(zpu))
set(zpu,-1)
end
if get(timer_XFO) == 2 and get(rsbn_zpu_set) > 360 then
set(rsbn_zpu_set, get(rsbn_zpu_set) - 360)
elseif get(timer_XFO) == 2 and get(rsbn_zpu_set) < 0 then
set(rsbn_zpu_set, get(rsbn_zpu_set) + 360)
end

-- ------------------targetAngle
if get(timer_XFO) == 2 and get(uceli) >= 0 then
set(rsbn_targetangle_set, get(uceli))
set(uceli,-1)
end
if get(timer_XFO) == 2 and get(rsbn_targetangle_set) > 360 then
set(rsbn_targetangle_set, get(rsbn_targetangle_set) - 360)
elseif get(timer_XFO) == 2 and get(rsbn_targetangle_set) < 0 then
set(rsbn_targetangle_set, get(rsbn_targetangle_set) + 360)
end
-- --------------- MyNL END ---------------

if get(rsbn_receive) == 1 then
set(rsbn_dalnost, 1)
else set(rsbn_dalnost, 0)
end


-- set(rsbn_mode, rsbn_mode_selector)


-- channel selection 
if get(rsbn_channel_selector_1) > 40 then
	set(rsbn_channel_selector_1, 40)
end

if get(rsbn_channel_selector_1) < 0 then
	set(rsbn_channel_selector_1, 0)
end

if get(rsbn_channel_selector_2) > 9 then
	set(rsbn_channel_selector_2, 9)
end

if get(rsbn_channel_selector_2) < 0 then
	set(rsbn_channel_selector_2, 0)
end

local channel1 = get(rsbn_channel_selector_1)
local channel2 = get(rsbn_channel_selector_2)


--set(channel, channel1 + channel2)

channel = channel1 + channel2

set(rsbn_channel, channel)

if get(rsbn_mode_selector) < 0 then
	set(rsbn_mode_selector, 0)
end

if get(rsbn_mode_selector) > 5 then
	set(rsbn_mode_selector, 5)
end


-- if get(rsbn_targetangle_selector) < 0 then
	-- set(rsbn_targetangle_selector, 0)
-- end

if get(rsbn_targetdistance_selector) < 0 then
	set(rsbn_targetdistance_selector, 0)
end


local set_azim = get(rsbn_azimut_set)
if get(set_azimut) > 360 then
	set(rsbn_azimut_selector, set_azim - 360)
elseif get(set_azimut) < 0 then
	set(rsbn_azimut_selector, set_azim + 360)
end

-- az_set = get(rsbn_azimut_selector)
-- set(rsbn_azimut_set, az_set )
-- local set_azimut = get(rsbn_azimut_set)
-- if get(set_azimut) > 360 then
	-- set(rsbn_azimut_selector, set_azimut - 360)
-- elseif get(set_azimut) < 0 then
	-- set(rsbn_azimut_selector, set_azimut + 360)
-- end

local set_ZPU = get(rsbn_zpu_set)
if get(set_ZPU) > 360 then
	set(rsbn_zpu_selector, set_ZPU - 360)
elseif get(set_ZPU) < 0 then
	set(rsbn_zpu_selector, set_ZPU + 360)
end


local set_targetangle = get(rsbn_targetangle_set)
if get(set_targetangle) > 360 then
	set(rsbn_targetangle_selector, set_targetangle - 360)
elseif get(set_targetangle) < 0 then
	set(rsbn_targetangle_selector, set_targetangle + 360)
end

local dis = get(rsbn_distance)
set(rsbn_distance_tape_1, math.floor(dis/100)%10)
set(rsbn_distance_tape_2, math.floor(dis/10)%10)
set(rsbn_distance_tape_3, math.floor(dis/1)%10)
set(rsbn_distance_tape_4, math.floor(dis)%1000)
local orbi_set = get(rsbn_orbit_set)
set(rsbn_orbit_set_tape_1, math.floor(orbi_set/100000)%10)
set(rsbn_orbit_set_tape_2, math.floor(orbi_set/10000)%10)
set(rsbn_orbit_set_tape_3, math.floor(orbi_set/1000)%10)
set(rsbn_orbit_set_tape_4, math.floor(orbi_set/100)%10)
local targetdistanc_set = get(rsbn_targetdistance_set)
set(rsbn_targetdistance_set_tape_1, math.floor(targetdistanc_set/100000)%10)
set(rsbn_targetdistance_set_tape_2, math.floor(targetdistanc_set/10000)%10)
set(rsbn_targetdistance_set_tape_3, math.floor(targetdistanc_set/1000)%10)
set(rsbn_targetdistance_set_tape_4, math.floor(targetdistanc_set/100)%10)

mode = get(rsbn_mode)
set_azimut = get(rsbn_azimut_set)
set_orbit = get(rsbn_orbit_set)
set_ZPU = get(rsbn_zpu_set)
set_targetangle = get(rsbn_targetangle_set)
set_targetdist = get(rsbn_targetdistance_set)


	if power == 1 and get(rsbn_receive) == 1 then v1 = azimut + (math.random() - 0.49999) * 2 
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

	local delta3 = set_azimut - last_angle3
    if delta3 > 180 then delta3 = delta3 - 360
    elseif delta3 < -180 then delta3 = delta3 + 360 end
    angle3 = angle3 + 15 * delta3 * passed
    if angle3 > 180 then angle3 = angle3 - 360
    elseif angle3 < -180 then angle3 = angle3 + 360 end	

		local delta4 = set_ZPU - last_angle4
    if delta4 > 180 then delta4 = delta4 - 360
    elseif delta4 < -180 then delta4 = delta4 + 360 end
    angle4 = angle4 + 15 * delta4 * passed
    if angle4 > 180 then angle4 = angle4 - 360
    elseif angle4 < -180 then angle4 = angle4 + 360 end	

		local delta5 = set_targetangle - last_angle5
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
	local power27 = get(bus_DC_27_volt) > 21
	if power27 and get(bus_AC_115_volt) > 110 and get(rsbn_azs_nav) == 1 then
		power = 1
	else 
		power = 0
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
-- if XTK < 5 and  XTK > -5 then
-- XTK = XTK * 0.47
-- elseif XTK > 5 and XTK < 10 then
-- XTK = XTK * 0.03 + 2.2
-- elseif XTK < -5 and XTK > -10 then
-- XTK = XTK * 0.03 - 2.2
-- elseif XTK > 10 then
-- XTK = 2.5
-- else
-- XTK = -2.5
-- end

set(rsbn_flag, 1)

set(rsbn_deflection, XTK)
set(rsbn_distance, orbit/1000)

set(rsbn_lamp_green, green_lamp)
set(rsbn_lamp_red, red_lamp)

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

local coursersbn = 0
local rsbn_flag_vis = 0

if get(rsbn_flag) == 0 then rsbn_flag_vis = 1 end

if rsbn_flag_vis == 0 then coursersbn = -get(rsbn_deflection) end

if get(rsbn_mode_selector) ~= 0 then
set(rsbn_xtk, coursersbn)
-- set(rsbn_xtk, XTK)
set(rsbn_vtk, 0)
end

if get(rsbn_xtk) > 2.5 then
set(rsbn_xtk, 2.5)
end

if get(rsbn_xtk) < -2.5 then
set(rsbn_xtk, -2.5)
end

set(rsbn_azimut_angle, azimut)

if get(LBU_control) == 1 then

if get(rsbn_receive) == 0 then
set(lbu_coord_counter, 0)
set(map_angle, 360 - get(scale_angle))
else set(lbu_coord_counter, -coursersbn)
set(map_angle, 360 - get(scale_angle))
end

end

if get(rsbn_mode_selector) == 0 and get(kppm_mode) == 0 then
set(rsbn_xtk, get(nav1_hdef_dot2))
set(rsbn_vtk, get(nav1_vdef_dot2))
elseif get(rsbn_mode_selector) == 0 and get(kppm_mode) == 1 then
set(rsbn_xtk, get(nav2_hdef_dot2))
set(rsbn_vtk, get(nav2_vdef_dot2))
end

if get(NKP_copilot) == 1 then
set(vert_needle_copilot, get(rsbn_xtk))
set(literal_needle_copilot, 0)
end



	

end






--[[components = {
	needle {
		position = {636, 135, 150, 150},
		image = get(detailed),
		angle = function()
		return (angle3 - math.floor(angle3 / 10) * 10) * -36
		end
	},
	needle {
		position = {454, 554, 150, 150},
		image = get(detailed),
		angle = function()
		return (angle4 - math.floor(angle4 / 10) * 10) * -36
		end
	},
	needle {
		position = {647, 554, 150, 150},
		image = get(detailed),
		angle = function()
		return (angle5 - math.floor(angle5 / 10) * 10) * -36
		end
	},	
	texture {
		position = {0, 0, 1024, 724},
		image = get(bg),
		visible = true
	},

	--change channel
	needle {
		position = {133, 225, 82, 82},
		image = get(rotary),
		angle = function()
		return channel1 * 4.5 - 90
		end
	},
	clickable {
		position = {131, 225, 41, 82 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(plastic_sound, 0) 
		channel1 = channel1 - 10
		return true
		end 
	},	
	
	clickable {
		position = {176, 225, 41, 82 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(plastic_sound, 0) 
		channel1 = channel1 + 10
		return true
		end  
	},	
	needle {
		position = {133, 108, 82, 82},
		image = get(rotary),
		angle = function()
		return channel2 * 30 - 60
		end
	},
	clickable {
		position = {131, 108, 41, 82 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(plastic_sound, 0) 
		channel2 = channel2 - 1
		return true
		end 
	},	
	
	clickable {
		position = {176, 108, 41, 82 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(plastic_sound, 0) 
		channel2 = channel2 + 1
		return true
		end  
	},	
	needle {
		position = {347, 113, 164, 164},
		image = get(rotary),
		angle = function()
		if mode < 5 then return mode * 180 / 7 - 90
		else return 45 end
		end
	},
	clickable {
		position = {345, 146, 82, 164 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(plastic_sound, 0) 
		mode = mode - 1
		return true
		end 
	},	
	
	clickable {
		position = {431, 146, 82, 164 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(plastic_sound, 0) 
		mode = mode + 1
		return true
		end  
	},	
--power on	
	switch {
		position = { 380, 20, 25, 100},
		state = function()
		return power_sw ~= 0
		end,
		btnOn = get(tmb_up),
		btnOff = get(tmb_dn),
		onMouseClick = function()
		playSample(switch_sound, 0)		
		if power_sw ~= 0 then
		power_sw = 0
		else

		power_sw = 1
		end
		return true;
		end
	},
	--set azimuth
	clickable {
		position = {661, 100, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0) 
		set_azimut = set_azimut - 10
		return true
		end 
	},	
	
	clickable {
		position = {737, 100, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_azimut = set_azimut + 10
		return true
		end  
	},	
	clickable {
		position = {687, 100, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_azimut = set_azimut - 1
		return true
		end 
	},	
	
	clickable {
		position = {711, 100, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_azimut = set_azimut + 1
		return true
		end  
	},
	clickable {
		position = {687, 70, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_azimut = set_azimut - 0.1
		return true
		end 
	},	
	
	clickable {
		position = {711, 70, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_azimut = set_azimut + 0.1
		return true
		end  
	},	
	needle {
		position = {664, 167, 93, 93},
		image = get(needle2),
		angle = function()
		return set_azimut
		end
	},
	--set orbit
	clickable {
		position = {888, 100, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_orbit = set_orbit - 500
		return true
		end 
	},	
	
	clickable {
		position = {912, 100, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_orbit = set_orbit + 500
		return true
		end  
	},
	digitstape {
		position = { 841, 178, 140, 35},
		image = digitsImage;
		digits = 4;
		allowNonRound = false;
		showLeadingZeros = true;
		fractional = 1;
		showSign = false;
		value = function()
		return set_orbit / 1000
		end;
		visible = true
	},	
	texture { 
		position = { 837, 177, 148, 37 },
		image = get(glass_cap)
	},
	--red lamps
	textureLit {
		image = get(red_led),
		position = {825, 256, 32, 32},
		visible = function()
		return (get(rsbn_receive) == 0 or get(rsbn_receive) == -1) and power == 1
		end,
	},
	textureLit {
		image = get(red_led),
		position = {958, 256, 32, 32},
		visible = function()
		return (get(rsbn_receive) == 0 or get(rsbn_receive) == -1) and power == 1
		end,
	},
	--set ZPU
	clickable {
		position = {470, 517, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_ZPU = set_ZPU - 10
		return true
		end 
	},	
	
	clickable {
		position = {556, 517, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_ZPU = set_ZPU + 10
		return true
		end  
	},	
	clickable {
		position = {504, 517, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_ZPU = set_ZPU - 1
		return true
		end 
	},	
	
	clickable {
		position = {528, 517, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_ZPU = set_ZPU + 1
		return true
		end  
	},	
	clickable {
		position = {504, 487, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_ZPU = set_ZPU - 0.1
		return true
		end 
	},	
	
	clickable {
		position = {528, 487, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_ZPU = set_ZPU + 0.1
		return true
		end  
	},	
	needle {
		position = {482, 586, 93, 93},
		image = get(needle2),
		angle = function()
		return set_ZPU
		end
	},
	--set target angle
	clickable {
		position = {696, 517, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_targetangle = set_targetangle - 1
		return true
		end 
	},	
	
	clickable {
		position = {720, 517, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_targetangle = set_targetangle + 1
		return true
		end  
	},	
	clickable {
		position = {696, 487, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_targetangle = set_targetangle - 0.1
		return true
		end 
	},	
	
	clickable {
		position = {720, 487, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_targetangle = set_targetangle + 0.1
		return true
		end  
	},	
	clickable {
		position = {670, 517, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_targetangle = set_targetangle - 10
		return true
		end 
	},	
	
	clickable {
		position = {746, 517, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_targetangle = set_targetangle + 10
		return true
		end  
	},	
	needle {
		position = {675, 586, 93, 93},
		image = get(needle2),
		angle = function()
		return set_targetangle
		end
	},
	--set target distance
	clickable {
		position = {883, 517, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateleft.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_targetdist = set_targetdist - 500
		return true
		end 
	},	
	
	clickable {
		position = {907, 517, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("rotateright.png")
		},  

		onMouseClick = function()
		playSample(rot_click, 0)
		set_targetdist = set_targetdist + 500
		return true
		end  
	},	
	digitstape {
		position = { 837, 620, 140, 35},
		image = digitsImage;
		digits = 4;
		allowNonRound = false;
		showLeadingZeros = true;
		fractional = 1;
		showSign = false;
		value = function()
		return set_targetdist / 1000
		end;
		visible = true
	},	
	texture { 
		position = { 833, 619, 148, 37 },
		image = get(glass_cap)
	},
	--PPDA
	digitstape {
		position = { 166, 624, 61, 17},
		image = digitsImage;
		digits = 4;
		allowNonRound = false;
		showLeadingZeros = true;
		fractional = 1;
		showSign = false;
		value = function()
		return orbit / 1000
		end;
		visible = true
	},	
	needle {
		position = { 112, 509, 169, 169 },
		image = get(needle2),
		angle = function() 
		return angle1
		end,
		visible = true
	}, 
	needle {
		position = { 129, 527, 135, 135 },
		image = get(needle1),
		angle = function() 
		return angle2
		end,
		visible = true
	}, 
	textureLit {
		image = get(green_led),
		position = {82, 412, 32, 32},
		visible = function()
		return green_lamp == 1 and power == 1
		end,
	},
	textureLit {
		image = get(red_led),
		position = {278, 412, 32, 32},
		visible = function()
		return red_lamp == 1 and power == 1
		end,
	},
	-- clickable area for closing main menu
	clickable {
		position = { size[1]-20, size[2]-20, 20, 20 },
		
		cursor = { 
			x = 16, 
			y = 32,  
			width = 16, 
			height = 16, 
			shape = loadImage("clickable.png")
		},  
		
		onMouseClick = function()
		set(rsbn_subpanel, 0 )
		return true
		end
	},
}]]
