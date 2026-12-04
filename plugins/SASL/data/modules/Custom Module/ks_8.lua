Cdr_i("ks_8_sw", "cust/t134/navigation/ks_8_sw")
Cdr_i("ks8_on", "cust/t134/navigation/ks8_on")
Cdref("ks_8_sound_handl", "cust/t134/navigation/ks_8_sound_handl")
Cdref("ks_8_sound_handl_neg", "cust/t134/navigation/ks_8_sound_handl_neg")
Cdr_i("ks8_heat_sw", "cust/t134/navigation/ks8_heat_sw")
Cdr_i("giro_stab_course_main_sw", "cust/t134/navigation/giro_stab_course_main_sw")
Cdr_i("giro_stab_course_reserv_sw", "cust/t134/navigation/giro_stab_course_reserv_sw")
Cdr_i("cgv_control_sw", "cust/t134/navigation/cgv_control_sw")
Cdref("ks8_course", "cust/t134/navigation/ks8_course") -- outer heading from USH to the destinations
Cdref("kppm_course", "cust/t134/navigation/kppm_course") 
Cdref("ks8_course_left", "cust/t134/navigation/ks8_course_left")
Cdref("ks8_course_right", "cust/t134/navigation/ks8_course_right")
Cdr_i("magvar_USH", "cust/t134/navigation/magvar_USH")
Cdref("ush_needle_1", "cust/t134/navigation/ush_needle_1")
Cdref("ush_needle_2", "cust/t134/navigation/ush_needle_2")
Cdr_i("adf_vor_USH_1_sw", "cust/t134/navigation/adf_vor_USH_1_sw")
Cdr_i("adf_vor_USH_2_sw", "cust/t134/navigation/adf_vor_USH_2_sw")
Cdref("km_needle", "cust/t134/navigation/km_needle")  -- KM needle heading
Cdr_i("magvar_KM", "cust/t134/navigation/magvar_KM")
Cdr_i("latitud_cor", "cust/t134/navigation/latitud_cor")
Cdr_i("dg_main_spare_sw", "cust/t134/navigation/dg_main_spare_sw")
Cdr_i("dg_north_south_sw", "cust/t134/navigation/dg_north_south_sw")
Cdr_i("ks_8_zk_correction_anim", "cust/t134/navigation/ks_8_zk_correction_anim")
Cdr_i("ush_correction_anim", "cust/t134/navigation/ush_correction_anim")
Cdref("ush_correct", "cust/t134/navigation/ush_correct")
Cdref("ks_8_zk_correction", "cust/t134/navigation/ks_8_zk_correction")
-- Cdr_i("MK_GPK_mode", "cust/t134/navigation/MK_GPK_mode")  -- in main.lua
Cdr_i("ks_8_fast_adj_knob_anim", "cust/t134/navigation/ks_8_fast_adj_knob_anim")
Cdr_i("jitt_1_status", "cust/t134/test/jitt_1_status")
Cdr_i("jitt_2_status", "cust/t134/test/jitt_2_status")

dr_f("mag_heading", "sim/flightmodel2/position/mag_psi")  -- magnetometer heading
dr_f("psi_ind_degm3", "sim/cockpit/gyros/psi_ind_degm3") -- gyro heading LH 
dr_f("psi_ind_degm4", "sim/cockpit/gyros/psi_ind_degm4") -- gyro heading RH
dr_f("dg_drift_ele_deg", "sim/cockpit/gyros/dg_drift_ele_deg") -- left gyro drift
dr_f("dg_drift_ele2_deg", "sim/cockpit/gyros/dg_drift_ele2_deg") -- right gyro drift
dr_f("latitude", "sim/flightmodel/position/latitude")
--int[6] y	boolean	free or slaved to magnetometer, the enums are ahrs1,ahrs2,elec1,elec2,vac1,vac2 :
dr_i_arr_get("gyr_free_slaved_left", "sim/cockpit/gyros/gyr_free_slaved", 3)
dr_i_arr_get("gyr_free_slaved_right", "sim/cockpit/gyros/gyr_free_slaved", 4)

dr_f("psi_ind_ahars_pilot_degm", "sim/cockpit/gyros/psi_ind_ahars_pilot_degm")

--Cdr_i("adf1_nav1_sw", "cust/t134/navigation/adf1_nav1_sw") -- in systems.lua
--Cdr_i("adf2_nav2_sw", "cust/t134/navigation/adf2_nav2_sw") -- in systems.lua

