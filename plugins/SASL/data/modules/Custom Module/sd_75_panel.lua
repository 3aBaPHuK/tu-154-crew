size={900,85}

dr_i("dme_freq_hz", "sim/cockpit/radios/dme_freq_hz")
Cdr_i("dme_pwr", "cust/t134/instruments/dme_pwr")
Cdr_i("dme_mls_km_sw", "cust/t134/instruments/dme_mls_km_sw")
Cdr_i("dme_km_tab", "cust/t134/instruments/dme_km_tab")
Cdr_i("dme_mls_tab", "cust/t134/instruments/dme_mls_tab")
Cdr_i("dme_reserv", "cust/t134/instruments/dme_reserv")
Cdr_i("dme_freq_hz_anim", "cust/t134/instruments/dme_freq_hz_anim")
Cdr_i("dme_freq_mz_anim", "cust/t134/instruments/dme_freq_mz_anim")
Cdr_i("dme_freq_hz_10_anim", "cust/t134/instruments/dme_freq_hz_10_anim")
Cdr_i("dme_freq_hz_1_anim", "cust/t134/instruments/dme_freq_hz_1_anim")
Cdr_i("kvs_view", "cust/t134/test/kvs_view")
dr_f("pilots_head_y", "sim/graphics/view/pilots_head_y")

local dme_mz = 0
local dme_hz = 0

function onAirportLoaded()
    set(dme_freq_hz, 10800)
	set(dme_freq_hz_anim, 0)
	set(dme_freq_hz_1_anim, 0)
	set(dme_freq_hz_10_anim, 0)
end

function update()

if get(pilots_head_y) >= 0.4 then
set(kvs_view, 1)
else set(kvs_view, 0)
end

		dme_mz, dme_hz = math.modf(get(dme_freq_hz) / 100)
		set(dme_freq_mz_anim, dme_mz)
		-- set(dme_freq_hz_anim, dme_hz * 100)

		if get(dme_pwr) == 1 and get(dme_mls_km_sw) == 0 then
			set(dme_km_tab, 1)
		else set(dme_km_tab, 0)
		end
		if get(dme_pwr) == 1 and get(dme_mls_km_sw) == 1 then
			set(dme_mls_tab, 1)
		else set(dme_mls_tab, 0)
		end 

	local hz = get(dme_freq_hz_anim)
	set(dme_freq_hz_10_anim, math.floor(hz/10)%10)
	-- set(dme_freq_hz_1_anim, get(dme_freq_hz_1_anim) + 5)
	
		--sasl.logInfo("----- dme_mz - " .. dme_mz .. " dme_hz * 100 - " .. dme_hz * 100 .. " ------")

end

