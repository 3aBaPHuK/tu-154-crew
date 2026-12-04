-- default datarefs

instrument_light_1 = globalPropertyfae("sim/cockpit2/switches/instrument_brightness_ratio", 1)

-- custom datarefs
ap_light = createGlobalPropertyf("cust/134/light/ap_light")
flood_1 =  createGlobalPropertyf("cust/134/light/flood_1")
flood_2 =  createGlobalPropertyf("cust/134/light/flood_2")
flood_3 =  createGlobalPropertyf("cust/134/light/flood_3")
flood_4 =  createGlobalPropertyf("cust/134/light/flood_4")
kvs_light = createGlobalPropertyf("cust/134/light/kvs_light")
center_light = createGlobalPropertyf("cust/134/light/center_light")
fo_light = createGlobalPropertyf("cust/134/light/fo_light")
overhead_light_1 = createGlobalPropertyf("cust/134/light/overhead_light_1")
overhead_light_2 = createGlobalPropertyf("cust/134/light/overhead_light_2")
red_light = createGlobalPropertyf("cust/134/light/red_light")
left_light = createGlobalPropertyf("cust/134/light/left_light")
right_light = createGlobalPropertyf("cust/134/light/right_light")
navigator_light = createGlobalPropertyf("cust/134/light/navigator_light")

function update ()

--	if get(ap_light, 1) then
--		set(get(instrument_light_1),0.2)
--	else
--		set(instrument_light_1, 0)
--	end
end
