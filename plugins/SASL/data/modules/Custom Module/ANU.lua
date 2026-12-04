                           --phi = roll, psi = heading, the = pitch
--dr_f("run_time", "sim/time/total_running_time_sec")
--dr_f("gravity_mss", "sim/weather/gravity_mss")
--dr_f("true_heading", "sim/flightmodel/position/psi") --The true heading of the aircraft in degrees from the Z axis 
--dr_f("fact_heading", "sim/flightmodel/position/hpath") --The heading the aircraft actually flies. (hpath+beta=psi) ФЗМПУ
--dr_f("fact_pitch", "sim/flightmodel2/position/vpath")--The pitch the aircraft actually flies. (vpath+alpha=theta) Факт тангаж относит земли: тангаж+УА
--dr_f("mag_variation", "sim/flightmodel/position/magnetic_variation")	--The local magnetic variation
--dr_f("alt_grnd_level", "sim/flightmodel/position/y_agl") --hight Above Ground Level
--Cdref("map_angle", "cust/t134/instruments/map_angle")
Cdr_i("map_angle_true", "cust/t134/instruments/map_angle_true")
Cdref("nas_c_needle", "cust/t134/instruments/nas_c_needle")
Cdref("nas_b_needle", "cust/t134/instruments/nas_b_needle")
Cdref("nas_c_set", "cust/t134/instruments/nas_c_set")
Cdref("nas_b_set", "cust/t134/instruments/nas_b_set")
Cdref("nas_c_coord", "cust/t134/instruments/nas_c_coord")
Cdref("nas_b_coord", "cust/t134/instruments/nas_b_coord")
Cdr_i("nas_count_on", "cust/t134/instruments/nas_count_on")
--Cdr_i("SAU_on", "cust/t134/instruments/SAU_on")  in ap.lua
Cdref("LBU_needle", "cust/t134/instruments/LBU_needle")
Cdref("LBU_set", "cust/t134/instruments/LBU_set")
Cdref("LBU_course_correction", "cust/t134/instruments/LBU_course_correction")
Cdr_i("ap_anu_knob_anim", "cust/t134/instruments/ap_anu_knob_anim")
Cdref("zk_to_AP", "cust/t134/instruments/zk_to_AP")
Cdref("lbu_coord_counter", "cust/t134/instruments/lbu_coord_counter")
Cdr_i("SAU_on_knob", "cust/t134/instruments/SAU_on_knob")

button = sasl.al.loadSample ("sounds/button.wav")
rot_click = sasl.al.loadSample ("sounds/rot_click.wav")

local lbu_setting_neg = 0
local lbu_setting_pos = 0

createCommand("SCS/t134/commands/ap_anu_on", "AP-ANU mode on")
ap_anu_on = findCommand("SCS/t134/commands/ap_anu_on")
hdng_mode = findCommand("sim/autopilot/heading")
function ap_anu_on_mode(phase)
  if 0 == phase then
    set(ap_anu_knob_anim, 1)
    sasl.al.playSample(button, false)
    sasl.al.setSampleGain (button, 250)
  end
  if 1 == phase then
    if get(SAU_on) == 1 and get(nas_count_on) == 1 and get(heading_status) == 0 and get(autopilot_mode) == 2 then
      set(ap_anu_status, 1)
        commandOnce(hdng_mode)            -- только если зк спвор нах-ся в 0!
    end
  end
  if 2 == phase then
    set(ap_anu_knob_anim, 0)
    sasl.al.playSample(button, false)
    sasl.al.setSampleGain (button, 250)
  end
   return 0
end
registerCommandHandler(ap_anu_on, 1, ap_anu_on_mode)

createCommand("SCS/t134/commands/set_nas_c_zero", "Set counter NAS C needle to zero")
set_nas_c_zero = findCommand("SCS/t134/commands/set_nas_c_zero")
function set_nas_c_needle_zero(phase)
  if 1 == phase then
    set(nas_c_needle, 0)
    set(nas_c_set, 0)
    set(nas_c_coord, 0)
  end

   return 0
