size={900,85}

dr_f("groundspeed", "sim/flightmodel2/position/groundspeed")
dr_f("heading_electric_deg_mag_pilot", "sim/cockpit2/gauges/indicators/heading_electric_deg_mag_pilot")
dr_f("wind_heading_deg_mag", "sim/cockpit2/gauges/indicators/wind_heading_deg_mag")
dr_f("wind_speed_kts", "sim/cockpit2/gauges/indicators/wind_speed_kts")
dr_f("true_airspeed_kts_pilot", "sim/cockpit2/gauges/indicators/true_airspeed_kts_pilot")
Cdref("trk_error", "cust/t134/instruments/trk_error")
Cdr_i("diss_pwr", "cust/t134/instruments/diss_pwr")
Cdr_i("diss_memory_mode_lmp", "cust/t134/instruments/diss_memory_mode_lmp")
Cdr_i("wind_dict_pos", "cust/t134/instruments/wind_dict_pos")
Cdr_i("wind_dict_neg", "cust/t134/instruments/wind_dict_neg")
Cdr_i("diss_state_flag", "cust/t134/instruments/diss_state_flag")
Cdref("grspd", "cust/t134/instruments/grspd")
Cdr_i("work_control_sw", "cust/t134/instruments/work_control_sw")
Cdr_i("land_sea_sw", "cust/t134/instruments/land_sea_sw")
Cdref("grspd_1", "cust/t134/instruments/grspd_1")
Cdref("grspd_10", "cust/t134/instruments/grspd_10")
Cdref("grspd_100", "cust/t134/instruments/grspd_100")
Cdref("grspd_1000", "cust/t134/instruments/grspd_1000")

--Cdr_f("ground_speed", "cust/t134/instruments/ground_speed")

--addSearchPath(componentDirectory.. "/fonts/")
tahoma = sasl.gl.loadFont ("fonts/tahoma.ttf") 
digit_h = sasl.gl.loadFont ( "fonts/digital_heavy.ttf" )

sasl.gl.setFontBckMode ( digit_h, TEXT_BCK_STANDARD )
sasl.gl.setFontBckColor ( digit_h , {0.01,0.05,0.48, 1} )
                              --    left  top right bottom
sasl.gl.setFontBckPadding ( digit_h, 10 , 4 , 10  , 4 )
sasl.gl.setFontGlyphSpacingFactor ( digit_h, 1.5)

sasl.gl.setFontBckMode ( tahoma, TEXT_BCK_STANDARD )
sasl.gl.setFontBckColor ( tahoma , {0.01,0.05,0.48, 1} )
                              --    left  top right bottom
sasl.gl.setFontBckPadding ( tahoma, 4 , -40 , 4  , 4)

local ground_speed = 0 
local gr_spd = 0
local wind_angle = 0
local nav_wind = 0
local trk_err = 0
local trk_err_nun_flag = 0
local tmp_err = 0
local trk_err_sub_ = 0
local trk_err_int = 0

function update()

	local gspd = get(grspd)
	set(grspd_1000, math.floor(gspd/1000)%1)
	set(grspd_100, math.floor(gspd/100)%10)
	set(grspd_10, math.floor(gspd/10)%100)
	set(grspd_1, math.floor(gspd/1)%1000)

	if get(diss_pwr) == 1 and get(emergency_115_state) == 1 then
		
		if get(work_control_sw) == 0 then
			gr_spd = get(groundspeed) * 3.6
			ground_speed, er = math.modf(gr_spd)
			set(grspd, gr_spd)
		else
			if ground_speed < 692 then
				ground_speed = ground_speed + 1
			elseif ground_speed > 692 then
				ground_speed = ground_speed - 1
			else
				ground_speed = 692
			end
		end

		if get(wind_heading_deg_mag) >= 180 then
			nav_wind = get(wind_heading_deg_mag) - 180
		else nav_wind = get(wind_heading_deg_mag) + 180
		end
		if get(wind_heading_deg_mag) > get(heading_electric_deg_mag_pilot) then
			wind_angle = nav_wind - get(heading_electric_deg_mag_pilot)
		else wind_angle = (nav_wind - get(heading_electric_deg_mag_pilot)) + 360
		end
		
		if ground_speed > 100 then
			trk_err = (get(wind_speed_kts) / get(true_airspeed_kts_pilot)) * 60 * math.sin(math.rad(wind_angle))
		else
			trk_err = 0
		end
		
		if trk_err ~= trk_err then
			trk_err_nun_flag = 1
		else trk_err_nun_flag = 0
		end

		if get(work_control_sw) == 0 then
			if trk_err_nun_flag == 0 then
				set(trk_error, trk_err)
			else
				set(trk_error, 0)
			end
		else
			if  12.1 - get(trk_error) > 0.5 then
				set(trk_error, get(trk_error) + 0.05)
			elseif get(trk_error) - 12.1 > 0.5 then
				set(trk_error, get(trk_error) - 0.05)
			else
				set(trk_error, 12.1)
			end
		end

		if get(trk_error) < 10 then
			local xxx, trk_err_sub = math.modf(get(trk_error))
			tmp_err = trk_err_sub
			trk_err_int = xxx
			local errXX, _ = math.modf(tmp_err * 10)
			trk_err_sub_ = errXX
		elseif get(trk_error) >= 10 then
			local trk_err_sub = math.modf(get(trk_error) / 100)
		end
	end
