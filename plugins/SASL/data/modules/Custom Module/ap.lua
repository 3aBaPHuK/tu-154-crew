
dr_i("nav1_frequency_khz", "sim/cockpit2/radios/actuators/nav1_frequency_khz")
dr_i("nav1_frequency_Mhz", "sim/cockpit2/radios/actuators/nav1_frequency_Mhz")
dr_i("nav2_frequency_khz", "sim/cockpit2/radios/actuators/nav2_frequency_khz")
dr_i("nav2_frequency_Mhz", "sim/cockpit2/radios/actuators/nav2_frequency_Mhz")
--dr_i("is_in_replay", "sim/time/is_in_replay")
--dr_i("flight_director_mode", "sim/cockpit2/autopilot/flight_director_mode") -- Flight director mode, 0 is off, 1 is on, 2 is on with autopilot servos. Good for the FD swich.
dr_i("autopilot_mode", "sim/cockpit/autopilot/autopilot_mode")  -- The autopilot master mode (off=0, flight director=1, on=2)
--dr_i("mode_hnav", "sim/cockpit/autopilot/mode_hnav")  --	Localizer mode (off, armed, engaged). DEPRECATED
--dr_i("mode_gls", "sim/cockpit/autopilot/mode_gls") -- Glide-slope mode (off, armed, engaged). DEPRECATED
--dr_i("approach_status", "sim/cockpit2/autopilot/approach_status") --Autopilot approach status. 0=off,1=armed,2=captured whis g/s
dr_i("autopilot_state", "sim/cockpit/autopilot/autopilot_state") -- 164 modes prepere? 1048736 - hdg mode? 132 - all modes off?
--dr_f("vvi_dial_fpm", "sim/cockpit2/autopilot/vvi_dial_fpm") -- VVI commanded in FPM
dr_f("sync_hold_roll_deg", "sim/cockpit2/autopilot/sync_hold_roll_deg")
dr_f("sync_hold_pitch_deg", "sim/cockpit2/autopilot/sync_hold_pitch_deg")   -- Pitch-hold commanded in degrees up. Command set pitch
dr_f("pitch_electric_deg_pilot", "sim/cockpit2/gauges/indicators/pitch_electric_deg_pilot")  -- actual pitch
dr_i("vvi_status", "sim/cockpit2/autopilot/pitch_status")   -- Roll-hold commanded in degrees, pos. right.
dr_f("vertical_velocity", "sim/cockpit/autopilot/vertical_velocity")  --Vertical speed to hold
dr_i("nav_status", "sim/cockpit2/autopilot/nav_status")    --Autopilot Nav Status. 0=off,1=armed,2=captured 
dr_i("glideslope_status", "sim/cockpit2/autopilot/glideslope_status")  -- Autopilot glideslope status. 0=off,1=armed,2=captured
dr_i("heading_status", "sim/cockpit2/autopilot/heading_status")  -- Autopilot Heading Select Status. 0=off,1=armed,2=captured
--dr_f("yoke_pitch_ratio", "sim/joystick/yoke_pitch_ratio")
--dr_f("yoke_roll_ratio", "sim/joystick/yoke_roll_ratio")
dr_i("rel_servo_elev", "sim/operation/failures/rel_servo_elev") -- anop AP vert chnl (0/6)  
dr_i("rel_servo_ailn", "sim/operation/failures/rel_servo_ailn") -- anop AP hor chnl (0/6)
dr_i("rel_servo_rudd", "sim/operation/failures/rel_servo_rudd")          

dr_i("bank_angle_mode", "sim/cockpit2/autopilot/bank_angle_mode") -- Maximum bank angle mode, 0->6. Higher number is steeper allowable bank

--sim/cockpit2/autopilot/heading_hold_status -- Autopilot Heading Hold Status. 0=off,1=armed,2=captured
---------------- STU-134 --------------------------
Cdr_i("stu_onoff_sw", "cust/t134/instruments/stu_onoff_sw")
Cdr_i("stu_on", "cust/t134/instruments/stu_on")
--------------------------------------------------
Cdr_i("kbo_knob", "cust/t134/instruments/kbo_knob")  -- KBO anim.
dr_i("autopilot_disconnect", "sim/cockpit2/annunciators/autopilot_disconnect")


dr_i("autopilot_source", "sim/cockpit2/autopilot/autopilot_source")  -- ZK left\right of NKP-4
Cdr_i("ZK_to_NKP_LhRh", "cust/t134/instruments/ZK_to_NKP_LhRh")
Cdr_i("ap_anu_mode_light", "cust/t134/instruments/ap_anu_mode_light") -- in lightboards.lua
------------- modes and misc -------------
Cdr_i("SAU_on", "cust/t134/instruments/SAU_on")
Cdr_i("ap_anu_status", "cust/t134/instruments/ap_anu_status")
Cdref("vvi_set", "cust/t134/instruments/vvi_set")
Cdr_i("ap_off_flag", "cust/t134/instruments/ap_off_flag")
Cdr_i("ap_zkspvor_mode", "cust/t134/instruments/ap_zkspvor_mode")
Cdr_i("ap_onoff", "cust/t134/instruments/ap_onoff")
Cdr_i("ap_on_anim", "cust/t134/instruments/ap_on_anim")
Cdr_i("a_hld_anim", "cust/t134/instruments/a_hld_anim")
Cdr_i("a_hld_lamp", "cust/t134/instruments/a_hld_lamp")
Cdr_i("ap_board_l", "cust/t134/instruments/ap_board_l")  --- "бок" - roll lamp
Cdr_i("ap_board_r", "cust/t134/instruments/ap_board_r")   --- "прод" - pith lamp
Cdr_i("roll_set_zerro", "cust/t134/instruments/roll_set_zerro")
Cdref("set_left_right_turn", "cust/t134/instruments/set_left_right_turn")   -- left/right handle
--Cdr_i("set_right_turn", "cust/t134/instruments/set_right_turn")   -- left/right handle
Cdr_i("nav_state_anim", "cust/t134/instruments/nav_state_anim")
Cdr_i("gs_state_anim", "cust/t134/instruments/gs_state_anim")
Cdr_i("turn_knob", "cust/t134/instruments/turn_knob")
--Cdref("ap_vert_chnl", "cust/t134/instruments/ap_vert_chnl") -- yoke movement vert
--Cdref("ap_hor_chnl", "cust/t134/instruments/ap_hor_chnl") -- yoke movement hor
Cdr_i("ap_vert_chnl_off", "cust/t134/instruments/ap_vert_chnl_off") -- AP chnl off
Cdr_i("ap_hor_chnl_off", "cust/t134/instruments/ap_hor_chnl_off")  -- AP chnl off
              
               -------------- AT -------------------
