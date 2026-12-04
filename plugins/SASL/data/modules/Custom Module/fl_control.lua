--[[dr_f("pitch_ratio", "sim/flightmodel2/controls/pitch_ratio")
dr_f("heading_ratio", "sim/flightmodel2/controls/heading_ratio")
dr_f("roll_ratio", "sim/flightmodel2/controls/roll_ratio")--]]
dr_f("acf_fuse_cd", "sim/aircraft/bodies/acf_fuse_cd")
dr_f("cd_overall", "sim/flightmodel/misc/cd_overall")
dr_f("rho", "sim/weather/rho")                             -- The density of the air in kg/cubic meters. 0.492469 on 8500 m, 0.332763 - 12000 m.
dr_f_arr_get("thrust_d1", "sim/cockpit2/engine/indicators/thrust_n", 1)
dr_f_arr_get("thrust_d2", "sim/cockpit2/engine/indicators/thrust_n", 2)

-- dr_f("flap_ratio", "sim/cockpit2/controls/flap_ratio") -- in systems.lua
dr_f("acf_flap_cl", "sim/aircraft/controls/acf_flap_cl")
dr_f("acf_flap_cd", "sim/aircraft/controls/acf_flap_cd")
dr_f("acf_flap_cm", "sim/aircraft/controls/acf_flap_cm")
dr_f("acf_flap2_cl", "sim/aircraft/controls/acf_flap2_cl")
dr_f("acf_flap2_cm", "sim/aircraft/controls/acf_flap2_cm")
dr_f("acf_flap2_cd", "sim/aircraft/controls/acf_flap2_cd")

dr_f_arr_get("engn_rh_N1", "sim/flightmodel/engine/ENGN_N1_", 1)
dr_f_arr_get("engn_lh_N1", "sim/flightmodel/engine/ENGN_N1_", 2)  
dr_f_arr_get("N1_percent_rh", "sim/cockpit2/engine/indicators/N1_percent", 1)
dr_f_arr_get("N1_percent_lh", "sim/cockpit2/engine/indicators/N1_percent", 2)
----------- inductive reactance --------
dr_f("faxil_plug_acf", "sim/flightmodel/forces/faxil_plug_acf") -- Newtons,	Extra plugin-provided forward force. (ACF Z axis, positive pushes airplane backward). ADD to this dataref to apply extra force.
dr_f("indicated_airspeed", "sim/flightmodel/position/indicated_airspeed")  -- kias
dr_f("cl_overall", "sim/flightmodel/misc/cl_overall") -- Cl of 1/2 wing
dr_f("altitude_ft_pilot", "sim/cockpit2/gauges/indicators/altitude_ft_pilot")
dr_f("h_ind", "sim/flightmodel/misc/h_ind") -- Indicated barometric altitude
--------------------------------------
dr_i("override_forces", "sim/operation/override/override_forces")
--dr_f("faxil_gear", "sim/flightmodel/forces/faxil_gear") -- Gear/ground forces - backward - ACF Z, Override with override_gear_forces
dr_i("M_aero", "sim/flightmodel/forces/M_aero")		--	The pitch moment due to aerodynamic forces - positive = pitch up.
dr_i("M_plug_acf", "sim/flightmodel/forces/M_plug_acf")	 --Extra plugin-provided pitch moment - ADD to this dataref to apply extra force - positive = pitch up.
dr_f("radio_altimeter_height_ft_pilot", "sim/cockpit2/gauges/indicators/radio_altimeter_height_ft_pilot")
--------------------------------------
Cdref("rn_flatner_rat", "cust/t134/instruments/rn_flatner_rat") 
dr_f("vstab1_rud1def", "sim/flightmodel/controls/vstab1_rud1def")
dr_i("rel_fc_rud_L", "sim/operation/failures/rel_fc_rud_L")
dr_i("rel_fc_rud_R", "sim/operation/failures/rel_fc_rud_R")
dr_i("rel_trim_rud", "sim/operation/failures/rel_trim_rud")