--[[	sasl.logInfo("++++++++++++++++++++++++++ trk_err : "..trk_err.." ++++ ") 
	sasl.logInfo("+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++")
	sasl.logInfo("++++++++++++++++++++++++++ trk_err_int : "..trk_err_int.." ++++ ") 
	sasl.logInfo("+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++")
	sasl.logInfo("++++++++++++++++++++++++++ trk_err_sub_ : "..trk_err_sub_.." ++++ ")--]]

	if get(diss_pwr) == 1 and get(emergency_115_state) == 1 then
		set(diss_state_flag, 1)
	else set(diss_state_flag, 0)
	end

	if get(work_control_sw) == 0 then	
		if get(diss_state_flag) == 1 and gr_spd < 180  then
			set(diss_memory_mode_lmp, 1)
		else set(diss_memory_mode_lmp, 0)
		end

		if get(diss_state_flag) == 1 and gr_spd > 180 then
			if trk_err > 0.1 then
				set(wind_dict_pos, 1)
			else set(wind_dict_pos, 0)
			end
			if trk_err < -0.1 then
				set(wind_dict_neg, 1)
			else set(wind_dict_neg, 0)
			end
		else set(wind_dict_neg, 0) set(wind_dict_pos, 0)
		end
	else
		if get(trk_error) > 0.1 then
			set(wind_dict_pos, 1)
		else set(wind_dict_pos, 0)
		end
		if get(trk_error) < -0.1 then
			set(wind_dict_neg, 1)
		else set(wind_dict_neg, 0)
		end
	end
end


-- function draw()

	-- if get(diss_pwr) == 1 and get(emergency_115_state) == 1 then
		-- if get(work_control_sw) == 0 then	
			-- if ground_speed > 180 and trk_err_nun_flag == 0 then
				-- if math.abs(get(trk_error)) < 10 and math.abs(get(trk_error)) >= 0.1 then --math.abs(round(get(trk_error), 2))
					-- sasl.gl.drawText(digit_h, 60, 80, "0" .. math.abs(trk_err_int), 58, true, false, 0.13, 0.32, 0.96, 1 )
					-- sasl.gl.drawText(digit_h, 158, 80, math.abs(trk_err_sub_), 58, true, false, 0.13, 0.32, 0.96, 1 )
					-- --sasl.gl.drawText(digit_h, 60, 80, "0" .. math.abs(string.sub(get(trk_error), 0, 3)), 58, true, false, 0.13, 0.32, 0.96, 1 )
				-- elseif math.abs(round(get(trk_error), 2)) < 0.1  then
					-- sasl.gl.drawText(digit_h, 60, 80, "00,0", 58, true, false, 0.13, 0.32, 0.96, 1 )
				-- else sasl.gl.drawText(digit_h, 60, 80, math.abs(round(get(trk_error), 2)), 58, true, false, 0.13, 0.32, 0.96, 1 )
				-- end
			-- else sasl.gl.drawText(digit_h, 60, 80, "--,-", 58, true, false, 0.13, 0.32, 0.96, 1 )
			-- end
			-- if ground_speed > 180 then
				-- if ground_speed < 1000 then
					-- sasl.gl.drawText(digit_h, 60, 41, "0" .. ground_speed, 58, true, false, 0.13, 0.32, 0.96, 1 ) --37
				-- else sasl.gl.drawText(digit_h, 60, 41, ground_speed, 58, true, false, 0.13, 0.32, 0.96, 1 )
				-- end
			-- else sasl.gl.drawText(digit_h, 60, 41, "0000", 58, true, false, 0.13, 0.32, 0.96, 1 )
			-- end
		-- else
			-- if math.abs(get(trk_error)) < 10 and math.abs(get(trk_error)) >= 0.1 then --math.abs(round(get(trk_error), 2))
				-- sasl.gl.drawText(digit_h, 60, 80, "0" .. math.abs(trk_err_int), 58, true, false, 0.13, 0.32, 0.96, 1 )
				-- sasl.gl.drawText(digit_h, 158, 80, math.abs(trk_err_sub_), 58, true, false, 0.13, 0.32, 0.96, 1 )
				-- --sasl.gl.drawText(digit_h, 60, 80, "0" .. math.abs(string.sub(get(trk_error), 0, 3)), 58, true, false, 0.13, 0.32, 0.96, 1 )
			-- elseif math.abs(round(get(trk_error), 2)) < 0.1  then
				-- sasl.gl.drawText(digit_h, 60, 80, "00,0", 58, true, false, 0.13, 0.32, 0.96, 1 )
			-- else sasl.gl.drawText(digit_h, 60, 80, math.abs(round(get(trk_error), 2)), 58, true, false, 0.13, 0.32, 0.96, 1 )
			-- end 
			-- if ground_speed > 180 then
				-- if ground_speed < 1000 then
					-- sasl.gl.drawText(digit_h, 60, 41, "0" .. ground_speed, 58, true, false, 0.13, 0.32, 0.96, 1 ) --37
				-- else sasl.gl.drawText(digit_h, 60, 41, ground_speed, 58, true, false, 0.13, 0.32, 0.96, 1 )
				-- end
			-- elseif ground_speed < 180 then
				-- sasl.gl.drawText(digit_h, 60, 41, "0" .. "0" .. ground_speed, 58, true, false, 0.13, 0.32, 0.96, 1 )
			-- else sasl.gl.drawText(digit_h, 60, 41, "0000", 58, true, false, 0.13, 0.32, 0.96, 1 )
			-- end
		-- end 
		-- sasl.gl.drawText(tahoma, 206, 52, ",", 54, true, false, 0.13, 0.32, 0.96, 1 )
	-- end
                                               -- -- size  
-- end

	-- drawAll(components)

function onAirportLoaded()

	if get(startup_running) == 1 then
		set(diss_pwr, 1)
	else set(diss_pwr, 0)
	end

end