end
registerCommandHandler(set_nas_c_zero, 1, set_nas_c_needle_zero)

createCommand("SCS/t134/commands/set_nas_b_zero", "Set counter NAS B needle to zero")
set_nas_b_zero = findCommand("SCS/t134/commands/set_nas_b_zero")
function set_nas_B_needle_zero(phase)
  if 1 == phase then
    set(nas_b_needle, 0)
    set(nas_b_set, 0)
    set(nas_b_coord, 0)
  end

   return 0
end
registerCommandHandler(set_nas_b_zero, 1, set_nas_B_needle_zero)

createCommand("SCS/t134/commands/set_nas_c_coord_pos", "Set counter NAS C needle positive")
set_nas_c_coord_pos = findCommand("SCS/t134/commands/set_nas_c_coord_pos")
function set_nas_C_pos(phase)
  if 1 == phase then
    set(nas_c_coord, get(nas_c_coord) + 1)    
    sasl.al.playSample(rot_click, false)
    sasl.al.setSampleGain (rot_click, 250)
  end

   return 0
end
registerCommandHandler(set_nas_c_coord_pos, 1, set_nas_C_pos)

createCommand("SCS/t134/commands/set_nas_c_coord_neg", "Set counter NAS C needle negative")
set_nas_c_coord_neg = findCommand("SCS/t134/commands/set_nas_c_coord_neg")
function set_nas_C_neg(phase)
  if 1 == phase then
    set(nas_c_coord, get(nas_c_coord) - 1)
    sasl.al.playSample(rot_click, false)
    sasl.al.setSampleGain (rot_click, 250)
  end

   return 0
end
registerCommandHandler(set_nas_c_coord_neg, 1, set_nas_C_neg)


createCommand("SCS/t134/commands/set_nas_b_coord_pos", "Set counter NAS B needle positive")
set_nas_b_coord_pos = findCommand("SCS/t134/commands/set_nas_b_coord_pos")
function set_nas_B_pos(phase)
  if 1 == phase then
    set(nas_b_coord, get(nas_b_coord) + 1)
    sasl.al.playSample(rot_click, false)
    sasl.al.setSampleGain (rot_click, 250)
  end

   return 0
end
registerCommandHandler(set_nas_b_coord_pos, 1, set_nas_B_pos)

createCommand("SCS/t134/commands/set_nas_b_coord_neg", "Set counter NAS B needle negative")
set_nas_b_coord_neg = findCommand("SCS/t134/commands/set_nas_b_coord_neg")
function set_nas_B_neg(phase)
  if 1 == phase then
    set(nas_b_coord, get(nas_b_coord) - 1)
    sasl.al.playSample(rot_click, false)
    sasl.al.setSampleGain (rot_click, 250)
  end

   return 0
end
registerCommandHandler(set_nas_b_coord_neg, 1, set_nas_B_neg)


createCommand("SCS/t134/commands/set_LBU_coord_pos", "Set LBU needle positive")
set_LBU_coord_pos = findCommand("SCS/t134/commands/set_LBU_coord_pos")

function set_lbu_pos(phase)
  if 1 == phase then
    set(lbu_coord_counter, get(lbu_coord_counter) + 0.25) --1
    if get(lbu_coord_counter) > -1 and get(lbu_coord_counter) < 0 then
      set(lbu_coord_counter, 0)
    end
    if get(lbu_coord_counter) < 25 then
      sasl.al.playSample(rot_click, false)
      sasl.al.setSampleGain (rot_click, 250)
    end
  end

   return 0
end
registerCommandHandler(set_LBU_coord_pos, 1, set_lbu_pos)

createCommand("SCS/t134/commands/set_LBU_coord_neg", "Set LBU needle negative")
set_LBU_coord_neg = findCommand("SCS/t134/commands/set_LBU_coord_neg")