Cdr_i("speed_set_pil_copil", "cust/t134/instruments/speed_set_pil_copil") --set pilot or copilot Airspeed hold bug: "уси лев/прав""
--Cdr_i("at_arm", "cust/t134/instruments/at_arm")
Cdr_i("at_on_anim", "cust/t134/instruments/at_on_anim") -- anim. knob
Cdr_i("at_power", "cust/t134/instruments/at_power")
Cdr_i("airspeed_hold_set", "cust/t134/instruments/airspeed_hold_set")
Cdref("airspd_set_bug_pilot", "cust/t134/instruments/airspd_set_bug_pilot")  ---red bug on gauge
Cdref("airspd_set_bug_COpilot", "cust/t134/instruments/airspd_set_bug_COpilot")  ---red bug on gauge
Cdr_i("at_spd_set_failure_flag", "cust/t134/instruments/at_spd_set_failure_flag") -- AT overspeed set flag 
dr_f("airspeed_kts_pilot", "sim/cockpit2/gauges/indicators/airspeed_kts_pilot")
dr_f("airspeed_kts_copilot", "sim/cockpit2/gauges/indicators/airspeed_kts_copilot")
dr_f("airspeed_dial_kts", "sim/cockpit2/autopilot/airspeed_dial_kts") -- Airspeed hold bug, show always in knots, even if the AP is in mach-hold mode
dr_i("autothrottle_enabled", "sim/cockpit2/autopilot/autothrottle_enabled") --Auto-throttle: 0=servos declutched (arm, hold), 1=airspeed hold, 2=N1 target hold, 3=retard, 4=reserved for future use
Cdr_i("anop_AT_lmp", "cust/t134/instruments/anop_AT_lmp")
Cdr_i("throt_knobs", "cust/t134/instruments/throt_knobs")
Cdr_i("goarround_test_mode", "cust/t134/instruments/goarround_test_mode")

dr_f_arr_get("joystick_axis_rud_1", "sim/joystick/joy_mapped_axis_value", 5)
dr_f_arr_get("joystick_axis_rud_2", "sim/joystick/joy_mapped_axis_value", 5)
Cdref("throtle_1_handle_pos_mem", "cust/t134/instruments/throtle_1_handle_pos_mem")
Cdref("throtle_2_handle_pos_mem", "cust/t134/instruments/throtle_2_handle_pos_mem")

dr_i("autothrottle_on_bool", "sim/cockpit2/autopilot/autothrottle_on")
---------------------------------------------------------------------------
dr_i("altitude_hold_status", "sim/cockpit2/autopilot/altitude_hold_status")

Cdr_i("ap_light_on_off", "cust/t134/instruments/ap_light_on_off")

dr_i("TOGA_status", "sim/cockpit2/autopilot/TOGA_status")
Cdr_i("nav_test_mode", "cust/t134/instruments/nav_test_mode")
Cdr_i("gs_test_mode", "cust/t134/instruments/gs_test_mode")
Cdr_i("ap_test_mode", "cust/t134/instruments/ap_test_mode")
Cdr_i("sht_b_anim", "cust/t134/instruments/sht_b_anim")
Cdr_i("sht_b_anim_2", "cust/t134/instruments/sht_b_anim_2")
dr_f("sync_hold_pitch_deg", "sim/cockpit2/autopilot/sync_hold_pitch_deg")
Cdr_i("ap_status", "cust/t134/test/ap_status")



rot_click = sasl.al.loadSample ("sounds/rot_click.wav")
tumbler = sasl.al.loadSample ("sounds/tumbler.wav")
autopilot_disco = sasl.al.loadSample ("sounds/autopilot_disco.wav")

sasl.al.setSampleGain (tumbler, 300)

--dr_i("backcourse_on", "sim/cockpit2/autopilot/backcourse_on")  -- Back course is armed, 0 or 1.
-- sim/cockpit2/autopilot/flight_director_pitch_deg  -- N ?
-- sim/cockpit2/autopilot/flight_director_roll_deg -- N ?
-- sim/cockpit/autopilot/flight_director_pitch -- The recommended pitch from the Flight Director. Use override_flightdir
-- sim/cockpit/autopilot/flight_director_roll -- The recommended roll from the Flight Director. Use override_flightdir

-- sim/aircraft/systems/fdir_needed_to_engage_servos -- If this is true, commands to engage the AP servos will be ignored if the FD is not on.
--[[sim/cockpit/autopilot/autopilot_state -- This is how much the user input has deflected the yoke in the cockpit, 
                                            in ratio, where -1.0 is full down, and 1.0 is full up.]]--

-- sim/cockpit2/switches/yaw_damper_on --
-- sim/cockpit2/switches/artificial_stability_on

-- sim/autopilot/pitch_sync 
-- sim/autopilot/wing_leveler

---- 
-- sim/autopilot/heading_up  -- set command
-- 
--ap_re_entry = findCommand("sim/autopilot/reentry")  -- Autopilot re-entry, reset all AP mods

button = sasl.al.loadSample ("sounds/button.wav")

local ap_pitch_off_flag = 0
local ap_roll_off_flag = 0
local servo_ailn_flag = 0
local servo_elev_flag = 0
local goarround_flag = 0
local kbo_stt_flag = 0
--local nav_test_mode = 0

     --[[ --]]
-------------- AP mode "2" knob ----------------------
createCommand("SCS/t134/commands/ap_onboard", "Engage AP")
ap_onboard = findCommand("SCS/t134/commands/ap_onboard")
set_nav = findCommand("sim/autopilot/NAV")
set_gs = findCommand("sim/autopilot/glide_slope")
heading_mode = findCommand("sim/autopilot/heading")
function ap_mode2(phase)
  if 0 == phase then
    set(ap_on_anim, 1)
    if get(nav_status) > 0  then
       commandOnce(set_nav)
    end
    if get(glideslope_status) > 0  then
        commandOnce(set_gs)
      end
      if get(heading_status) > 0 then 
        commandOnce(heading_mode)
      end
      if get(ap_anu_status) == 1 then
        set(ap_anu_status, 0)
      end
  end
  if 1 == phase then                                  -- and
    if get(pt_1500c_volt) > 35 and (get(ap_board_l) == 1 or get(ap_board_r) == 1) then
      set(autopilot_mode, 2) 
      set(sync_hold_pitch_deg, get(pitch_electric_deg_pilot))  ---- ????
      if get(nav_status) > 0  then --and get(ap_onoff) == 1
       commandOnce(set_nav)
      end
      if get(glideslope_status) > 0  then --and get(ap_onoff) == 1
        commandOnce(set_gs)
      end
      if get(heading_status) > 0 then 
        commandOnce(heading_mode)
      end
      if get(ap_anu_status) == 1 then
        set(ap_anu_status, 0)
      end
      if get(autopilot_mode) == 2 then
        if get(rel_servo_elev) == 6 then
          set(rel_servo_elev, 0)
        end
        if get(rel_servo_ailn) == 6 then
          set(rel_servo_ailn, 0) 
        end
        if get(rel_servo_rudd) == 6 then
          set(rel_servo_rudd, 0)
        end
      end
    end
  end
  if 2 == phase then
    set(ap_on_anim, 0)
  end
  return 1
end 
registerCommandHandler(ap_onboard, 1, ap_mode2)



createCommand("SCS/t134/commands/ap_offboard_1", "Disengage AP 1")
ap_offboard_1 = findCommand("SCS/t134/commands/ap_offboard_1")
set_nav = findCommand("sim/autopilot/NAV")
set_gs = findCommand("sim/autopilot/glide_slope")
heading_mode = findCommand("sim/autopilot/heading")
function ap_mode3(phase)
  if 0 == phase then
  set(sht_b_anim, 1)
      end
  if 1 == phase then                                  -- and
      set(autopilot_mode, 0) 
  end
  if 2 == phase then
    set(sht_b_anim, 0)
  end
  return 1
