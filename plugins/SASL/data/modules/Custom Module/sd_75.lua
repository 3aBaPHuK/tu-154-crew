size={900,85}

--dr_i("dme_freq_hz", "sim/cockpit/radios/dme_freq_hz")
has_dme = globalPropertyi("sim/cockpit2/radios/indicators/dme_has_dme")
dr_f("standalone_dme_dist_m", "sim/cockpit/radios/standalone_dme_dist_m")
Cdref("dme_dist_km", "cust/t134/instruments/dme_dist_km")
Cdr_i("dme_control_btn", "cust/t134/instruments/dme_control_btn")
Cdr_i("dme_dist_100_anim", "cust/t134/instruments/dme_dist_100_anim")
Cdr_i("dme_dist_10_anim", "cust/t134/instruments/dme_dist_10_anim")
Cdr_i("dme_dist_1_anim", "cust/t134/instruments/dme_dist_1_anim")
Cdr_i("dme_dist_dec_anim", "cust/t134/instruments/dme_dist_dec_anim")
Cdr_i("dme_coverage","cust/t134/instruments/dme_coverage")


digit_h = sasl.gl.loadFont ( "fonts/digital_heavy.ttf" ) -- best now

sasl.gl.setFontBckMode ( digit_h, TEXT_BCK_STANDARD )
sasl.gl.setFontBckColor ( digit_h , {0.13, 0.01, 0.01, 1} )
                              --    left  top right bottom
sasl.gl.setFontBckPadding ( digit_h, 15, 10, 15, 10 )
sasl.gl.setFontGlyphSpacingFactor ( digit_h, 1.5)

local dme_int = 0
local dme_flt = 0
local dme_mls_int = 0
local dme_mls_flt = 0
local dme_test_timer = 0

dme_test = sasl.al.loadSample ("sounds/dme_test.wav")


function update()
	if get(dme_pwr) == 1 and get(emergency_115_state) then
		if get(dme_control_btn) == 0 then	
			set(dme_dist_km, get(standalone_dme_dist_m) * 1.852)	 -- 1.6093
			dme_int, dme_flt = math.modf(get(dme_dist_km))
			dme_flt_done = math.modf(dme_flt * 10)

			dme_mls_int, dme_mls_flt = math.modf(get(standalone_dme_dist_m))
			dme_mls_flt_done = math.modf(dme_mls_flt * 10)

			if sasl.al.isSamplePlaying (dme_test) then
	        	sasl.al.pauseSample(dme_test)
				sasl.al.stopSample(dme_test)
	        end			
		else
			dme_int, dme_flt = 206
			dme_flt_done = 7

			dme_mls_int, dme_mls_flt = 111
			dme_mls_flt_done = 6

			if not sasl.al.isSamplePlaying (dme_test) then
	        	sasl.al.playSample(dme_test)
	        end
		end
	else
		if sasl.al.isSamplePlaying (dme_test) then
        	sasl.al.pauseSample(dme_test)
			sasl.al.stopSample(dme_test)
	    end
	end
	
	local dist = get(dme_dist_km)
	set(dme_dist_100_anim, math.floor(dist/100) %10)
	set(dme_dist_10_anim, math.floor(dist/10) %10)
	set(dme_dist_1_anim, math.floor(dist/1) % 10)
	set(dme_dist_dec_anim, math.floor(dist/0.1) %10)
	
	if get(has_dme) == 1 and get(emergency_115_state) == 1 then
		set(dme_coverage, 1)
	else
		set(dme_coverage, 0)
	end

--sasl.logInfo("----- DME_INT - " .. dme_int .. " DME_FLT - " .. dme_flt .. "DME_FLT_DONE - " ..  dme_flt_done .. " ------")

end


