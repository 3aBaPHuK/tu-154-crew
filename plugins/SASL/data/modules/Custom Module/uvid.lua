--[[size={800,100} 

local MS = loadFont('MS.fnt')
--local Arial_Round_40 = loadFont('Arial_Round_40.fnt')

dr_f("qnh", "sim/cockpit2/gauges/actuators/barometer_setting_in_hg_pilot")
Cdref("atm_prs", "sim/t134/instruments/atm_prs")
Cdref("x_", "sim/t134/instruments/x")
Cdref("pressure_num_1_", "sim/t134/instruments/pressure_num_1")
Cdref("pressure_num_2_", "sim/t134/instruments/pressure_num_2")

dr_f("altitude_ft_pilot", "sim/cockpit2/gauges/indicators/altitude_ft_pilot")

defineProperty("digitsImage", loadImage("white_digit_strip.png", 0, 0, 14, 196))
defineProperty("digitsImageZeros", loadImage("white_digit_zeros_strip.png", 0, 0, 16, 196))
defineProperty("digitsImageScl", loadImage("white_digit_strip_SCL.png", 0, 0, 14, 196))

function draw()
set(atm_prs, get(qnh) * 25.4)
local x, y = math.modf(get(atm_prs) / 100)
local z, s = math.modf(y * 10)
local r, f = math.modf(s * 10)

	--drawText(MS, 0,0, string.format("%.4d", get(qnh)*033.8639), 0.8,0.7,0.6, 1) -- 1013 mbar
	--drawText(MS, 370,0, string.format("%.2f", get(qnh)), 0.8,0.7,0.6, 1) -- 29.92 inhg
	drawText(MS, 0,0, string.format("%.d", x), 1,1,1, 1) -- 760 mmrtst 
	drawText(MS, 57,0, string.format("%.d", z), 1,1,1, 1) -- 760 mmrtst
	drawText(MS, 135,0, string.format("%.d", r), 1,1,1, 1) -- 760 mmrtst
	--drawText(MS, 210,0, string.format("%.3d", get(atm_prs)), 1,1,1, 1) -- 760 mmrtst
end

function update()
		set(atm_prs, get(qnh) * 25.4)
		--local a = math.modf (get(atm_prs))
	local x, y = math.modf (get(atm_prs))
	local pressure_num_1, z = math.modf (x / 10)
	local pressure_num_2 = z * 10

	local alt = get(altitude_ft_pilot) * 0.3048  -- in meters

	--del!!!
	set(x_, alt)
	set(pressure_num_1_, pressure_num_1)
	set(pressure_num_2_, pressure_num_2)

	components = {
		-- pressure in millimeters
		digitstape {
        	position = { 0, 3, 115, 85}; --70, 30,  60, 22
        	image = digitsImage;
        	digits = 2;
        	value = function() 
            	return pressure_num_1; 
        	end;
    	};

    	digitstape {
        	position = { 111, 0, 55, 87}; --70, 30,  60, 22
        	image = digitsImageScl;
        	digits = 1;
        	value = function() 
            	return pressure_num_2; 
        	end;
    	};

    	-- altitude in digits in tens of meters
		digitstape {
        position = { 0, 210, 215, 124};
        image = digitsImage;
        digits = 4;
		allowNonRound = false;
		showLeadingZeros = true;
		showSign = false;
        value = function() 
            return alt
        end;
    }; 

}
end--]]