local delta_latitude = 0
local ks8_crs_cf = 0
local lat_int = 0
local dg_1_status = 0
local dg_2_status = 0
local v1_ush = 0
local v2_ush = 0
local delta1_ush = 0
local delta2_ush = 0
local angle1_ush = 0
local angle2_ush = 0
local last_angle1_ush = 0
local last_angle2_ush = 0
local passed = 0.021
local main_spare_flag = 0

rot_click = sasl.al.loadSample ("sounds/rot_click.wav")

createCommand("SCS/t134/commands/ush_needle_2_180", "ush_needle_2_180")
ush_needle_2_180 = findCommand("SCS/t134/commands/ush_needle_2_180")
function com_ush_needle_2_180(phase)
  if 0 == phase then
  end
  
    if 1 == phase then
	v2_ush = v2_ush - 0.1
  end
  
    if v2_ush > 180 then v2_ush = v2_ush - 360
			elseif v2_ush < -180 then v2_ush = v2_ush + 360 end

  if 2 == phase then
  end
end
registerCommandHandler(ush_needle_2_180, 1, com_ush_needle_2_180)

createCommand("SCS/t134/commands/ush_needle_1_180", "ush_needle_1_180")
ush_needle_1_180 = findCommand("SCS/t134/commands/ush_needle_1_180")
function com_ush_needle_1_180(phase)
  if 0 == phase then
  end
  
    if 1 == phase then
	v1_ush = v1_ush + 0.1
  end
  
  if v1_ush > 180 then v1_ush = v1_ush - 360
			elseif v1_ush < -180 then v1_ush = v1_ush + 360 end

  if 2 == phase then
  end
end
registerCommandHandler(ush_needle_1_180, 1, com_ush_needle_1_180)

createCommand("SCS/t134/commands/ush_needle_1_plus", "ush_needle_1_plus")
ush_needle_1_plus = findCommand("SCS/t134/commands/ush_needle_1_plus")
function com_ush_needle_1_plus(phase)
  if 0 == phase then
  angle1_ush = last_angle1_ush
  end
  
    if 1 == phase then
    angle1_ush = angle1_ush + 0.212 -- было 0.3
  end

  if 2 == phase then
  end
end
registerCommandHandler(ush_needle_1_plus, 1, com_ush_needle_1_plus)

createCommand("SCS/t134/commands/ush_needle_1_minus", "ush_needle_1_minus")
ush_needle_1_minus = findCommand("SCS/t134/commands/ush_needle_1_minus")
function com_ush_needle_1_minus(phase)
  if 0 == phase then
  angle1_ush = last_angle1_ush
  end
  
    if 1 == phase then
    angle1_ush = angle1_ush - 0.1 -- было 0.3
  end

  if 2 == phase then
  end
end
registerCommandHandler(ush_needle_1_minus, 1, com_ush_needle_1_minus)


createCommand("SCS/t134/commands/ush_needle_2_plus", "ush_needle_2_plus")
ush_needle_2_plus = findCommand("SCS/t134/commands/ush_needle_2_plus")
function com_ush_needle_2_plus(phase)
  if 0 == phase then
  angle2_ush = last_angle2_ush
  end
  
    if 1 == phase then
    angle2_ush = angle2_ush + 0.235 -- было 0.3
  end

  if 2 == phase then
  end
end
registerCommandHandler(ush_needle_2_plus, 1, com_ush_needle_2_plus)

createCommand("SCS/t134/commands/ush_needle_2_minus", "ush_needle_2_minus")
ush_needle_2_minus = findCommand("SCS/t134/commands/ush_needle_2_minus")
function com_ush_needle_2_minus(phase)
  if 0 == phase then
  angle2_ush = last_angle2_ush
  end
  
    if 1 == phase then
    angle2_ush = angle2_ush - 0.1 -- было 0.3
  end

  if 2 == phase then
  end
end
registerCommandHandler(ush_needle_2_minus, 1, com_ush_needle_2_minus)

createCommand("SCS/t134/commands/kppm_left", "kppm_left")
kppm_left = findCommand("SCS/t134/commands/kppm_left")
function com_kppm_left(phase)
  if 0 == phase then
  end
  
    if 1 == phase then
	sasl.al.playSample(rot_click, false)
	 sasl.al.setSampleGain (rot_click, 250)
	set(kppm_course, get(kppm_course) - 1)
  end
  
  if get(kppm_course) < 0 then
  set(kppm_course, 359)
  end
  
  if 2 == phase then
  end
    return 1
