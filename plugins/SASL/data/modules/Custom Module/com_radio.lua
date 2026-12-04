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

dr_i("c1_freqM", "sim/cockpit2/radios/actuators/com1_frequency_Mhz")
dr_i("c1_freqK", "sim/cockpit2/radios/actuators/com1_frequency_khz")
--dr_i("com1_power", "sim/cockpit2/radios/actuators/com1_power") -- in systems.lua

Cdr_i("com1_100_freq_mhz", "cust/t134/instruments/com1_100_freq_mhz")
Cdr_i("com1_10_freq_mhz", "cust/t134/instruments/com1_10_freq_mhz")
--Cdr_i("com1_int_fr_mhz", "cust/t134/instruments/com1_int_fr_mhz")
Cdr_i("com1_int_Mhz", "cust/t134/instruments/com1_int_Mhz")

Cdr_i("com1_100_fr_khz", "cust/t134/instruments/com1_100_fr_khz")
Cdr_i("com1_10_fr_khz", "cust/t134/instruments/com1_10_fr_khz")
Cdr_i("com1_1_fr_khz", "cust/t134/instruments/com1_1_fr_khz")

Cdr_i("ukv1_power_sw", "cust/t134/instruments/ukv1_power_sw")

rot_click = sasl.al.loadSample ("sounds/rot_click.wav")

createCommand("SCS/t134/commands/actv_com1_set_up", "actv com1 set up")
actv_com1_set_up = findCommand("SCS/t134/commands/actv_com1_set_up")
actv_com1_coarse_up = findCommand("sim/radios/actv_com1_coarse_up")
function a_com1_set_up(phase)
	if phase == SASL_COMMAND_BEGIN then
		sasl.al.setSampleGain (rot_click, 250)	
	end
	if phase == SASL_COMMAND_CONTINUE then
		commandOnce(actv_com1_coarse_up)
		sasl.al.playSample(rot_click, false)
	end
	return 1 
end
registerCommandHandler(actv_com1_set_up, 1, a_com1_set_up)

createCommand("SCS/t134/commands/actv_com1_set_dwn", "actv com1 set down")
actv_com1_set_dwn = findCommand("SCS/t134/commands/actv_com1_set_dwn")
actv_com1_coarse_down = findCommand("sim/radios/actv_com1_coarse_down")
function a_com1_set_dwn(phase)
	if phase == SASL_COMMAND_BEGIN then
		sasl.al.setSampleGain (rot_click, 250)	
	end
	if phase == SASL_COMMAND_CONTINUE then
		commandOnce(actv_com1_coarse_down)
		sasl.al.playSample(rot_click, false)
	end
	return 1 
end
registerCommandHandler(actv_com1_set_dwn, 1, a_com1_set_dwn)

createCommand("SCS/t134/commands/actv_com1_setfine_up", "actv com1 fine set up")
actv_com1_setfine_up = findCommand("SCS/t134/commands/actv_com1_setfine_up")
actv_com1_fine_up = findCommand("sim/radios/actv_com1_fine_up")
function a_com1_setfine_up(phase)
	if phase == SASL_COMMAND_BEGIN then
		sasl.al.setSampleGain (rot_click, 250)	
	end
	if phase == SASL_COMMAND_CONTINUE then
		commandOnce(actv_com1_fine_up)
		sasl.al.playSample(rot_click, false)
	end
	return 1 
end
registerCommandHandler(actv_com1_setfine_up, 1, a_com1_setfine_up)

createCommand("SCS/t134/commands/actv_com1_setfine_dwn", "actv com1 fine set down")
actv_com1_setfine_dwn = findCommand("SCS/t134/commands/actv_com1_setfine_dwn")
actv_com1_fine_down = findCommand("sim/radios/actv_com1_fine_down")
function a_com1_setfine_dwn(phase)
	if phase == SASL_COMMAND_BEGIN then
		sasl.al.setSampleGain (rot_click, 250)	
	end
	if phase == SASL_COMMAND_CONTINUE then
		commandOnce(actv_com1_fine_down)
		sasl.al.playSample(rot_click, false)
	end
	return 1 
end
registerCommandHandler(actv_com1_setfine_dwn, 1, a_com1_setfine_dwn)


createCommand("SCS/t134/commands/actv_com2_set_up", "actv com2 set up")
actv_com2_set_up = findCommand("SCS/t134/commands/actv_com2_set_up")
actv_com2_coarse_up = findCommand("sim/radios/actv_com2_coarse_up")
function a_com2_set_up(phase)
	if phase == SASL_COMMAND_BEGIN then
		sasl.al.setSampleGain (rot_click, 250)	
	end
	if phase == SASL_COMMAND_CONTINUE then
		commandOnce(actv_com2_coarse_up)
		sasl.al.playSample(rot_click, false)
	end
	return 1 