end 
registerCommandHandler(ap_offboard_1, 1, ap_mode3)

createCommand("SCS/t134/commands/ap_offboard_2", "Disengage AP 2")
ap_offboard_2 = findCommand("SCS/t134/commands/ap_offboard_2")
set_nav = findCommand("sim/autopilot/NAV")
set_gs = findCommand("sim/autopilot/glide_slope")
heading_mode = findCommand("sim/autopilot/heading")
function ap_mode4(phase)
  if 0 == phase then
  set(sht_b_anim_2, 1)
      end
  if 1 == phase then                                  -- and
      set(autopilot_mode, 0) 
  end
  if 2 == phase then
    set(sht_b_anim_2, 0)
  end
  return 1
end 
registerCommandHandler(ap_offboard_2, 1, ap_mode4)
    ------------- alt hold mode -------------

createCommand("SCS/t134/commands/alt_hold_mode", "Alt hold mode")
alt_hold_mode = findCommand("SCS/t134/commands/alt_hold_mode")
altitude_hold = findCommand("sim/autopilot/altitude_hold")
function alt_hold_comm(phase)
  if 0 == phase then
   if get(autopilot_mode) == 2 and get(ap_vert_chnl_off) == 1 then commandOnce(altitude_hold)
   end
   set(a_hld_anim, 1)
  end
  if 2 == phase then
    set(a_hld_anim, 0)
  end
    return 1
end
registerCommandHandler(alt_hold_mode, 1, alt_hold_comm)

        ------------ up/down mode ----------

createCommand("SCS/t134/commands/vvi_set_pos", "VVI set positive")
vvi_set_pos = findCommand("SCS/t134/commands/vvi_set_pos")
pitch_sync = findCommand("sim/autopilot/pitch_sync")
function v_spd_set_pos(phase)
  if 0 == phase then
      sasl.al.setSampleGain (rot_click, 250)
    if get(vvi_status) ~= 2 then 
      commandOnce(pitch_sync)
    end
  end
  if 1 == phase then
    sasl.al.playSample(rot_click, false)
    set(vvi_set, get(vvi_set) + 100)
	set(sync_hold_pitch_deg, get(sync_hold_pitch_deg) + 0.4)
     if get(vvi_set) > 3800 then 
      set(vvi_set, 3800) 
	  end
	  if get(sync_hold_pitch_deg) > 15 then
	  set(sync_hold_pitch_deg, 15)
      sasl.al.stopSample(rot_click)
    end
  end
  return 1
end

registerCommandHandler(vvi_set_pos, 1, v_spd_set_pos)

createCommand("SCS/t134/commands/vvi_set_neg", "VVI set negative")
vvi_set_neg = findCommand("SCS/t134/commands/vvi_set_neg")
pitch_sync = findCommand("sim/autopilot/pitch_sync")
function v_spd_set_neg(phase)
  if 0 == phase then
          sasl.al.setSampleGain (rot_click, 250)
    if get(vvi_status) ~= 2 then 
      commandOnce(pitch_sync)
    end
  end
  if 1 == phase then
    sasl.al.playSample(rot_click, false)
    set(vvi_set, get(vvi_set) - 100)
	set(sync_hold_pitch_deg, get(sync_hold_pitch_deg) - 0.4)
    if get(vvi_set) < -3800 then 
      set(vvi_set, -3800)
	  end
	  if get(sync_hold_pitch_deg) < -15 then
	  set(sync_hold_pitch_deg, -15)
      sasl.al.stopSample(rot_click)
    end
  end
  return 1
end
registerCommandHandler(vvi_set_neg, 1, v_spd_set_neg)

     ---------------- NAV mode set ---------------

createCommand("SCS/t134/commands/nav_mode", "set nav mode")
nav_mode = findCommand("SCS/t134/commands/nav_mode")
function nav_comm(phase)
  if 0 == phase then
    if get(onground_any) == 0 then 
      if get(autopilot_mode) >= 1 and get(ap_onoff) == 1 and get(ap_zkspvor_mode) == 1 and get(nav_status) == 0 then
        commandOnce(set_nav)
      end
      if get(autopilot_mode) >= 1 and get(ap_onoff) == 1 and get(ap_zkspvor_mode) == 1 and get(glideslope_status) == 0 then
        commandOnce(set_gs)
      end
    else
      if get(ap_zkspvor_mode) == 1 then
        set(nav_test_mode, 1)
      end
    end
   set(nav_state_anim, 1)
  end
  if 1 == phase then
    if get(ap_zkspvor_mode) == -1 and get(autopilot_mode) >= 1 and get(heading_status) == 0 then
      commandOnce(heading_mode)
    end
    if get(ap_anu_status) == 1 and get(autopilot_mode) >= 1 and get(heading_status) > 0 then
      set(SAU_on, 0) set(ap_anu_status, 0)
      commandOnce(heading_mode)
    end
  end
  if 2 == phase then
    set(nav_state_anim, 0)
  end
 return 1
end
registerCommandHandler(nav_mode, 1, nav_comm)

     ---------------- G/S mode set ---------------

createCommand("SCS/t134/commands/gs_mode", "set G/S mode")  
gs_mode = findCommand("SCS/t134/commands/gs_mode")
function gs_comm(phase)
  if 0 == phase then
    if get(onground_any) == 0 then  
      if get(autopilot_mode) <= 1 and get(ap_onoff) == 1 and get(ap_zkspvor_mode) == 1 and get(glideslope_status) == 0 then 
        commandOnce(set_gs) 
      end
    else
      if get(ap_zkspvor_mode) == 1 then
        set(gs_test_mode, 1)
      end
    end
   set(gs_state_anim, 1)
  end
  if 2 == phase then
    set(gs_state_anim, 0)
  end
 return 1
end
registerCommandHandler(gs_mode, 1, gs_comm)

    ------------ zkvormode ---------------------

createCommand("SCS/t134/commands/vor_mode", "set vor mode")  
vor_mode = findCommand("SCS/t134/commands/vor_mode")
function set_vor_mode(phase)
  if 0 == phase then
    if get(ap_zkspvor_mode) == 0 then 
      set(ap_zkspvor_mode, 1)           --- animation
    elseif get(ap_zkspvor_mode) == -1 then 
        set(ap_zkspvor_mode, 0)
    end
  end
  if 1 == phase then
    if get(ap_onoff) == 1 and get(ap_board_l) > 0 and get(ap_board_r) > 0 then
      if  get(ap_zkspvor_mode) == 1 and get(autopilot_mode) == 1 and get(nav_status) == 0 then --- director mode - auto arm nav mode
        commandOnce(set_nav)
      elseif get(ap_zkspvor_mode) == 1 and get(autopilot_mode) == 2 and get(nav_status) == 1 then
        commandOnce(set_nav)                            -- ap on (servos on) - nav mode disarm and should be armed after push "КУРС" button                                                        
      end
      if get(ap_zkspvor_mode) == 1 and get(autopilot_mode) >= 1 and get(glideslope_status) == 0 then --- any mode - derector or ap on, gs mode auto set  
          commandOnce(set_gs)                                     
      end
      if get(ap_zkspvor_mode) == 0 and get(autopilot_mode) >= 1 and get(heading_status) > 0 and get(ap_anu_status) == 0 then 
        commandOnce(heading_mode)                                                                   -------------- ????????????  
      end
    end
    if get(ap_zkspvor_mode) == 0 then
      set(gs_test_mode, 0)  
    end
  end
 return 1 