dr_f("incidence_ratio", "sim/cockpit2/controls/incidence_ratio") -- Requested incidence, in ratio. 0.0 is no incidence requested, 1 is max incidence requested.


local rct_drag_frc = 0  -- Xi = Cdi * Vind^2/2 * Swing,  Cdi = Cl ^2 * 1.002 / 3.14 * 7.31(of Tu-134 wing)
local alt_cf = 0
local rho_cf = 0
local force_cf = 0
local plug_force = 0
local ind_speed = 0
local cf_moment = 0
local ra_hgt_pil_meters = 0
local grnd_af_flag = 0

set(acf_flap_cd, 0.001)
set(acf_flap2_cd, 0.001)

function update()
		if get(electro_emergency_network_flag) == 1 then
			set(rn_flatner_rat, get(vstab1_rud1def) * -1)
			set(rel_trim_rud, 0)
		else set(rel_trim_rud, 6)
		end

		if get(main_gs_press) < 140 then
			set(rel_fc_rud_L, 6)
			set(rel_fc_rud_R, 6)
		else set(rel_fc_rud_L, 0)
			set(rel_fc_rud_R, 0)
		end

		ind_speed = get(indicated_airspeed) * 1.85

		flapratio = get(flap_ratio)
		--[[ --- acf/_additonal_gear_flatplate  -- gear Cd--]]

		if flapratio > 0 and flapratio <= 0.33334 then
			set(acf_flap_cm,  -0.67)	-- 350 -0.300	400	- 270 -- 440 -- 650 --750 -- 790 - просадка -- 490--720--700--69--678
			set(acf_flap_cl, 0.50) --82 --79--70--67--62--56

			set(acf_flap2_cm, -0.65)
			set(acf_flap2_cl, 0.47)
		elseif flapratio > 0.333334 and flapratio <= 0.666668 then
			set(acf_flap_cm,  -0.55) -- 780 -- 600 -- 790 -- 775- 755 --685 -- 665--635-[-605]--47--55
			set(acf_flap_cl, 0.39) -- 78 -- 72 -- 70 -- 68 --64 -- 61 --68--56--40 --25--33

			set(acf_flap2_cm, -0.55)--45--55
			set(acf_flap2_cl, 0.37)--22--30
		elseif flapratio > 0.666668 and grnd_af_flag == 0 then 
	 	set(acf_flap_cm, -0.65)--afm_23_12_2020:-610 afm_new_CL: 57--74--70--50--55--60--64--66--68--75
		set(acf_flap_cl, flapratio * 0.67) -- 78--77--74--72--70--67--63 --55--46--80 --65

		set(acf_flap2_cm, -0.65)--63--75
		set(acf_flap2_cl, flapratio * 0.67)--45 --65
		end

		
		if flapratio > 0 and flapratio < 0.7 and grnd_af_flag == 0 then
			set(acf_flap_cd, 0.001)  -- 8 -- 004
			set(acf_flap2_cd, 0.001)
		elseif flapratio > 0.7 then
		 	set(acf_flap_cd, 0.002) -- 0.073 -- 42  --022 -- 0.007  * flapratio
		 	set(acf_flap2_cd, 0.002)
		else set(acf_flap_cd, 0.003)
		 	set(acf_flap2_cd, 0.003)
		end


		if get(engn_rh_N1) > 91 then
			set(engn_rh_N1, 91)
			set(N1_percent_rh, 91)
		end
		if get(engn_lh_N1) > 91 then
			set(engn_lh_N1, 91)
			set(N1_percent_lh, 91)
		end

		set(acf_fuse_cd, 0.003)