end
registerCommandHandler(kppm_left, 1, com_kppm_left)

createCommand("SCS/t134/commands/kppm_right", "kppm_right")
kppm_right = findCommand("SCS/t134/commands/kppm_right")
function com_kppm_right(phase)
  if 0 == phase then
  end
  
    if 1 == phase then
	sasl.al.playSample(rot_click, false)
	 sasl.al.setSampleGain (rot_click, 250)
	set(kppm_course, get(kppm_course) + 1)
  end
  
  if get(kppm_course) > 360 then
  set(kppm_course, 1)
  end
  
  if 2 == phase then
  end
    return 1
end
registerCommandHandler(kppm_right, 1, com_kppm_right)

createCommand("SCS/t134/commands/ks_8_zk_correction_pos", "DG positive correction with set heading switch")
ks_8_zk_cor_pos = findCommand("SCS/t134/commands/ks_8_zk_correction_pos")
function ks_8_zk_pos(phase)
  if 0 == phase then
   set(ks_8_zk_correction_anim, 1)
  end
  if 2 == phase then
    set(ks_8_zk_correction_anim, 0)
  end
    return 1
end
registerCommandHandler(ks_8_zk_cor_pos, 1, ks_8_zk_pos)

createCommand("SCS/t134/commands/ks_8_zk_correction_neg", "DG negative correction with set heading switch")
ks_8_zk_cor_neg = findCommand("SCS/t134/commands/ks_8_zk_correction_neg")
function ks_8_zk_neg(phase)
  if 0 == phase then
   set(ks_8_zk_correction_anim, -1)
  end
  if 2 == phase then
    set(ks_8_zk_correction_anim, 0)
  end
    return 1
end
registerCommandHandler(ks_8_zk_cor_neg, 1, ks_8_zk_neg)

createCommand("SCS/t134/commands/ks_8_latitud_correction_neg", "Latitud negative correction with set heading switch")
ks_8_lat_cor_neg = findCommand("SCS/t134/commands/ks_8_latitud_correction_neg")
function ks_8_lat_neg(phase)
  if 0 == phase then
  	sasl.al.setSampleGain (rot_click, 250)
  end
  if 2 == phase then
    set(latitud_cor, get(latitud_cor) - 1)
    if get(latitud_cor) > 0 and get(latitud_cor) < 90 then
        sasl.al.playSample(rot_click, false) 
    end
    if get(latitud_cor) < 0 then
          set(latitud_cor, 0)
    elseif get(latitud_cor) > 90 then
          set(latitud_cor, 90)
    end
  end
    return 1
end
registerCommandHandler(ks_8_lat_cor_neg, 1, ks_8_lat_neg)

createCommand("SCS/t134/commands/ks_8_latitud_correction_pos", "Latitud positive correction with set heading switch")
ks_8_lat_cor_pos = findCommand("SCS/t134/commands/ks_8_latitud_correction_pos")
function ks_8_lat_pos(phase)
  if 0 == phase then
  	sasl.al.setSampleGain (rot_click, 250)
  end
  if 2 == phase then
    set(latitud_cor, get(latitud_cor) + 1)
    if get(latitud_cor) > 0 and get(latitud_cor) < 90 then
       sasl.al.playSample(rot_click, false) 
    end
    if get(latitud_cor) < 0 then
          set(latitud_cor, 0)
    elseif get(latitud_cor) > 90 then
          set(latitud_cor, 90)
    end
  end
    return 1
end
registerCommandHandler(ks_8_lat_cor_pos, 1, ks_8_lat_pos)


createCommand("SCS/t134/commands/dg_first_second", "Primary/secondary direction giros switch")
dg_first_second = findCommand("SCS/t134/commands/dg_first_second")
function dg_fst_secd(phase)
  if 0 == phase then
  	if get(dg_main_spare_sw) == 1 then
  		set(dg_main_spare_sw, 0)
  		main_spare_flag = 1
  	else set(dg_main_spare_sw, 1)
  		main_spare_flag = 1
  	end
  end
    return 1
end
registerCommandHandler(dg_first_second, 1, dg_fst_secd)