end
registerCommandHandler(vor_mode, 1, set_vor_mode)

createCommand("SCS/t134/commands/zk_mode", "set zk mode")  
zk_mode = findCommand("SCS/t134/commands/zk_mode")
function set_zk_mode(phase)
  if 0 == phase then
    if get(ap_zkspvor_mode) == 0 then
     set(ap_zkspvor_mode, -1)
    elseif get(ap_zkspvor_mode) == 1 then
     set(ap_zkspvor_mode, 0)
    end

  end
  if 1 == phase then
    set(gs_test_mode, 0)
    if get(ap_onoff) == 1 then
      if get(ap_zkspvor_mode) == -1 and get(heading_status) == 0 and get(autopilot_mode) == 1 and get(ap_anu_status) == 0 then 
        commandOnce(heading_mode)
      elseif get(ap_zkspvor_mode) == -1 and get(heading_status) > 0 and get(autopilot_mode) == 2 and get(ap_anu_status) == 0 then
        commandOnce(heading_mode)
      end
      if get(ap_zkspvor_mode) == 0 and get(nav_status) > 0 and get(ap_anu_status) == 0 then
      commandOnce(set_nav) 
      elseif get(ap_zkspvor_mode) == 0 and get(glideslope_status) > 0 and get(ap_anu_status) == 0 then
        commandOnce(set_gs)
      end
    --if get(ap_zkspvor_mode) == 0 and get(heading_status) > 0 then
     -- commandOnce(heading_mode)
    end 
  end
 return 1 
end
registerCommandHandler(zk_mode, 1, set_zk_mode)

   ---------------- AT --------------------

createCommand("SCS/t134/commands/at_on", "autothrottle on")
at_on = findCommand("SCS/t134/commands/at_on")
autothrottle_on = findCommand("sim/autopilot/autothrottle_on")
function autothrottle_arm(phase)
  if 0 == phase then
    sasl.al.playSample(button, false)
    set(at_on_anim, 1)
    if get(pt_1500c_volt) > 35 then 
      if get(onground_any) == 0 and get(ENGN_running_LH) == 1 and get(ENGN_running_RH) == 1 then
        if get(at_power) == 1 and get(autopilot_mode) == 0  then --and get(at_spd_set_failure_flag) == 0
          set(autopilot_mode, 1)
          set(at_spd_set_failure_flag, 0)
          commandOnce(autothrottle_on)
          if get(anop_AT_lmp) == 1 then
            set(anop_AT_lmp, 0)
          end 
        elseif get(at_power) == 1 and get(autopilot_mode) > 0  then --and get(at_spd_set_failure_flag) == 0
          set(at_spd_set_failure_flag, 0)
         -- set(airspeed_dial_kts, get(airspeed_kts_pilot))
          commandOnce(autothrottle_on)
          if get(anop_AT_lmp) == 1 then
            set(anop_AT_lmp, 0)
          end
        end
      else
        if get(at_power) == 1 then  
          set(autothrottle_enabled, 3) 
        else
          set(autothrottle_enabled, 0)
        end
      end
    else set(autothrottle_enabled, 0) 
    end
  end
  if 1 == phase then
    if get(autothrottle_enabled) == 1 and get(at_spd_set_failure_flag) == 1 then
      commandOnce(autothrottle_on)
    end
    set(throtle_1_handle_pos_mem, get(joystick_axis_rud_1))
    set(throtle_2_handle_pos_mem, get(joystick_axis_rud_2))
  end
  if 2 == phase then
    sasl.al.playSample(button, false)
    set(at_on_anim, 0)
  end
   return 1 
end
registerCommandHandler(at_on, 1, autothrottle_arm)

  ----------------- AT speed set ----------------
createCommand("SCS/t134/commands/airspeed_set_hold_up", "set up airspeed to hold")
airspeed_set_hold_up = findCommand("SCS/t134/commands/airspeed_set_hold_up")
airspeed_up = findCommand("sim/autopilot/airspeed_up")
function at_speed_up(phase)
  if 0 == phase then
    sasl.al.playSample(tumbler, false)
    set(airspeed_hold_set, 1)
  end
  if 1 == phase then
    --sasl.al.stopSample(rot_click)
    if get(at_power) == 1 and get(autothrottle_enabled) == 1 then 
      if get(speed_set_pil_copil) == 0 then
        set(airspd_set_bug_pilot, get(airspd_set_bug_pilot) + 0.1)
      else
        set(airspd_set_bug_COpilot, get(airspd_set_bug_COpilot) + 0.1)
      end
    end
  end
  if 2 == phase then
    sasl.al.playSample(tumbler, false)
    set(airspeed_hold_set, 0)
  end
   return 1 
end
registerCommandHandler(airspeed_set_hold_up, 1, at_speed_up)

createCommand("SCS/t134/commands/airspeed_set_hold_down", "set down airspeed to hold")
airspeed_set_hold_down = findCommand("SCS/t134/commands/airspeed_set_hold_down")
airspeed_down = findCommand("sim/autopilot/airspeed_down")
function at_speed_down(phase)
  if 0 == phase then
    sasl.al.playSample(tumbler, false)
    --sasl.al.stopSample(rot_click)
    set(airspeed_hold_set, -1) 
  end
  if 1 == phase then
    if get(at_power) == 1 and get(autothrottle_enabled) == 1 then
      if get(speed_set_pil_copil) == 0 then
        set(airspd_set_bug_pilot, get(airspd_set_bug_pilot) - 0.1)
      else
        set(airspd_set_bug_COpilot, get(airspd_set_bug_COpilot) - 0.1)
      end 
      if get(airspd_set_bug_pilot) < 0 then 
        set(airspd_set_bug_pilot, 0) 
      end
      if get(airspd_set_bug_COpilot) < 0 then 
        set(airspd_set_bug_COpilot, 0) 
      end
    end
  end
  if 2 == phase then
    sasl.al.playSample(tumbler, false)
    set(airspeed_hold_set, 0)
  end
   return 1 
end
registerCommandHandler(airspeed_set_hold_down, 1, at_speed_down)

  ------------------------ "Разворот" knob ---------------------
  createCommand("SCS/t134/commands/turn_rate_knob", "knob of the turn rate weel")
  turn_rate_knob = findCommand("SCS/t134/commands/turn_rate_knob")
  function turn_rate_knob_func(phase)
    if 0 == phase then
      set(turn_knob, 1)
    end
    if 1 == phase then
      set(gs_test_mode, 0)
      if get(nav_status) > 0  then --and get(ap_onoff) == 1
       commandOnce(set_nav)
      end
      if get(glideslope_status) > 0  then --and get(ap_onoff) == 1
        commandOnce(set_gs)
      end
      if get(heading_status) > 0 then 
        commandOnce(heading_mode)
      end
      if get(ap_anu_status) == 1 then
        set(ap_anu_status, 0)
      end
      if get(SAU_on) == 1 then
        set(SAU_on, 0)
      end
    end
    if 2 == phase then
      set(turn_knob, 0)
    end
    return 1
  end