function set_lbu_neg(phase)
  if 1 == phase then
    set(lbu_coord_counter, get(lbu_coord_counter) - 0.25) --1
    if get(lbu_coord_counter) < 1 and get(lbu_coord_counter) > 0 then
      set(lbu_coord_counter, 0)
    end
    if get(lbu_coord_counter) > -25 then
      sasl.al.playSample(rot_click, false)
      sasl.al.setSampleGain (rot_click, 250)
    end
  end

   return 0
end
registerCommandHandler(set_LBU_coord_neg, 1, set_lbu_neg)


createCommand("SCS/t134/commands/set_map_angle_pos", "Set map angle positive")
set_map_angle_pos = findCommand("SCS/t134/commands/set_map_angle_pos")
function set_mAngle_pos(phase)
  if 1 == phase then
    set(map_angle, get(map_angle) + 0.5) --1
    --[[if get(map_angle) > 360 then
      set(map_angle, math.abs( 360 - get(map_angle)) )
    end--]]
      sasl.al.playSample(rot_click, false)
      sasl.al.setSampleGain (rot_click, 250)
  end

   return 0
end
registerCommandHandler(set_map_angle_pos, 1, set_mAngle_pos)

createCommand("SCS/t134/commands/set_map_angle_neg", "Set map angle negative")
set_map_angle_neg = findCommand("SCS/t134/commands/set_map_angle_neg")
function set_mAngle_neg(phase)
  if 1 == phase then
    set(map_angle, get(map_angle) - 0.5) -- 1
     --[[if get(map_angle) < -360 then
      set(map_angle, 360 + get(map_angle))
    end--]]
      sasl.al.playSample(rot_click, false)
      sasl.al.setSampleGain (rot_click, 250)
  end

   return 0
end
registerCommandHandler(set_map_angle_neg, 1, set_mAngle_neg)

createCommand("SCS/t134/commands/set_SAU_ON", "Set SAU on")
set_SAU_ON = findCommand("SCS/t134/commands/set_SAU_ON")
heading_mode = findCommand("sim/autopilot/heading")
function set_SAU_ON_func(phase)
  if 0 == phase then
    sasl.al.playSample(rot_click, false)
    if get(SAU_on_knob) == 0 then
      set(SAU_on_knob, 1)
      else set(SAU_on_knob, 0) 
    end
  end
  if 1 == phase then

    if get(electro_main_network_flag) == 1 and get(po_4500_main_power) > 113 then
      if get(SAU_on_knob) == 0 then
        set(SAU_on, 0)
        set(ap_anu_status, 0)
        if get(heading_status) > 0 then
          commandOnce(heading_mode)
        end
      else set(SAU_on, 1)
      end
    end
  end
   return 0
end
registerCommandHandler(set_SAU_ON, 1, set_SAU_ON_func)

createCommand("SCS/t134/commands/nas1_2d_toggle", "NAS 1 2d panel toggle")
nas1_2d_toggle = findCommand("SCS/t134/commands/nas1_2d_toggle")
function nas1_2d_tog(phase)
  if 2 == phase then
    show_hide()
  end
   return 0
end
registerCommandHandler(nas1_2d_toggle, 1, nas1_2d_tog)

createCommand("SCS/t134/commands/lbu_coord_counter_setzero", "LBU counter set 0")
lbu_coord_counter_setzero = findCommand("SCS/t134/commands/lbu_coord_counter_setzero")
function lbu_crd_cntr_setzero(phase)
  if 1 == phase then
    set(lbu_coord_counter, 0)
  end
   return 0
end
registerCommandHandler(lbu_coord_counter_setzero, 1, lbu_crd_cntr_setzero)

local fork = 0
--local timer = get(run_time)
local spd_rol_cf = 0
local tru_aspeed_mps = 0
local crs_cor_rad = 0
--[[
local bur = 0
local turn_corn = 0
local lur = 0--]]

local correct_befor = 0
local count_LBU = 0

    
function update()

if get(lbu_coord_counter) > 0 and get(lbu_coord_counter) < 0.5 then
set(LBU_course_correction, 0)
end

