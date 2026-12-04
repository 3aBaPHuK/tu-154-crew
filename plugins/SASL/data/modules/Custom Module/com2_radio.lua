
size={900,85} 


digital = sasl.gl.loadFont ( "fonts/Digital_Italic.ttf" )
digital_1 = sasl.gl.loadFont ( "fonts/Digital_Italic.ttf" )
digital_2 = sasl.gl.loadFont ( "fonts/Digital_Italic.ttf" )
--sasl.gl.setFontRenderMode ( digital , TEXT_RENDER_FORCED_MONO , 0.7 )
--sasl.gl.setFontGlyphSpacingFactor ( digital, 1.7)  -- 1.9
sasl.gl.setRenderTextPixelAligned ( true )

sasl.gl.setFontBckMode ( digital, TEXT_BCK_STANDARD )
sasl.gl.setFontBckColor ( digital , {0.0,0.30,0.10, 1} )
                               -- left top right bottom
sasl.gl.setFontBckPadding ( digital, 10 , -2 , 10  , 10 )

sasl.gl.setFontBckMode ( digital_1, TEXT_BCK_STANDARD )
sasl.gl.setFontBckColor ( digital_1 , {0.0,0.30,0.10, 1} )
                                   -- left top right bottom
sasl.gl.setFontBckPadding ( digital_1, 5 , -2 , 5  , 10 )

sasl.gl.setFontBckMode ( digital_2, TEXT_BCK_STANDARD )
sasl.gl.setFontBckColor ( digital_2, {0.0,0.30,0.10, 1} )
                                  -- left top right bottom
sasl.gl.setFontBckPadding ( digital_2, 5 , -2 , 5  , 10 )

dr_i("c2_freqM", "sim/cockpit2/radios/actuators/com2_frequency_Mhz")
dr_i("c2_freqK", "sim/cockpit2/radios/actuators/com2_frequency_khz")
--dr_i("com2_power", "sim/cockpit2/radios/actuators/com2_power") -- in systems.lua

Cdr_i("com2_100_freq_mhz", "cust/t134/instruments/com2_100_freq_mhz")
Cdr_i("com2_10_freq_mhz", "cust/t134/instruments/com2_10_freq_mhz")
Cdr_i("com2_int_Mhz", "cust/t134/instruments/com2_int_Mhz")

Cdr_i("com2_100_fr_khz", "cust/t134/instruments/com2_100_fr_khz")
Cdr_i("com2_10_fr_khz", "cust/t134/instruments/com2_10_fr_khz")
Cdr_i("com2_2_fr_khz", "cust/t134/instruments/com2_2_fr_khz")

Cdr_i("ukv2_power_sw", "cust/t134/instruments/ukv2_power_sw")

function update()
	if get(electro_emergency_network_flag) == 1 and get(ukv2_power_sw) == 1 then
		set(com2_power, 1)
	else set(com2_power, 0)
	end
 										-- with c1_freqM == 126         int            dec           
	local com2_fr100_Mhz = get(c2_freqM) / 10 -- 12.6              or: n1 = n % 10   n2 = n / 10 % 10  
	local dcl3_fr100_Mhz = get(c2_freqM) / 100 -- 1.26
	set(com2_int_Mhz, get(c2_freqM) % 10) --  6
	set(com2_10_freq_mhz, (com2_fr100_Mhz - com2_fr100_Mhz % 1) % 10 ) -- 2
	set(com2_100_freq_mhz, dcl3_fr100_Mhz - dcl3_fr100_Mhz % 1) -- 1 

	local com2_fr_100_kz, dl_22_fr_100_Khz = math.modf(get(c2_freqK) / 100)
	set(com2_100_fr_khz, com2_fr_100_kz)

	local dl_22_fr100_khz, dl_33_fr100_khz  = math.modf(dl_22_fr_100_Khz * 10)
	set(com2_10_fr_khz, dl_22_fr100_khz)

	local dl_44_fr100_kz, dl_55_fr100_kz  = math.modf(dl_33_fr100_khz * 10)
	set(com2_2_fr_khz, dl_44_fr100_kz)		
end

-- function draw()
	-- drawAll(components)
	-- --if get(avionics_on) == 1 then
		-- --drawText(digital,30,10,get(c2_freqM) .. " " .. get(c2_freqK),0.24,0.97,0.02,1)	
		-- --drawText(digital,30,10,string.format("%-d.%.3d", get(c2_freqM), get(c2_freqK),0.24,0.97,0.02,1))  --0.65 --string.format("%d.%.3d", get(c1_freqM), get(c1_freqK))
	-- --end
	-- if get(com2_power) == 1 then 
	-- sasl.gl.drawText (digital, 15, 74, get(com2_100_freq_mhz), 53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )
	-- sasl.gl.drawText (digital_1, 5, 37, get(com2_10_freq_mhz),  53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )
	-- sasl.gl.drawText (digital_2, 5, 0, get(com2_int_Mhz), 53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )

	-- sasl.gl.drawText (digital_1, 41, 74, get(com2_100_fr_khz), 53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )
	-- sasl.gl.drawText (digital_1, 41, 37, get(com2_10_fr_khz),  53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )
	-- sasl.gl.drawText (digital_1, 41, 0, get(com2_2_fr_khz),   53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )


	-- --[[drawText(digital,30,10, get(com2_100_freq_mhz) .. ".." .. get(com2_10_freq_mhz) .. ".." .. get(com2_int_Mhz).. "." 
		-- .. get(com2_100_fr_khz) 
		-- .. " " .. get(com2_10_fr_khz) .. " " .. get(com2_2_fr_khz),0.25,0.98,0.03, 1)]]
	-- end 