createCommand("SCS/t134/commands/ush_correction_pos", "USH positive correction with set heading switch")
ks_8_zk_cor_pos = findCommand("SCS/t134/commands/ush_correction_pos")
function ks_8_zk_pos(phase)
  if 0 == phase then
  end
  
    if 1 == phase then
	commandEnd(ks_8_zk_cor_neg)
	   if get(ush_correct) < 50 and get(ush_correct) > -50 then
   set(ush_correction_anim, 1)
      else set(ush_correction_anim, 0)
  end
     if get(ks8_on) == 1 then
     set(ush_correct, get(ush_correct) + 0.1)
  end
  end
  
  if 2 == phase then
    set(ush_correction_anim, 0)
  end
    return 1
end
registerCommandHandler(ks_8_zk_cor_pos, 1, ks_8_zk_pos)

createCommand("SCS/t134/commands/ush_correction_neg", "USH negative correction with set heading switch")
ks_8_zk_cor_neg = findCommand("SCS/t134/commands/ush_correction_neg")
function ks_8_zk_neg(phase)
  if 0 == phase then

  end
  
  if 1 == phase then
  commandEnd(ks_8_zk_cor_pos)
     if get(ush_correct) < 50 and get(ush_correct) > -50 then
   set(ush_correction_anim, -1)
   else set(ush_correction_anim, 0)
  end
  if get(ks8_on) == 1 then
     set(ush_correct, get(ush_correct) - 0.1)
	 end
  end
  
  if 2 == phase then
    set(ush_correction_anim, 0)
  end
    return 1
end
registerCommandHandler(ks_8_zk_cor_neg, 1, ks_8_zk_neg)

function update()
		if get(pt_200c_volt) > 34 and get(ks_8_sw) == 1 then
			set(ks8_on, 1)
			lat_int = math.modf(get(latitude))
			delta_latitude = (lat_int - get(latitud_cor)) / 500 --25 -- 50 -- 250 -- 1000
			ks8_crs_cf = delta_latitude + get(magvar_USH) + get(magvar_KM)

			set(km_needle, get(mag_heading) + get(magvar_KM))

			if get(ks_8_zk_correction_anim) > 0 then
				if get(dg_main_spare_sw) == 0 then
					set(dg_drift_ele_deg, get(dg_drift_ele_deg) + 0.1)
				else set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) + 0.1)
				end
			elseif get(ks_8_zk_correction_anim) < 0 then
				if get(dg_main_spare_sw) == 0 then
					set(dg_drift_ele_deg, get(dg_drift_ele_deg) - 0.1)
				else set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) - 0.1)
				end
			end
			
			if get(MK_GPK_mode) == 1 then                     -- MK mode
				if get(ks_8_fast_adj_knob_anim) == 1 then
					if get(dg_main_spare_sw) == 0 then
						if get(dg_drift_ele_deg) > 0 then
							set(dg_drift_ele_deg, get(dg_drift_ele_deg) - 0.1) --01
						else set(dg_drift_ele_deg, get(dg_drift_ele_deg) + 0.1) --01
						end
					else
						if get(dg_drift_ele2_deg) > 0 then
							set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) - 0.1) --01
						else set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) + 0.1) --01
						end 
					end
				end
			end

			if get(MK_GPK_mode) == 0 or get(MK_GPK_mode) == -1 then -- MK_GPK_mode == GPK
				if get(dg_main_spare_sw) == 0 then
					set(gyr_free_slaved_left, 0)
					if get(dg_drift_ele2_deg) > 0.003 then
							set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) - 0.001) --0.001
					elseif get(dg_drift_ele2_deg) < -0.003 then
					 set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) + 0.001) --0.001
					else set(gyr_free_slaved_right, 1)
					end					
				else set(gyr_free_slaved_right, 0) 
					if get(dg_drift_ele_deg) > 0.003 then
							set(dg_drift_ele_deg, get(dg_drift_ele_deg) - 0.001) -- 0.001
					elseif get(dg_drift_ele_deg) < -0.003 then
					 set(dg_drift_ele_deg, get(dg_drift_ele_deg) + 0.001) -- 0.001
					else set(gyr_free_slaved_left, 1)
					end
				end
			else                                               -- MK_GPK_mode == MK
				if get(dg_main_spare_sw) == 0 then
					if get(dg_drift_ele_deg) > 0.003 then
							set(dg_drift_ele_deg, get(dg_drift_ele_deg) - 0.01)
					elseif get(dg_drift_ele_deg) < -0.003 then
					 set(dg_drift_ele_deg, get(dg_drift_ele_deg) + 0.01)
					else set(gyr_free_slaved_left, 1)
					end
					set(gyr_free_slaved_right, 0)
				else set(gyr_free_slaved_left, 0)
					if get(dg_drift_ele2_deg) > 0.003 then
							set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) - 0.01)
					elseif get(dg_drift_ele2_deg) < -0.003 then
					 set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) + 0.01)
					else set(gyr_free_slaved_right, 1)
					end
				end
			end
				
			if get(dg_main_spare_sw) == 0 then
				set(ks8_course_left, get(psi_ind_degm3) + ks8_crs_cf + get(ks_8_zk_correction) )
				set(ks8_course_right, get(psi_ind_degm4))
				if get(ks8_course) - get(ks8_course_left) > 0.1 and main_spare_flag == 1 then
					set(ks8_course, get(ks8_course) - 0.05)
				elseif get(ks8_course) - get(ks8_course_left) < -0.1 and main_spare_flag == 1 then
					set(ks8_course, get(ks8_course) + 0.05)
				else set(ks8_course, get(ks8_course_left))
					main_spare_flag = 0
				end
			end
			if get(dg_main_spare_sw) == 1 then 
				set(ks8_course_right, get(psi_ind_degm4) + ks8_crs_cf + get(ks_8_zk_correction) )
				set(ks8_course_left, get(psi_ind_degm3))
				if get(ks8_course) - get(ks8_course_right) > 0.1 and main_spare_flag == 1 then
					set(ks8_course, get(ks8_course) - 0.05)
				elseif get(ks8_course) - get(ks8_course_right) < -0.1 and main_spare_flag == 1 then
					set(ks8_course, get(ks8_course) + 0.05)
				else set(ks8_course, get(ks8_course_right))
					main_spare_flag = 0
				end
			end

			--[[if get(ks8_course) > 360 then
				set(ks8_course, get(ks8_course) - 360)
			end--]]