registerCommandHandler(turn_rate_knob, 1, turn_rate_knob_func)

      -------------- left/right mode ------------

createCommand("SCS/t134/commands/roll_left", "roll set left bank")
roll_left = findCommand("SCS/t134/commands/roll_left")
function com_roll_left(phase)
  if 0 == phase then
    --set(turn_knob, 1)
    sasl.al.setSampleGain (rot_click, 250)
  end
  if 1 == phase then

	if get(ap_vtopil) == 1 then
	    sasl.al.playSample(rot_click, false)
    set(set_left_right_turn, get(set_left_right_turn) - 0.5)
	end
    if get(set_left_right_turn) < -18 and get(ap_vtopil) == 1 then
      set(set_left_right_turn, -18)
      sasl.al.stopSample(rot_click)
    end
    if get(nav_status) > 0 and get(ap_onoff) >= 1 then
     commandOnce(set_nav)
    end
    if get(glideslope_status) > 0 and get(ap_onoff) >= 1 then
      commandOnce(set_gs)
    end
    if get(heading_status) > 0 then 
     commandOnce(heading_mode)
    end
		if get(ap_vtopil) == 2 then
		sasl.al.playSample(rot_click, false)
    set(set_left_right_turn, get(set_left_right_turn) - 0.5)
	end
    if get(set_left_right_turn) < -26 and get(ap_vtopil) == 2  then
      set(set_left_right_turn, -26)
      sasl.al.stopSample(rot_click)
    end
	
  end
  if 2 == phase then
set(ap_status, 0)
  end
  return 1
end
registerCommandHandler(roll_left, 1, com_roll_left)

createCommand("SCS/t134/commands/roll_right", "roll set right bank")
roll_right = findCommand("SCS/t134/commands/roll_right")
function com_roll_right(phase)
  if 0 == phase then
   -- set(turn_knob, 1)
    sasl.al.setSampleGain (rot_click, 250)
  end
  if 1 == phase then

	if get(ap_vtopil) == 1 then
	    sasl.al.playSample(rot_click, false)
    set(set_left_right_turn, get(set_left_right_turn) + 0.5)
	end
    if get(set_left_right_turn) > 18 and get(ap_vtopil) == 1 then
      set(set_left_right_turn, 18)
      sasl.al.stopSample(rot_click)
    end
    if get(nav_status) > 0 and get(ap_onoff) >= 1 then
      commandOnce(set_nav)
    end
    if get(glideslope_status) > 0 and get(ap_onoff) >= 1 then
      commandOnce(set_gs)
    end
    if get(heading_status) > 0 then 
     commandOnce(heading_mode)
    end
		if get(ap_vtopil) == 2 then
		sasl.al.playSample(rot_click, false)
    set(set_left_right_turn, get(set_left_right_turn) + 0.5)
	end
    if get(set_left_right_turn) > 26 and get(ap_vtopil) == 2 then
      set(set_left_right_turn, 26)
      sasl.al.stopSample(rot_click)
    end
  end
  if 2 == phase then
   --[[ if get(set_left_right_turn) == 0 then
      set(turn_knob, 0)
      --else set(turn_knob, 1)
    end--]]
  end
  return 1
end
registerCommandHandler(roll_right, 1, com_roll_right)

createCommand("SCS/t134/commands/roll_cent", "roll set center")
roll_cent = findCommand("SCS/t134/commands/roll_cent")
function com_roll_cent(phase)
  if 0 == phase then
   -- set(turn_knob, 1)
    sasl.al.setSampleGain (rot_click, 250)
  end
  if 1 == phase then
    sasl.al.playSample(rot_click, false)
    set(set_left_right_turn, 0)
    if get(set_left_right_turn) > 25 then
      set(set_left_right_turn, 25)
      sasl.al.stopSample(rot_click)
    end
    if get(nav_status) > 0 and get(ap_onoff) >= 1 then
      commandOnce(set_nav)
    end
    if get(glideslope_status) > 0 and get(ap_onoff) >= 1 then
      commandOnce(set_gs)
    end
    if get(heading_status) > 0 then 
     commandOnce(heading_mode)
    end
  end
  if 2 == phase then
   --[[ if get(set_left_right_turn) == 0 then
      set(turn_knob, 0)
      --else set(turn_knob, 1)
    end--]]
  end
  return 1
end
registerCommandHandler(roll_cent, 1, com_roll_cent)

createCommand("SCS/t134/commands/ap_left", "ap_left")
ap_left = findCommand("SCS/t134/commands/ap_left")
function com_ap_left(phase)
if 0 == phase then
 commandOnce(roll_left)
 end
 
 if get(set_left_right_turn) == 0 then
 set(ap_vtopil, 0)
 end
 
 if get(set_left_right_turn) > 1 or get(set_left_right_turn) < -1 then
 set(ap_vtopil, 1)
 end
 
  
 if get(set_left_right_turn) < -5 or get(set_left_right_turn) > 5 then
 set(ap_vtopil, 0)
 
  if get(set_left_right_turn) > 21 or get(set_left_right_turn) < -21 then
 set(ap_vtopil, 1)
 end
 
  if get(set_left_right_turn) > 25 or get(set_left_right_turn) < -25 then
 set(ap_vtopil, 0)
 end

 end
 
end
registerCommandHandler(ap_left, 0, com_ap_left) 

createCommand("SCS/t134/commands/ap_right", "ap_right")
ap_right = findCommand("SCS/t134/commands/ap_right")
function com_ap_right(phase)
if 0 == phase then
 commandOnce(roll_right)
 end
 
 if get(set_left_right_turn) == 0 then
 set(ap_vtopil, 0)
 end
 
 if get(set_left_right_turn) > 1 or get(set_left_right_turn) < -1 then
 set(ap_vtopil, 1)
 end
 
 if get(set_left_right_turn) < -5 or get(set_left_right_turn) > 5 then
 set(ap_vtopil, 0)
 end
 
   if get(set_left_right_turn) > 21 or get(set_left_right_turn) < -21 then
 set(ap_vtopil, 1)
 end
 
  if get(set_left_right_turn) > 25 or get(set_left_right_turn) < -25 then
 set(ap_vtopil, 0)
 end
 
end
registerCommandHandler(ap_right, 0, com_ap_right) 

createCommand("SCS/t134/commands/ap_both", "ap_both")
ap_both = findCommand("SCS/t134/commands/ap_both")
function com_ap_both (phase)
if 0 == phase then
 commandOnce(ap_h_chnl_off)
 commandOnce(ap_v_chnl_off)
 end
end
registerCommandHandler(ap_both, 0, com_ap_both) 


