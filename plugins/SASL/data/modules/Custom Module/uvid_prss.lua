size={800,100} 

dr_f("qnh", "sim/cockpit2/gauges/actuators/barometer_setting_in_hg_pilot")
dr_f("qnh_cop", "sim/cockpit2/gauges/actuators/barometer_setting_in_hg_copilot")
dr_f("barometer_setting_in_hg_stby", "sim/cockpit2/gauges/actuators/barometer_setting_in_hg_stby")
Cdref("atm_prs", "cust/t134/instruments/atm_prs")
Cdref("atm_prs_res_vm", "cust/t134/instruments/atm_prs_res_vm")
Cdref("atm_prs_cop", "cust/t134/instruments/atm_prs_cop")
Cdr_i("pressure_num_1", "cust/t134/instruments/pressure_num_1")
--Cdr_i("pressure_num_2", "cust/t134/instruments/pressure_num_2")
Cdref("pressure_num_3", "cust/t134/instruments/pressure_num_3")
Cdr_i("pres_n_3", "cust/t134/instruments/pres_n_3")
Cdr_i("pr_num_2", "cust/t134/instruments/pr_num_2")

Cdr_i("pressure_num_1_cop", "cust/t134/instruments/pressure_num_1_cop")
Cdr_i("pressure_num_2_cop", "cust/t134/instruments/pressure_num_2_cop")
Cdref("pressure_num_3_cop", "cust/t134/instruments/pressure_num_3_cop")

Cdr_i("pressure_num_10_f", "cust/t134/instruments/pressure_num_10_f")
Cdr_i("pressure_num_1_f", "cust/t134/instruments/pressure_num_1_f")
Cdr_i("pressure_num_2_f", "cust/t134/instruments/pressure_num_2_f")
Cdref("pressure_num_3_f", "cust/t134/instruments/pressure_num_3_f")

Cdr_i("pressure_num_10_f_nav", "cust/t134/instruments/pressure_num_10_f_nav")
Cdr_i("pressure_num_1_f_nav", "cust/t134/instruments/pressure_num_1_f_nav")
Cdr_i("pressure_num_2_f_nav", "cust/t134/instruments/pressure_num_2_f_nav")
Cdref("pressure_num_3_f_nav", "cust/t134/instruments/pressure_num_3_f_nav")


		function round(x_21, n_21)
       		n_21 = math.pow(10, n_21 or 0)
       		x_21 = x_21 * n_21
       		if x_21 >= 0 then x_21 = math.floor(x_21 + 0.5) else x_21 = math.ceil(x_21 - 0.5) end
       		return x_21 / n_21
		end


function update()

		set(atm_prs, get(qnh) * 25.4)
		local x, y = math.modf (get(atm_prs))
		y = round(y, 2)

		local press_num_1, z_pil = math.modf (x / 100) 
		set(pressure_num_1, press_num_1) 

		 z_pil = round(z_pil, 2)
		 pr_n_3 = z_pil * 10
		set(pres_n_3, pr_n_3)
                  
		local wwwww, w = math.modf (z_pil * 10)

		local press_num_3 = (w * 10) + y
		set(pressure_num_3, press_num_3)

		if get(atm_prs) < 620 then
			set(atm_prs, 620)
		elseif get(atm_prs) > 800 then
			set(atm_prs,800)
		end 

		set(atm_prs_cop, get(qnh_cop) * 25.4)
		local q, s = math.modf (get(atm_prs_cop))
		s = round(s, 2)

		local press_num_1_co, j = math.modf (q / 100) 
		set(pressure_num_1_cop, press_num_1_co)

		 j = round(j, 2)
		 pr_n_3_co = j * 10
		set(pressure_num_2_cop, pr_n_3_co)
                  
		local www_co, w_co = math.modf (j * 10)

		local press_num_3_co = (w_co * 10) + s
		set(pressure_num_3_cop, press_num_3_co)



	--[[	set(atm_prs_cop, get(qnh_cop) * 25.4)
		local q, s = math.modf (get(atm_prs_cop))

		local press_num_1_co, j = math.modf (q / 100)
		set(pressure_num_1_cop, press_num_1_co)

		local press_num_2_co, e = math.modf (j * 10)
		set(pressure_num_2_cop, press_num_2_co)

		local press_num_3_co = (e * 10) + s
		set(pressure_num_3_cop, press_num_3_co)--]]

		if get(atm_prs_cop) < 620 then
			set(atm_prs_cop, 620)
		elseif get(atm_prs_cop) > 800 then
			set(atm_prs_cop, 800)
		end 
----------------VM---------------------
set(atm_prs_res_vm, get(barometer_setting_in_hg_stby) * 25.4)

--------------- UVID F ---------------
		local press_gpa = get(qnh_cop) * 33.86         -- 760-1013-29.91
		local x_f, y_f = math.modf (press_gpa)
                                                          --  1013
		local press_num_10, z_f = math.modf (x_f / 1000)      -- 1 (0.013)
		set(pressure_num_10_f, press_num_10)

		local press_num_1_f, z_r = math.modf (z_f * 10)      -- 0 (0.13)
		set(pressure_num_1_f, press_num_1_f)

		local press_num_2_f, w_f = math.modf (z_r * 10)      -- 1 (0.3)
		set(pressure_num_2_f, press_num_2_f)

		local press_num_3_f = (w_f * 10)                 -- 3
		set(pressure_num_3_f, press_num_3_f)

		if get(qnh_cop) < 24.41 then
			set(qnh_cop, 24.41)
		elseif get(qnh_cop) > 31.496 then
			set(qnh_cop, 31.496)
		end 

--------------- UVID F navigator ---------------
		local press_gpa_nav = get(qnh) * 33.86         -- 760-1013-29.91
		local x_f_nav, y_f_nav = math.modf (press_gpa_nav)
                                                          --  1013
		local press_num_10_nav, z_f_nav = math.modf (x_f_nav / 1000)      -- 1 (0.013)
		set(pressure_num_10_f_nav, press_num_10_nav)

		local press_num_1_f_nav, z_r_nav = math.modf (z_f_nav * 10)      -- 0 (0.13)
		set(pressure_num_1_f_nav, press_num_1_f_nav)

		local press_num_2_f_nav, w_f_nav = math.modf (z_r_nav * 10)      -- 1 (0.3)
		set(pressure_num_2_f_nav, press_num_2_f_nav)

		local press_num_3_f_nav = (w_f_nav * 10)                 -- 3
		set(pressure_num_3_f_nav, press_num_3_f_nav)

		if get(qnh) < 24.41 then
			set(qnh, 24.41)
		elseif get(qnh) > 31.496 then
			set(qnh, 31.496)
		end 

		---------------------------------------------


end