--[[sasl.logInfo("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++")
sasl.logInfo("----------------- main_spare_flag : "..main_spare_flag )
sasl.logInfo("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++")--]]

			--[[if get(dg_main_spare_sw) == 0 then
				set(ks8_course, get(psi_ind_degm3) + ks8_crs_cf + get(ks_8_zk_correction))
			else set(ks8_course, get(psi_ind_degm4) + ks8_crs_cf + get(ks_8_zk_correction))
			end--]]
			
			--------------------- USH needles --------------------
			------------- first needle -----------

			if get(ks8_on) == 1 then
			set(jitt_1_status, get(jitt_1_status) + 1)
			set(jitt_2_status, get(jitt_2_status) + 1)
			end
			
			if get(adf1_type) > 0 and get(adf1_power) > 0 and get(adf_vor_USH_1_sw) == 0 and get(ks8_on) == 1 then 
				v1_ush = get(adf1_dir_degt)
				commandEnd(ush_needle_1_180)
            elseif get(nav1_type) > 0 and get(nav1_power) > 0 and get(adf_vor_USH_1_sw) == 1 and get(ks8_on) == 1 then
				v1_ush = get(nav1_dir_degt)
				commandEnd(ush_needle_1_180)
			-- else v1_ush = 100
			else commandBegin(ush_needle_1_180)
			-- set(jitt_1_status, 0)
			end	
			
		
			delta1_ush = v1_ush - last_angle1_ush
			if delta1_ush > 180 then delta1_ush = delta1_ush - 360
			elseif delta1_ush < -180 then delta1_ush = delta1_ush + 360 end

			angle1_ush = angle1_ush + 3 * delta1_ush * passed   -- 11

			if angle1_ush > 180 then angle1_ush = angle1_ush - 360
			elseif angle1_ush < -180 then angle1_ush = angle1_ush + 360 end
		
			last_angle1_ush = angle1_ush
			
			set(ush_needle_1, angle1_ush)
			
			commandOnce(ush_needle_1_plus)

            if get(jitt_1_status) > math.random(12.5, 25, 50) then
			commandOnce(ush_needle_1_plus)
			set(jitt_1_status, get(jitt_1_status) - math.random(225, 112.5, 56.25))
			commandOnce(ush_needle_1_plus)
			end
			
            if get(jitt_1_status) < math.random(-67.5, -33.75, -16.875) then
			commandOnce(ush_needle_1_minus)
			end
			
            -- if get(adf1_type) > 0 and get(adf1_power) > 0 and get(op_mode1_pilot) == 0 and get(ks8_on) == 1 then 
				-- set(iku_needle_pil, angle1_ush)
			-- elseif get(adf2_type) > 0 and get(adf2_power) > 0 and get(op_mode1_pilot) == 1 and get(ks8_on) == 1 then 
				-- set(iku_needle_pil, angle2_ush)
			-- end
			
			if get(electro_emergency_network_flag) == 1 then
			if get(adf_to_nkp_sw) == 0 then
			set(nkp_arrow_pil, angle1_ush)
			elseif get(adf_to_nkp_sw) == 1 then
			set(nkp_arrow_pil, angle2_ush)
			end
			end
			
			-- if get(jitt_1_status) > 25 then
			-- commandOnce(ush_needle_1_plus)
			-- set(jitt_1_status, get(jitt_1_status) - 112.5)
			-- commandOnce(ush_needle_1_plus)
			-- end
			
            -- if get(jitt_1_status) < -33.75 then
			-- commandOnce(ush_needle_1_minus)
			-- end
			
			-- set(iku_needle_pil, angle1_ush)


            -- if get(jitt_1_status) > 50 then
			-- commandOnce(ush_needle_1_plus)
			-- set(jitt_1_status, get(jitt_1_status) - 225)
			-- commandOnce(ush_needle_1_plus)
			-- end
			
            -- if get(jitt_1_status) < -67.5 then
			-- commandOnce(ush_needle_1_minus)
			-- end
			
			-- set(iku_needle_pil, angle1_ush)
									
		------- second needle --------------

			if get(adf2_type) > 0 and get(adf2_power) > 0 and get(adf_vor_USH_2_sw) == 0 and get(ks8_on) == 1 then 
				v2_ush = get(adf2_dir_degt)
				commandEnd(ush_needle_2_180)
            elseif get(nav2_type) > 0 and get(nav2_power) > 0 and get(adf_vor_USH_2_sw) == 1 and get(ks8_on) == 1 then
				v2_ush = get(nav2_dir_degt)
				commandEnd(ush_needle_2_180)
			-- else v2_ush = 115 
			else commandBegin(ush_needle_2_180)
			-- set(jitt_2_status, 0)
			end
	
			delta2_ush = v2_ush - last_angle2_ush
			if delta2_ush > 180 then delta2_ush = delta2_ush - 360
			elseif delta2_ush < -180 then delta2_ush = delta2_ush + 360 end

			angle2_ush = angle2_ush + 3 * delta2_ush * passed   -- 11

			if angle2_ush > 180 then angle2_ush = angle2_ush - 360
			elseif angle2_ush < -180 then angle2_ush = angle2_ush + 360 end

			last_angle2_ush = angle2_ush

			set(ush_needle_2, angle2_ush)
			
			commandOnce(ush_needle_2_plus)

            if get(jitt_2_status) > math.random(12.5, 25, 50) then
			commandOnce(ush_needle_2_plus)
			set(jitt_2_status, get(jitt_2_status) - math.random(225, 112.5, 56.25))
			commandOnce(ush_needle_2_plus)
			end
			
            if get(jitt_2_status) < math.random(-67.5, -33.75, -16.875) then
			commandOnce(ush_needle_2_minus)
			end
			
			-- set(iku_needle2_pil, angle2_ush)
      ------------------------------------------------------
		else set(ks8_on, 0)
		end
		
					if get(ush_correction_anim) > 0 then
				if get(dg_main_spare_sw) == 0 then
					set(dg_drift_ele_deg, get(dg_drift_ele_deg) + 0.1)
				else set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) + 0.1)
				end
			elseif get(ush_correction_anim) < 0 then
				if get(dg_main_spare_sw) == 0 then
					set(dg_drift_ele_deg, get(dg_drift_ele_deg) - 0.1)
				else set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) - 0.1)
				end
			end
			if get(ush_correct) > 50 then
			set(ush_correct, 50)
			end
			
			if get(ush_correct) < -50 then
			set(ush_correct, -50)
			end
			
end

function onAirportLoaded()

	if get(startup_running) == 1 then
		set(ks_8_sw, 1)
		set(ks8_heat_sw, 1)
		set(giro_stab_course_main_sw, 1)
		set(giro_stab_course_reserv_sw, 1)
		set(cgv_control_sw, 1)
		set(dg_drift_ele_deg, math.random(10, 110)) 
		set(dg_drift_ele2_deg, math.random(10, 110))
	else set(ks_8_sw, 0)
		set(ks8_heat_sw, 0)
		set(giro_stab_course_main_sw, 0)
		set(giro_stab_course_reserv_sw, 0)
		set(cgv_control_sw, 0)
	end

end