----------- inductive reactance --------
		--[[rct_drag_frc = (((get(cl_overall) * 2) ^2) * (get(indicated_airspeed) ^2) * 115) / 45.91
		sasl.logInfo("----- " .. rct_drag_frc .. " -------")
		set(faxil_plug_acf, rct_drag_frc)
		         --set(faxil_plug_acf, (rct_drag_frc / 100) - (get(altitude_ft_pilot) / 100) * 0.5)
		sasl.logInfo("----- faxil_plug_acf: " .. get(faxil_plug_acf) .. " -------")--]]

			rho_cf = get(rho) 
			alt_cf = get(h_ind) - 7500  -- 0.
			
			if get(onground_any) ~= 1 then
				if alt_cf >= 0 then 
					if get(h_ind) < 28500 then --30
						plug_force = ((alt_cf * rho_cf + 750)) * -1
					else plug_force = ((alt_cf * rho_cf - 3150)) * -1
				    end
				end
				if (alt_cf * rho_cf - 750) < 0 then
					plug_force = 0
				end
				set(faxil_plug_acf, plug_force)
			end

			set(M_plug_acf, -240000 * get(incidence_ratio)) -- 240000

			ra_hgt_pil_meters = get(radio_altimeter_height_ft_pilot) / 3.2808
			if ra_hgt_pil_meters < 3 and flapratio >= 0.666667 then
				grnd_af_flag = 1
				--set(acf_flap_cd, get(acf_flap_cd) + 0.00001) --0.005
				--set(acf_flap2_cd, get(acf_flap2_cd) + 0.00001) --0.005
				set(acf_flap_cm,  get(acf_flap_cm) - 0.0015)  --0.01 --0.0015
				set(acf_flap2_cm,  get(acf_flap2_cm) - 0.0015) --0.01 --0.0015
				--set(acf_flap_cd, 0.003)
				--[[if get(acf_flap_cd) > 0.003 then
					set(acf_flap_cd, 0.003)
				end--]]
				if get(acf_flap_cm) < -0.77 then --77
					set(acf_flap_cm, -0.77) -- 66 --73--80--95-781 --77
				end
				--set(acf_flap2_cd, 0.003)
				--[[if get(acf_flap2_cd) > 0.003 then
					set(acf_flap2_cd, 0.003)
				end--]]
				if get(acf_flap2_cm) < -0.77 then
					set(acf_flap2_cm, -0.77) --66--73--951--811--781 -- 77
				end
				--[[if get(airspeed_kts_pilot) > 134.9892 then
					set(M_plug_acf, -220000 * get(incidence_ratio)) -- 25 -- -240 000 : 524 782.625 -- -5000
				else
					set(M_plug_acf, -240000 * get(incidence_ratio)) -- 245--430--370--330 --285 -- 270 опускание стойки
				end--]]
				--sasl.logInfo("----- M_plug_acf: " .. get(M_plug_acf) .. " -------")
			else grnd_af_flag = 0
				--set(M_plug_acf, -240000 * get(incidence_ratio)) -- 245--430--370--330 --285 -- 270
				--sasl.logInfo("----- M_plug_acf: " .. "Do not work!!!" .. " -------")
			end

			--[[ra_hgt_pil_meters = get(radio_altimeter_height_ft_pilot) / 3.2808
			if ra_hgt_pil_meters < 4 and flapratio > 0.666668 then
				grnd_af_flag = 1
				--set(acf_flap_cd, 0.2)
				--set(acf_flap2_cd, 0.2)
				set(acf_flap_cl, get(acf_flap_cl) - 0.001)
				set(acf_flap2_cl, get(acf_flap2_cl) - 0.001)
				if get(acf_flap_cl) < 0.2 then
					set(acf_flap_cl, 0.27)
				end
				if get(acf_flap2_cl) < 0.27 then
					set(acf_flap2_cl, 0.27)
				end 
			else grnd_af_flag = 0
			end--]]

			--sasl.logInfo("----------- ".. -100 * ind_speed .. " |||||||||||||")
			--set(cd_overall, 0)
			                                                                -- 397 847 425
				--sasl.logInfo("----- M_plug_acf: " .. get(M_plug_acf) .. " -------")
			--[[if flapratio >= 0.333333 then
				set(cd_overall, get(cd_overall) - 0.09) --0.03
			end--]]
end

function onAirportLoaded()

set(acf_flap_cd, 0.001)
set(acf_flap2_cd, 0.001)
end