end
registerCommandHandler(actv_com2_set_up, 1, a_com2_set_up)

createCommand("SCS/t134/commands/actv_com2_set_dwn", "actv com2 set down")
actv_com2_set_dwn = findCommand("SCS/t134/commands/actv_com2_set_dwn")
actv_com2_coarse_down = findCommand("sim/radios/actv_com2_coarse_down")
function a_com2_set_dwn(phase)
	if phase == SASL_COMMAND_BEGIN then
		sasl.al.setSampleGain (rot_click, 250)	
	end
	if phase == SASL_COMMAND_CONTINUE then
		commandOnce(actv_com2_coarse_down)
		sasl.al.playSample(rot_click, false)
	end
	return 1 
end
registerCommandHandler(actv_com2_set_dwn, 1, a_com2_set_dwn)

createCommand("SCS/t134/commands/actv_com2_setfine_up", "actv com2 fine set up")
actv_com2_setfine_up = findCommand("SCS/t134/commands/actv_com2_setfine_up")
actv_com2_fine_up = findCommand("sim/radios/actv_com2_fine_up")
function a_com2_setfine_up(phase)
	if phase == SASL_COMMAND_BEGIN then
		sasl.al.setSampleGain (rot_click, 250)	
	end
	if phase == SASL_COMMAND_CONTINUE then
		commandOnce(actv_com2_fine_up)
		sasl.al.playSample(rot_click, false)
	end
	return 1 
end
registerCommandHandler(actv_com2_setfine_up, 1, a_com2_setfine_up)

createCommand("SCS/t134/commands/actv_com2_setfine_dwn", "actv com2 fine set down")
actv_com2_setfine_dwn = findCommand("SCS/t134/commands/actv_com2_setfine_dwn")
actv_com2_fine_down = findCommand("sim/radios/actv_com2_fine_down")
function a_com2_setfine_dwn(phase)
	if phase == SASL_COMMAND_BEGIN then
		sasl.al.setSampleGain (rot_click, 250)	
	end
	if phase == SASL_COMMAND_CONTINUE then
		commandOnce(actv_com2_fine_down)
		sasl.al.playSample(rot_click, false)
	end
	return 1 
end
registerCommandHandler(actv_com2_setfine_dwn, 1, a_com2_setfine_dwn)




function update()
	if get(electro_emergency_network_flag) == 1 and get(ukv1_power_sw) == 1 then
		set(com1_power, 1)
	else set(com1_power, 0)
	end

 										-- with c1_freqM == 126         int            dec           
	local com1_fr100_Mhz = get(c1_freqM) / 10 -- 12.6              or: n1 = n % 10   n2 = n / 10 % 10  
	local dcl2_fr100_Mhz = get(c1_freqM) / 100 -- 1.26
	set(com1_int_Mhz, get(c1_freqM) % 10) --  6
	set(com1_10_freq_mhz, (com1_fr100_Mhz - com1_fr100_Mhz % 1) % 10 ) -- 2
	set(com1_100_freq_mhz, dcl2_fr100_Mhz - dcl2_fr100_Mhz % 1) -- 1 

	local com1_fr_100_khz, dl_1_fr_100_Khz = math.modf(get(c1_freqK) / 100)
	set(com1_100_fr_khz, com1_fr_100_khz)

	local dl_2_fr100_khz, dl__3_fr100_khz  = math.modf(dl_1_fr_100_Khz * 10)
	set(com1_10_fr_khz, dl_2_fr100_khz)

	local dl_4_fr100_khz, dl__5_fr100_khz  = math.modf(dl__3_fr100_khz * 10)
	set(com1_1_fr_khz, dl_4_fr100_khz)		
end

function draw()
	drawAll(components)
	if get(com1_power) == 1 then
	sasl.gl.drawText (digital, 15, 504, get(com1_100_freq_mhz), 53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )
	sasl.gl.drawText (digital_1, 5, 467, get(com1_10_freq_mhz),  53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )
	sasl.gl.drawText (digital_2, 5, 430, get(com1_int_Mhz), 53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )

	sasl.gl.drawText (digital_1, 41, 504, get(com1_100_fr_khz), 53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )
	sasl.gl.drawText (digital_1, 41, 467, get(com1_10_fr_khz),  53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )
	sasl.gl.drawText (digital_1, 41, 430, get(com1_1_fr_khz),   53, false, false, TEXT_ALIGN_LEFT, 0.25,0.98,0.03, 1 )

	end 

--[[sasl.gl.drawText (digital, 45, 10, get(com1_100_freq_mhz) .. get(com1_10_freq_mhz) .. get(com1_int_Mhz).."." 
		.. get(com1_100_fr_khz) .. get(com1_10_fr_khz) .. get(com1_1_fr_khz), 53, false, false, 
		TEXT_ALIGN_CENTER, 0.25,0.98,0.03, 1 )]]  -- исходеый рабочий 

end