--------------- AP on/off -----------------------
  override_center = sasl.findCommand("sim/autopilot/override_center")
  nose_down_pitch_mode = sasl.findCommand("sim/autopilot/nose_down_pitch_mode")
  sasl.createCommand("SCS/t134/commands/ap_on_off", "turn ON AP in to mode 1")
  ap_on_off = sasl.findCommand("SCS/t134/commands/ap_on_off")
  function ap_onoff_func(phase)
    if phase == SASL_COMMAND_BEGIN then
      if get(ap_onoff) == 0 then
        set(ap_onoff, 1)
        set(ap_off_flag, 0)       -- for sound AP on|off, not use
        kbo_stt_flag = 0
      else 
        set(ap_onoff, 0)
        set(ap_off_flag, 1)
        set(rel_servo_elev, 0)
        set(rel_servo_ailn, 0)
        set(rel_servo_rudd, 0)
        set(gs_test_mode, 0)
        set(goarround_test_mode, 0)
      end
    end
    if phase == SASL_COMMAND_CONTINUE then
      if get(autopilot_mode) < 2 then
        commandOnce(override_center)
        commandOnce(nose_down_pitch_mode)
      end
    end
    if phase == SASL_COMMAND_END then
      if get(autopilot_mode) == 2 then
        set(rel_servo_elev, 0)
        set(rel_servo_ailn, 0)
        set(rel_servo_rudd, 0)
      end
      if get(altitude_hold_status) > 0 then
        commandOnce(altitude_hold)
      end
      if get(nav_status) == 2 then
        commandOnce(set_nav)
      end
      if get(glideslope_status) == 2 then
        commandOnce(set_gs)
      end
    end
      return 1
  end
sasl.registerCommandHandler(ap_on_off, 1, ap_onoff_func)

 ------------------ AP vert chnl off ---------------
  createCommand("SCS/t134/commands/ap_v_chnl_off", "on/off vert AP chnl")
  ap_v_chnl_off = findCommand("SCS/t134/commands/ap_v_chnl_off")
  function ap_v_chnl(phase)
    if 0 == phase then
      if get(ap_vert_chnl_off) == 0 then set(ap_vert_chnl_off, 1)
      else set(ap_vert_chnl_off, 0)
        set(gs_test_mode, 0)
      end
    end
    if 2 == phase then
      if get(autopilot_mode) == 1 then
        set(rel_servo_elev, 0)
      end
      if get(ap_vert_chnl_off) == 0 and get(altitude_hold_status) == 2 then
      commandOnce(altitude_hold)
      end 
    end
    return 1
  end
  registerCommandHandler(ap_v_chnl_off, 1, ap_v_chnl)

  -------------- AP hor chnl off --------------------
  createCommand("SCS/t134/commands/ap_h_chnl_off", "on/off hor AP chnl")
  ap_h_chnl_off = findCommand("SCS/t134/commands/ap_h_chnl_off")
  function ap_h_chnl(phase)
    if 0 == phase then
      if get(ap_hor_chnl_off) == 0 then set(ap_hor_chnl_off, 1)
        else set(ap_hor_chnl_off, 0)
      end
    end 
    if 2 == phase then
      if get(autopilot_mode) == 1 then
        set(rel_servo_ailn, 0)
        set(rel_servo_rudd, 0)
      end
      if get(ap_hor_chnl_off) == 0 then
        if get(nav_status) > 0 then commandOnce(set_nav)
        elseif get(glideslope_status) > 0 then commandOnce(set_gs) 
        elseif get(heading_status) > 0 then commandOnce(heading_mode)
        end 
      end
    end
    return 1
  end
  registerCommandHandler(ap_h_chnl_off, 1, ap_h_chnl)

---------------------- AP off knob -----------------------
  take_off_go_aroundCommand = sasl.findCommand ("sim/autopilot/take_off_go_around")
  sasl.createCommand("SCS/t134/commands/ap_off_knob", "turn OFF AP knob (KBO)")
  ap_off_knob = sasl.findCommand("SCS/t134/commands/ap_off_knob")
  autothrottle_off = sasl.findCommand("sim/autopilot/autothrottle_off")
  local at_off_fl = 0
  function ap_off_knob_func(phase)
    if phase == SASL_COMMAND_BEGIN then
      if get(kbo_knob) == 0 then
        set(kbo_knob, 1)
      end
      --at_off_flag = 1
      --set(at_spd_set_failure_flag, 1)
    end
    if phase == SASL_COMMAND_CONTINUE then
      if get(kbo_knob) == 1 and get(autopilot_mode) == 2 then
        set(autopilot_mode, 0)
        set(gs_test_mode, 0)
        set(nav_test_mode, 0)
        kbo_stt_flag = 1
        if get(altitude_hold_status) == 2 then 
          commandOnce(altitude_hold)
        end
        commandOnce(autothrottle_off)
       --[[ if get(TOGA_status) == 2 then
          sasl.commandOnce(take_off_go_aroundCommand)
        end--]]
      end
      if get(test_SVK_flag) == 0 then  
        set(anop_AT_lmp, 1)
      end
      at_off_fl = 1
    end
    if phase == SASL_COMMAND_END then
      set(kbo_knob, 0) 
      --set(at_spd_set_failure_flag, 0)
    end
      return 1
  end
sasl.registerCommandHandler(ap_off_knob, 1, ap_off_knob_func)



---------------------- Turn set zero -----------------------
 sasl.createCommand("SCS/t134/commands/ap_turn_set_zero", "AP turn rate set to zero")
  ap_turn_set_zero = sasl.findCommand("SCS/t134/commands/ap_turn_set_zero")
  function ap_turn_zero(phase)
    if phase == SASL_COMMAND_CONTINUE then
      set(roll_set_zerro, 1)
    end
    if phase == SASL_COMMAND_END then
      set(roll_set_zerro, 0)
    end
      return 1
  end
sasl.registerCommandHandler(ap_turn_set_zero, 1, ap_turn_zero)

----------------  -----------------------------

--------------------------------------------------------------------------------------------------------------
--[[set(rel_servo_elev, 6)
set(rel_servo_ailn, 6)--]]
set(airspd_set_bug_pilot, 0)


function update()

----АП ВТАПЛИВАНИЕ КРЕНА----

-- if get(ap_vtopil) == 1 then
 -- set(ap_vtopil_mode, get(ap_vtopil_mode) + 1)
-- end
 
-- if get(ap_vtopil_mode) > 2 then
 -- set(ap_vtopil_mode, 0)
-- end

-- if get(set_left_right_turn) ~= 0 and get(set_left_right_turn) > -20 and get(set_left_right_turn) < 20 then
 -- set(ap_vtopil_mode, 1)
-- end

-- if get(set_left_right_turn) ~= 0 and get(set_left_right_turn) > -45 and get(set_left_right_turn) < -20 then
 -- set(ap_vtopil_mode, 2)
-- end
 
-- if get(set_left_right_turn) ~= 0 and get(set_left_right_turn) > 20 and get(set_left_right_turn) < 45 then
 -- set(ap_vtopil_mode, 2)
-- end