if get(lbu_coord_counter) < 0 and get(lbu_coord_counter) > -0.5 then
set(LBU_course_correction, 0)
end

  if get(electro_main_network_flag) == 0 and get(po_4500_main_power) < 113 then
    set(SAU_on, 0) set(ap_anu_status, 0)
  end

    if get(lbu_coord_counter) > 25 then
      set(lbu_coord_counter, 25)
    elseif
      get(lbu_coord_counter) < -25 then
        set(lbu_coord_counter, -25)
    end

    if get(frame_rate_period) ~= 0 then
        if get(is_in_replay) ~= 1 then
          --[[interpolate_map_angle_anim = createLinearInterpolator({enter}, {exit}) 
          map_angle_tr = interpolateLinear (interpolate_map_angle_anim, get(map_angle))--]]

          if get(map_angle) < 0 then
            set(map_angle, math.abs( 360 + get(map_angle)) )
          elseif get(map_angle) == 0 then
            set(map_angle, 360)
          end

          --fork = ( (get(ks8_course) - get(trk_error))  * math.pi / 180) -- var3
          --fork = ( (get(ks8_course) + get(trk_error))  * math.pi / 180)  -- in radians - get(map_angle) ) var2
          fork = ( (get(ks8_course) + get(trk_error)) - get(map_angle) )  * math.pi / 180  -- in radians  ) var1
          --fork = ( (get(ks8_course)  - get(map_angle)) + get(trk_error) )  * math.pi / 180  -- var4
          --fork = get(trk_error) * -1
            set(nas_c_needle, get(nas_c_coord)) -- + get(nas_c_set))
            set(nas_b_needle, get(nas_b_coord)) -- + get(nas_b_set))

            set(LBU_needle, round(get(lbu_coord_counter), 2) ) -- дб с учетом поправки! 
            if get(LBU_needle) > 25 then
                set(LBU_needle, 25)
            elseif get(LBU_needle) < -25 then
                set(LBU_needle, -25)
            elseif get(LBU_needle) > 0 and get(LBU_needle) < 0.15 then
                set(LBU_needle, 0)
            elseif get(LBU_needle) < 0 and get(LBU_needle) > -0.15 then
                set(LBU_needle, 0)
            end

            if get(nas_count_on) == 1 and get(electro_main_network_flag) == 1 and get(po_4500_main_power) > 113 then
                
                tru_aspeed_mps = 0.278 * (get(true_airspeed_kts_pilot) * 1.852)

                if get(grspd) > 180 then
                    if get(roll_electric_deg_pilot) ~= 0 then
                        --spd_rol_cf = math.abs((tru_aspeed_mps * tru_aspeed_mps) / 9.81 * math.tan(math.rad(get(roll_electric_deg_pilot)))) / 100 -- R turn in km
                         spd_rol_cf = ((tru_aspeed_mps * tru_aspeed_mps) / 3.571 ) / 100 -- R with 20gr roll
                    else spd_rol_cf = 0.000000001
                    end

 --[[                   turn_corn = get(map_angle) - get(ks8_course)
                    if math.abs(turn_corn) > 5 then
                        bur = spd_rol_cf * math.tan(math.rad(turn_corn / 2)) * math.sin(math.rad(turn_corn))
                    else bur = 0
                    end
                    lur = spd_rol_cf * math.tan(math.rad(turn_corn / 2))--]]

                    if get(lbu_coord_counter) > 0 then
                        set(LBU_course_correction, get(LBU_course_correction) * -1)
                    end
                    if get(SAU_on) == 1 then
                       -- set(zk_to_AP, get(map_angle) + get(LBU_course_correction) ) -- var1
                        set(zk_to_AP, get(map_angle) + get(LBU_course_correction) +  (get(trk_error) * -1))
                      if get(zk_to_AP) > 360 then
                          set(zk_to_AP, get(zk_to_AP) - 360)
                      elseif get(zk_to_AP) < 0 then
                          set(zk_to_AP, get(zk_to_AP) + 360)
                      end

                      if math.abs(get(lbu_coord_counter)) <= 2*spd_rol_cf then  -- 2R turn
                          crs_cor_rad = math.acos(1 - math.abs((get(lbu_coord_counter)) / (2*spd_rol_cf)))
                      else crs_cor_rad = -1.571                     -- 90 deg in rad
                      end

                      --[[if crs_cor_rad > 0 and crs_cor_rad < 0.036 then
                        set(lbu_coord_counter, 0)
                      elseif crs_cor_rad < 0 and crs_cor_rad > -0.036 then
                        set(lbu_coord_counter, 0)
                      end--]]

                      if math.abs(get(ks8_course) - get(map_angle)) < 1 then
                        correct_befor = crs_cor_rad
                        --[[if crs_cor_rad > -0.05 and crs_cor_rad < 0.05 then
                          set(LBU_course_correction, 0)                            ----- все равно вихляет!!!!!!!!
                        end--]]
                      end

    

                     --[[ if crs_cor_rad == crs_cor_rad then
                        if get(lbu_coord_counter) <= 0.3 and get(lbu_coord_counter) >= -0.3 then
                          if crs_cor_rad > -0.05 and crs_cor_rad < 0.05 then
                            set(LBU_course_correction, 0)
                          else set(LBU_course_correction, math.deg(crs_cor_rad))
                          end
                        else set(LBU_course_correction, math.deg(math.max(correct_befor, crs_cor_rad)) )
                        end
                      end--]]
 
                      if crs_cor_rad == crs_cor_rad then                                
                        if get(lbu_coord_counter) <= 0.3 and get(lbu_coord_counter) >= -0.3 then
                          set(LBU_course_correction, math.deg(crs_cor_rad)  ) ------ ТЕСТ!!!!!!! мб * -1 - get(trk_error)
                        else set(LBU_course_correction, math.deg(math.max(correct_befor, crs_cor_rad)) )
                        end
                      end
                    --[[  if get(lbu_coord_counter) > 0 and get(lbu_coord_counter) < 0.5 then
                        set(LBU_course_correction, 0)
                      elseif get(lbu_coord_counter) < 0 and get(lbu_coord_counter) > -0.5 then
                        set(LBU_course_correction, 0)
                      end--]]
                      
                      set(heading_dial_deg_mag_pilot, get(zk_to_AP))
                    end
                    
                    set(nas_c_coord, get(nas_c_coord) + 
                      ( (math.cos(fork) * get(grspd)) * 
                      (get(frame_rate_period) - (get(frame_rate_period)*0.1531193)) / 3600*1.15077945) ) -- needle C in km
                    
                    set(nas_b_coord, get(nas_b_coord) + 
                      ( (math.sin(fork) * get(grspd)) * 
                      (get(frame_rate_period) - (get(frame_rate_period)*0.1531193)) / 3600*1.15077945) ) -- needle B  in km

                    set(lbu_coord_counter, get(lbu_coord_counter) + 
                      ( (math.sin(fork) * get(grspd)) * 
                      (get(frame_rate_period) - (get(frame_rate_period)*0.1531193)) / 3600*1.15077945) )
                
                end
            --else   --set(lbu_coord_counter, 0)--crs_cor_rad = 0 correct_befor = 0 
            end
   --[[ sasl.logInfo("-------------- LBU_course_correction : "..get(LBU_course_correction))
    sasl.logInfo("-------------------------------------------------------------------------------------------")
    sasl.logInfo("------+++++++ lbu_coord_counter : "..get(lbu_coord_counter))
    sasl.logInfo("-----++++++ crs_cor_rad> radians : "..crs_cor_rad)
    sasl.logInfo("++++++++++++++++++++++++++ fork : "..fork)
    sasl.logInfo("++++++++++++++++++++++++++ speed R turne : "..2*spd_rol_cf)--]]
        end
    end
end