----АП ВТАПЛИВАНИЕ КРЕНА----
  ----------------------- ------------------
    if get(ap_anu_mode_light) == 0 then
        set(autopilot_source, get(ZK_to_NKP_LhRh))
    else
        set(autopilot_source, 0)
    end

    if get(at_power) == 0 then
      set(autothrottle_enabled, 0)
    end
    if get(stu_onoff_sw) == 1 and get(pt_1500c_volt) > 35 then
      set(stu_on, 1)
    else 
      set(stu_on, 0)
    end

    if get(onground_any) == 1 and get(autopilot_mode) == 2 then
      set(ap_test_mode, 1)
    else
      set(ap_test_mode, 0)
    end

    if get(onground_any) == 0 or get(ap_onoff) == 0 or get(autopilot_mode) == 0 or get(ap_test_mode) == 0 then
      set(nav_test_mode, 0)
      set(gs_test_mode, 0)
    end

    if get(ap_test_mode) == 1 then
      set(nav_mode_light, get(nav_test_mode))
      if get(goarround_test_mode) == 0 then
        set(gs_mode_light, get(gs_test_mode))
      else
        set(gs_mode_light, 0)
      end
    end
  ---------------- AP test mode ------------------------------
  if get(ap_test_mode) == 1 then  
    if get(gs_test_mode) == 1 then
      if get(goarround_test_mode) == 0 then
        if get(nav1_power) == 1 and get(nav2_power) == 1 and get(autopilot_mode) == 2  then --and get(ap_onoff) == 1 and get(ap_zkspvor_mode) == 1
            if get(yoke_ptch_rat) > -1 then
              set(yoke_ptch_rat, get(yoke_ptch_rat) - 0.01)
            else
              set(yoke_ptch_rat, -1)
            end
        end
      else
        if get(nav1_power) == 1 and get(nav2_power) == 1 and get(autopilot_mode) == 2  then --and get(ap_onoff) == 1 and get(ap_zkspvor_mode) == 1
          if get(yoke_ptch_rat) < 1 then
            set(yoke_ptch_rat, get(yoke_ptch_rat) + 0.01)
          else
            set(yoke_ptch_rat, 1)
          end
        end
      end
    else
    --[[  if get(yoke_ptch_rat) - get(total_pitch_ratio) > 0.01 then
        set(yoke_ptch_rat, get(yoke_ptch_rat) - 0.005)
      elseif get(yoke_ptch_rat) - get(total_pitch_ratio) < -0.01 then
        set(yoke_ptch_rat, get(yoke_ptch_rat) + 0.005)
      else
        set(yoke_ptch_rat, get(total_pitch_ratio))
      end--]]
    end
  end  
  ---------------- Throtle Over force ------------------------
  if get(autothrottle_on_bool) == 1 then
    if (math.abs(get(joystick_axis_rud_1) - get(throtle_1_handle_pos_mem) ) > 0.1) or 
      (math.abs(get(joystick_axis_rud_2) - get(throtle_2_handle_pos_mem) ) > 0.1) then
      set(autothrottle_enabled, 0)
      set(anop_AT_lmp, 1)
      if get(frame_rate_period) ~= 0  and not sasl.al.isSamplePlaying(autopilot_disco) then --and get(autopilot_disconnect) ~= 1
        sasl.al.setSampleGain (autopilot_disco, 400)
        sasl.al.playSample(autopilot_disco)
      else sasl.al.pauseSample (autopilot_disco)
          sasl.al.stopSample(autopilot_disco)
      end 
    end
  end
             --------------- Go-arround ------------------
  if get(nav_test_mode) == 0 and get(gs_test_mode) == 0 then
    if get(pt_1500c_volt) > 35 and get(rel_servo_elev) == 0 and get(autopilot_mode) == 2
       and get(glideslope_status) > 0 then  -- and get(at_power) == 1
      goarround_flag = 1
    else goarround_flag = 0
    end
    if ( (get(throttle_ratio_1) + get(throttle_ratio_2) > 1.98) or get(throttle_ratio_all) == 1 ) and goarround_flag == 1 then
      sasl.commandOnce(take_off_go_aroundCommand)
      goarround_flag = 0
    end 
    elseif get(nav_test_mode) == 1 and get(gs_test_mode) == 1 then
      if get(pt_1500c_volt) > 35 and get(at_power) == 1 and 
        get(rel_servo_elev) == 0 and get(autopilot_mode) == 2 and get(glideslope_status) > 0 then  --
        goarround_flag = 1
      else goarround_flag = 0
      end
      if ((get(throttle_ratio_1) + get(throttle_ratio_2) > 1.98) or get(throttle_ratio_all) == 1 ) and goarround_flag == 1 then
        set(goarround_test_mode, 1)
        sasl.commandOnce(take_off_go_aroundCommand)
        goarround_flag = 0
      end
    end   
   --sasl.logInfo("goarround_flag : ".. goarround_flag)                    ----------------------------------
  
        if get(pt_1500c_volt) > 35 and get(stu_on) == 1 then
          if get(autopilot_mode) == 2 and get(altitude_hold_status) == 2 then set(a_hld_lamp, 1)
            else set(a_hld_lamp, 0)
          end
      	  if get(ap_onoff) == 1 and get(autopilot_mode) == 0 and kbo_stt_flag == 0 then 
            if get(ailstopper) == 0 then 
              set(autopilot_mode, 1)
            else
              set(autopilot_mode, 0)
            end
      	   elseif get(ap_onoff) == 0 and get(autothrottle_enabled) == 0 then 
            set(autopilot_mode, 0)
            elseif get(ap_onoff) == 0 and get(autothrottle_enabled) == 1 then 
            set(autopilot_mode, 1)
      	  end
        else set(a_hld_lamp, 0) set(autopilot_mode, 0) set(rel_servo_elev, 0) set(rel_servo_ailn, 0)
        end
        if get(autopilot_mode) == 2 then set(sync_hold_roll_deg, get(set_left_right_turn)) end
        if get(roll_set_zerro) == 1 then set(set_left_right_turn, 0) end -- ap roll set zero
        -- if get(autopilot_mode) == 2 then set(vertical_velocity, get(vvi_set)) end
                                 
            ------------------------- AT speed set -----------------------------------
        if get(at_power) == 1 then
          if get(stu_on) == 0 or get(pt_1500c_volt) < 36 or at_off_fl == 1 then
            set(at_spd_set_failure_flag, 1)
          end
          if get(speed_set_pil_copil) == 0 then  
            if get(autothrottle_enabled) == 1 and math.abs(get(airspd_set_bug_pilot) - get(airspeed_kts_pilot)) > 11 and get(test_SVK_flag) == 0 then
              set(at_spd_set_failure_flag, 1)
              set(anop_AT_lmp, 1)
            else set(at_spd_set_failure_flag, 0)
            end
          else
            if get(autothrottle_enabled) == 1 and math.abs(get(airspd_set_bug_COpilot) - get(airspeed_kts_copilot)) > 11 and get(test_SVK_flag) == 0 then
              set(at_spd_set_failure_flag, 1)
              set(anop_AT_lmp, 1)
            else set(at_spd_set_failure_flag, 0)
            end
          end
        else 
          if get(lamp_check_knob) == 0 and get(lamp_check_knob_RH) == 0 then
            set(at_spd_set_failure_flag, 1) 
            at_off_fl = 0
            set(anop_AT_lmp, 0)
          end
        end

          if get(at_power) == 1 and get(autothrottle_enabled) == 0 then 
            if get(speed_set_pil_copil) == 0 then  
              set(airspeed_dial_kts, get(airspd_set_bug_pilot))               
              if get(airspd_set_bug_pilot) < math.floor(get(airspeed_kts_pilot)) then
               set(airspd_set_bug_pilot, get(airspd_set_bug_pilot) + 2)
               else set(airspd_set_bug_pilot, get(airspeed_kts_pilot)) 
              end
            else
              if get(airspd_set_bug_pilot) > 0 then
                set(airspd_set_bug_pilot, get(airspd_set_bug_pilot) - 2)
              else
                set(airspd_set_bug_pilot, 0)
              end
            end
          elseif get(at_power) == 1 and get(autothrottle_enabled) == 1 then
              if get(speed_set_pil_copil) == 0 then  
                set(airspeed_dial_kts, get(airspd_set_bug_pilot))
              else
                if math.abs(get(airspeed_dial_kts) - get(airspd_set_bug_COpilot)) <= 1 then
                  set(airspeed_dial_kts, get(airspd_set_bug_COpilot))
                else
                  set(airspeed_dial_kts, get(airspd_set_bug_pilot))
                end
              end
          end

            if get(at_power) == 1 and get(autothrottle_enabled) == 0 then 
            if get(speed_set_pil_copil) == 1 then  
              set(airspeed_dial_kts, get(airspd_set_bug_COpilot))               
              if get(airspd_set_bug_COpilot) < math.floor(get(airspeed_kts_pilot)) then
               set(airspd_set_bug_COpilot, get(airspd_set_bug_COpilot) + 2)
               else set(airspd_set_bug_COpilot, get(airspeed_kts_pilot)) 
              end
            else
              if get(airspd_set_bug_COpilot) > 0 then
                set(airspd_set_bug_COpilot, get(airspd_set_bug_COpilot) - 2)
              else
                set(airspd_set_bug_COpilot, 0)
              end
            end
          elseif get(at_power) == 1 and get(autothrottle_enabled) == 1 then
              if get(speed_set_pil_copil) == 1 then  
                set(airspeed_dial_kts, get(airspd_set_bug_COpilot))
              else
                if math.abs(get(airspeed_dial_kts) - get(airspd_set_bug_pilot)) <= 1 then
                  set(airspeed_dial_kts, get(airspd_set_bug_pilot))
                else
                  set(airspeed_dial_kts, get(airspd_set_bug_COpilot))
                end
              end
          end

          if get(at_power) == 0 and get(autothrottle_enabled) == 0 then
              set(airspeed_dial_kts, 0)
            if get(airspd_set_bug_pilot) > 0 then
             set(airspd_set_bug_pilot, get(airspd_set_bug_pilot) - 2)
            else set(airspd_set_bug_pilot, 0) 
            end
            if get(airspd_set_bug_COpilot) > 0 then
             set(airspd_set_bug_COpilot, get(airspd_set_bug_COpilot) - 2)
            else set(airspd_set_bug_COpilot, 0) 
            end
          end

        if (get(frame_rate_period) ~= 0 or get(is_in_replay) ~= 1) then  
          if get(autothrottle_enabled) == 1 and get(at_spd_set_failure_flag) == 1 then
            set(autothrottle_enabled, 0)
            if get(frame_rate_period) ~= 0 and get(autopilot_disconnect) ~= 1 and 
              not sasl.al.isSamplePlaying(autopilot_disco) then
                sasl.al.setSampleGain (autopilot_disco, 400)
            sasl.al.playSample(autopilot_disco)
            else sasl.al.pauseSample (autopilot_disco)
              sasl.al.stopSample(autopilot_disco)
            end 
          end
        end
        ------------------ AP hor and vert chanel ----------------------------

      if get(autopilot_mode) > 0 then
        if get(ap_hor_chnl_off) == 0 then
          set(rel_servo_ailn, 6)
          set(rel_servo_rudd, 6)
        end
        if get(ap_vert_chnl_off) == 0 then
          set(rel_servo_elev, 6)
        end
      end
      if get(rel_servo_ailn) == 6 and get(rel_servo_elev) == 6 then
        set(autopilot_mode, 1)
      end
                               ------- AP lamps -------
      if get(pt_1500c_volt) > 35 and get(stu_on) == 1 then
        if get(ap_onoff) == 0 or get(autopilot_mode) == 0 or 
          get(rel_servo_ailn) == 6 or get(rel_servo_rudd) == 6 or kbo_stt_flag == 1 then 
          set(ap_board_l, 0)                                                                         -- off
          servo_ailn_flag = 0                                                                    
        elseif get(ap_onoff) == 1 and get(rel_servo_ailn) == 0 and 
          get(rel_servo_rudd) == 0 and get(autopilot_mode) == 1 then
          if servo_ailn_flag < 1 then
            servo_ailn_flag = servo_ailn_flag + 1
          else 
            servo_ailn_flag = 1
            if kbo_stt_flag == 0 then
              set(ap_board_l, 1)                                                                    -- arm
            else
              set(ap_board_l, 0)
            end
          end
        --else set(ap_board_l, 0)
        end
        
        if get(autopilot_mode) == 2 and get(ap_board_l) == 1 then 
          set(ap_board_l, 2)  -- engaged
        elseif get(autopilot_mode) == 2 and get(rel_servo_ailn) == 6 then 
          set(ap_board_l, 0) --1
          if get(ap_hor_chnl_off) == 0 then 
            set(ap_board_l, 0)
          end
        end

        if get(ap_onoff) == 0 or get(autopilot_mode) == 0 or get(rel_servo_elev) == 6 or kbo_stt_flag == 1 then 
          set(ap_board_r, 0)                                                                         -- off
          servo_elev_flag = 0
        elseif get(ap_onoff) == 1 and get(rel_servo_elev) == 0 and get(autopilot_mode) == 1 then
          if servo_elev_flag < 1 then
            servo_elev_flag = servo_elev_flag + 1
          else 
            servo_elev_flag = 1
            if kbo_stt_flag == 0 then
              set(ap_board_r, 1)                             -- arm
            else
              set(ap_board_r, 0)
            end  
          end 
        --else  set(ap_board_r, 0)
        end
        if get(autopilot_mode) == 2 and get(ap_board_r) == 1 then 
          set(ap_board_r, 2)  -- engaged
        elseif get(autopilot_mode) == 2 and get(rel_servo_elev) == 6 then 
          set(ap_board_r, 0) -- 1
          if get(ap_vert_chnl_off) == 0 then 
            set(ap_board_r, 0)
          end 
        end
      else set(ap_board_l, 0) set(ap_board_r, 0)
      end
  --sasl.logInfo("kbo_stt_flag :".. kbo_stt_flag)    
    

end

function onAirportLoaded()
  set(bank_angle_mode, 4)

  if get(startup_running) == 1 then
    set(stu_onoff_sw, 1)
  else set(stu_onoff_sw, 0)
  end

end
