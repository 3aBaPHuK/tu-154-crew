size={4096,4096} 
panelWidth3d = 4096  
panelHeight3d = 4096
sasl.options.setAircraftPanelRendering (true)
sasl.options.set3DRendering (true)
sasl.options.setInteractivity (true)

include "keyboard_handler"

defineProperty ("switch_sound_flags", createGlobalPropertyia("cust134/sounds/switch_sound_flags", 300))
defineProperty ("sound_check_button", createGlobalPropertyia("cust134/sounds/sound_check_button", 20))
defineProperty("frame_rate_period", globalPropertyf("sim/operation/misc/frame_rate_period")) 
defineProperty("is_in_replay", globalPropertyi("sim/time/is_in_replay"))
defineProperty("groundspeed", globalPropertyf("sim/flightmodel2/position/groundspeed")) 
defineProperty("user_fps", globalPropertyf("sim/operation/misc/frame_rate_period"))
defineProperty("true_airspeed", globalPropertyf("sim/flightmodel2/position/true_airspeed"))
defineProperty("MK_GPK_mode", createGlobalPropertyi("cust/t134/navigation/MK_GPK_mode"))
defineProperty("frame_rate_proc", globalPropertyf("sim/time/framerate_period"))

defineProperty("lur_zpu_calc", createGlobalPropertyi("cust/t134/navigation/lur_zpu_calc"))
defineProperty("gpa_mm_calc", createGlobalPropertyi("cust/t134/navigation/gpa_mm_calc"))
defineProperty("nm_km_calc", createGlobalPropertyi("cust/t134/navigation/nm_km_calc"))
defineProperty("ft_m_calc", createGlobalPropertyi("cust/t134/navigation/ft_m_calc"))
defineProperty("vertSpd_desCulac", createGlobalPropertyi("cust/t134/navigation/vertSpd_desCulac"))
defineProperty("delta_higt_calc", createGlobalPropertyi("cust/t134/navigation/delta_higt_calc"))



xplane_version = globalProperty("sim/version/xplane_internal_version")

-- global functions
function interpolate(tbl, value)
	local lastActual = 0
	local lastReference = 0
	for _k, v in pairs(tbl) do
		if value == v[1] then
			return v[2]
		end
		if value < v[1] then
			local a = value - lastActual
			local m = v[2] - lastReference
			return lastReference + a / (v[1] - lastActual) * m
		end
		lastActual = v[1]
		lastReference = v[2]
	end
	return value - lastActual + lastReference
end

-- return the sign of given number as +1 or -1
function sign(x)
	if x >= 0 then return 1 else return -1 end
end

-- return the integer 0 or 1 by give boolean
function bool2int(var)
	if var then
		return 1
	else
		return 0
	end
end

function line(x, x1, y1, x2, y2) -- returns Y on the line with two points by given X
	-- (x - x1)/(x2 - x1) = (y - y1)/(y2 - y1) -- line function

	if x2 - x1 ~= 0 then
		return (x - x1) * (y2 - y1) / (x2 - x1) + y1
	else
		return 0
	end
end

-- returns true if current beacon is ILS
function isILS(freq)
	if (10810 > freq) or (11195 < freq) then
		return false
	end
	local v, f = math.modf(freq / 100)
	v = math.floor(f * 10 + 0.001)
	return 1 == (v % 2)
end

---------- Context Window NAS-1 --------------
defineProperty("input_onMouse_status", createGlobalPropertyi("cust/t134/misc/input_onMouse_status"))
panelDir = sasl.getAircraftPath ()

input_onMouse_status = {
  inp_zpu = 0,
  inp_dltHight = 0,
  inp_vertSpd = 0,
  inp_feet_m = 0,
  inp_nm_km = 0,
  inp_gpa_mm = 0
}

local popup_ext = contextWindow {
   name      = "Tu-134 ground tech",
   position    = {500, 50, 1024, 400}, -- size on sim screen
   noResize    = false,
   proportional = true,
   visible     = false,
   vrAuto      = true,
   noBackground = true,
   noDecore = false,
   proportionalToXWindow = true,
   components = {
    ext_2d {position={0, 0, 1024, 400} },
    bg = {1,1,1,1},
    cursor = { 
            x =  -8,
            y =  -8,
            width = 31,
            height = 33,
            shape = sasl.gl.loadImage("mc_crsr.png"),
            hideOSCursor = true,
          },
      },
}


local popup_NAS = contextWindow {
    name      = "NAS-1 panel",
    position    = {500, 50, 1024, 400}, -- size on sim screen
    noResize    = false,
    proportional = true,
    visible     = false,
    vrAuto      = true,
    noBackground = true,
    noDecore = false,
    proportionalToXWindow = true,
    components = {
      nas_1_2D {position={0, 0, 1024, 400} },-- component coord^s in contextWindow. width, height - size in contextWindow
      input_zpu {position = {215, 101, 50, 25}, 
      bg = {1,0,0,0},
      cursor = { 
            x =  -8,
            y =  -8,
            width = 31,
            height = 33,
            shape = sasl.gl.loadImage("mc_crsr.png"),
            hideOSCursor = true,
          },
      },
      input_dlt_hight {position = {474, 100, 61, 26}, 
      bg = {0,0,1,0},
      cursor = { 
            x =  -8,
            y =  -8,
            width = 31,
            height = 33,
            shape = sasl.gl.loadImage("mc_crsr.png"),
            hideOSCursor = true,
          },
      },
      input_vertSpd {position = {626, 100, 50, 25}, 
      bg = {0,0,1,0},
      cursor = { 
            x =  -8,
            y =  -8,
            width = 31,
            height = 33,
            shape = sasl.gl.loadImage("mc_crsr.png"),
            hideOSCursor = true,
          },
      },
      input_feet_m {position = {770, 100, 50, 25}, 
      bg = {0,0,1,0},
      cursor = { 
            x =  -8,
            y =  -8,
            width = 31,
            height = 33,
            shape = sasl.gl.loadImage("mc_crsr.png"),
            hideOSCursor = true,
          },
      },
      input_nm_km {position = {770, 59, 50, 25}, 
      bg = {0,0,1,0},
      cursor = { 
            x =  -8,
            y =  -8,
            width = 31,
            height = 33,
            shape = sasl.gl.loadImage("mc_crsr.png"),
            hideOSCursor = true,
          },
      },
      input_gpa_mm {position = {770, 19, 50, 25}, 
      bg = {0,0,1,0},
      cursor = { 
            x =  -8,
            y =  -8,
            width = 31,
            height = 33,
            shape = sasl.gl.loadImage("mc_crsr.png"),
            hideOSCursor = true,
          },
      },

    },
      
}

function show_hide()
  popup_NAS:setIsVisible(not popup_NAS:isVisible())
end

function show_hide2()
  popup_ext:setIsVisible(not popup_ext:isVisible())
end

local status  = true

-- return the integer 0 or 1 by give boolean
function bool2int(var)
	if var then
		return 1
	else
		return 0
	end
end

-- will be called when clicking on the first menu
function change_menu()
  -- flip status
  status = not status
  -- update status of menu entry (normal or greyed)
  sasl.enableMenuItem(menu_main, menu_action, status and 1 or 0)
  -- change menu text accordingly
  sasl.setMenuItemName(menu_main, menu_option, status and "Disable show/hide" or "Enable show/hide")
  -- check menu if enabled
  sasl.setMenuItemState(menu_main, menu_option, status and MENU_CHECKED or MENU_UNCHECKED)
end

-- create our top level menu in plugins menu
menu_master = sasl.appendMenuItem (PLUGINS_MENU_ID, "NAS panel" )
-- make our menu entry a submenu
menu_main = sasl.createMenu ("", PLUGINS_MENU_ID, menu_master)
-- add a menu entry
--[[menu_option = sasl.appendMenuItem(menu_main, "Enable show/hide", change_menu)
-- add separator                                                                    -- не нужно!!
sasl.appendMenuSeparator(menu_main)--]]
-- add menu entry
menu_action = sasl.appendMenuItem(menu_main, "Show/hide popup", show_hide)  -- нужно!!!
-- set initial state
--change_menu()

menu_master2 = sasl.appendMenuItem (PLUGINS_MENU_ID, "Tu-134 ground tech" )
menu_main2 = sasl.createMenu ("", PLUGINS_MENU_ID, menu_master2)
menu_action2 = sasl.appendMenuItem(menu_main2, "Show/hide popup", show_hide2)  -- нужно!!!

popup_NAS:setProportional(true)
popup_NAS:setResizable(true)
popup_ext:setProportional(true)
popup_ext:setResizable(true)

--------------------------------------------------------------------------------

--switch_sound_flags = createGlobalPropertyia("cust134/sounds/switch_sound_flags", 300) 
--parshukovupdatesound file An24--
--TODO автозаполнение массива флагов
function fittings_sound_function(var_name, i, sample_name, isLooping)
  if get(var_name) == -2 then
    if switch_sound_flags[i] ~= -2 then
      sasl.al.playSample(sample_name, isLooping)
      switch_sound_flags[i] = -2
    end
  end
  if get(var_name) == -1 then
    if switch_sound_flags[i] ~= -1 then
      sasl.al.playSample(sample_name, isLooping)
      switch_sound_flags[i] = -1
    end
  end
  if get(var_name) == 2 then
    if switch_sound_flags[i] ~= 2 then
      sasl.al.playSample(sample_name, isLooping)
      switch_sound_flags[i] = 2
    end
  end
  if get(var_name) == 1 then
    if switch_sound_flags[i] ~= 1 then
      sasl.al.playSample(sample_name, isLooping)
      switch_sound_flags[i] = 1
    end
  end
  if get(var_name) == 0 then
    if switch_sound_flags[i] ~= 0 then
      sasl.al.playSample(sample_name, isLooping)
      switch_sound_flags[i] = 0
    end
  end
end

function systems_sound_function(sample_name, isLooping)
      if sasl.al.isSamplePlaying (sample_name) == false then
        sasl.al.playSample (sample_name, isLooping)
      end 
    end


--[[function systems_sound_function(var_name, i, sample_name, isLooping)
if get(var_name) == 2 then
if switch_sound_flags[i] ~= 2 then
sasl.al.playSample(sample_name, isLooping)
switch_sound_flags[i] = 2
end
end
if get(var_name) == 1 then
if switch_sound_flags[i] ~= 1 then
sasl.al.playSample(sample_name, isLooping)
switch_sound_flags[i] = 1
end
end
if get(var_name) == 0 then
if switch_sound_flags[i] ~= 0 then
sasl.al.playSample(sample_name, isLooping)
switch_sound_flags[i] = 0
end
end
end--]]

function cap_sound_function(aa,ii)
  if get(aa)==2 then
    if sound_check_cap[ii]==1 then
      sasl.al.playSample(cap_sound, 0)
      sound_check_cap[ii]=2
    end
  end
  if get(aa)==1 then
    if sound_check_cap[ii]==0 then
      sasl.al.playSample(cap_sound, 0)
      sound_check_cap[ii]=1
    end
  end
  if get(aa)==0 then
    if sound_check_cap[ii]==1 or sound_check_cap[ii]==2 then
      sasl.al.playSample(cap_sound, 0)
      sound_check_cap[ii]=0
    end
  end
end

function button_sound_function(aaa,iii, sample_name, num_gain)
  if get(aaa)==9 then
      if sound_check_button[iii]~=9 then
        sasl.al.playSample(sample_name, false)
        sasl.al.setSampleGain(sample_name, num_gain)
        sound_check_button[iii]=9
      end
  end
  if get(aaa)==8 then
      if sound_check_button[iii]~=8 then
        sasl.al.playSample(sample_name, false)
        sasl.al.setSampleGain(sample_name, num_gain)
        sound_check_button[iii]=8
      end
  end
  if get(aaa)==7 then
      if sound_check_button[iii]~=7 then
        sasl.al.playSample(sample_name, false)
        sasl.al.setSampleGain(sample_name, num_gain)
        sound_check_button[iii]=7
      end
  end
  if get(aaa)==6 then
      if sound_check_button[iii]~=6 then
        sasl.al.playSample(sample_name, false)
        sasl.al.setSampleGain(sample_name, num_gain)
        sound_check_button[iii]=6
      end
  end
  if get(aaa)==5 then
      if sound_check_button[iii]~=5 then
        sasl.al.playSample(sample_name, false)
        sasl.al.setSampleGain(sample_name, num_gain)
        sound_check_button[iii]=5
      end
  end
  if get(aaa)==4 then
      if sound_check_button[iii]~=4 then
        sasl.al.playSample(sample_name, false)
        sasl.al.setSampleGain(sample_name, num_gain)
        sound_check_button[iii]=4
      end
  end
  if get(aaa)==3 then
    if sound_check_button[iii]~=3 then
      sasl.al.playSample(sample_name, false)
      sasl.al.setSampleGain(sample_name, num_gain)
      sound_check_button[iii]=3
    end
  end
  if get(aaa)==2 then
    if sound_check_button[iii]~=2 then
      sasl.al.playSample(sample_name, false)
      sasl.al.setSampleGain(sample_name, num_gain)
      sound_check_button[iii]=2
    end
  end
  if get(aaa)==1 then
    if sound_check_button[iii]~=1 then
      sound_check_button[iii]=1
      sasl.al.playSample(sample_name, false)
      sasl.al.setSampleGain(sample_name, num_gain)
    end
  end
  if get(aaa)==0  then
    if sound_check_button[iii]~=0 then
      sound_check_button[iii]=0
      sasl.al.playSample(sample_name, false)
      sasl.al.setSampleGain(sample_name, num_gain)
    end
  end
end

function fmod_sound_handl_long(dref_state, dref_sound_handl, moderator)
  if get(dref_state) == 1 or get(dref_state) == 2 or get(dref_state) == 3 or get(dref_state) == 4 then
    set(dref_sound_handl, get(dref_sound_handl) + moderator)
    if get(dref_sound_handl) > 1 then
      set(dref_sound_handl, 1)
    end
  end
  if get(dref_state) == 0 then
    set(dref_sound_handl, get(dref_sound_handl) - moderator)
    if get(dref_sound_handl) < 0 then
      set(dref_sound_handl, 0)
    end
  end
end
----------------------------------------------------------------
function dr_f(drefNamef, drefLocalf)
    defineProperty(drefNamef, globalPropertyf(drefLocalf))
end

function dr_i(drefNamef, drefLocalf)
    defineProperty(drefNamef, globalPropertyi(drefLocalf))
end

function dr_s(drefNames, drefLocalf)
    defineProperty(drefNames, globalPropertys(drefLocalf))
end

function dr_i_arr_get(drefNameARR, drefLocalARR, index)
    defineProperty(drefNameARR, globalPropertyiae(drefLocalARR, index))
end

function dr_f_arr_get(drefNameARR_f, drefLocalARR_f, index_f)
    defineProperty(drefNameARR_f, globalPropertyfae(drefLocalARR_f, index_f))
end

function Cdref(drefNamec, drefLocalc)
    defineProperty(drefNamec, createGlobalPropertyf(drefLocalc))
end

function Cdr_i(drefNameI, drefLocalI)
    defineProperty(drefNameI, createGlobalPropertyi(drefLocalI))
end

function CCom(Comref)
    createCommand(Comref, "No decription given")
    return findCommand(Comref)
end

function regCom(CommandName,FuncName)
    registerCommandHandler(CommandName, 1, FuncName)
end

function init_values(init_flag_value,set_value_name1, set_value_name2, setting_value)
   --m = select('#')
  set(init_flag_value, get(init_flag_value) + 0.001)

  if get(init_flag_value) < 0.002 then
       set(set_value_name1, setting_value)
       set(set_value_name2, setting_value) 
  end
end
function round(x_21, n_21)                -- the function of rounding to n_21 digits after the decimal point
      n_21 = math.pow(10, n_21 or 0)
      x_21 = x_21 * n_21
      if x_21 >= 0 then x_21 = math.floor(x_21 + 0.5) else x_21 = math.ceil(x_21 - 0.5) end
      return x_21 / n_21
end


--[[  local sec_count_of = 0
  local num_up_of = 0
function sec_counter_onof(step, flag_min_sec, strt_stp_flag)
  if strt_stp_flag == 1 then
    if get(frame_rate_proc) ~= 0 then
      fps_ = 1 / get(frame_rate_proc)
    end
    num_up_of = num_up_of + step
    if flag_min_sec == 0 then
      sec_count_of = (num_up_of / fps_) / 6 
    else sec_count_of = num_up_of / fps_
    end
  else num_up_of = 0
  end
return sec_count_of 
end--]]
Cdref("map_angle", "cust/t134/instruments/map_angle")

dr_f("throttle_ratio_all", "sim/cockpit2/engine/actuators/throttle_ratio_all")
dr_f_arr_get("throttle_ratio_1", "sim/cockpit2/engine/actuators/throttle_ratio", 1)
dr_f_arr_get("throttle_ratio_2", "sim/cockpit2/engine/actuators/throttle_ratio", 2)

dr_f_arr_get("ENGN_FF_LH", "sim/flightmodel/engine/ENGN_FF_", 1)
dr_f_arr_get("ENGN_FF_RH", "sim/flightmodel/engine/ENGN_FF_", 2)
dr_f_arr_get("ENGN_LH_speed", "sim/flightmodel/engine/ENGN_N2_", 1)
dr_f_arr_get("ENGN_RH_speed", "sim/flightmodel/engine/ENGN_N2_", 2)
dr_i_arr_get("ENGN_running_LH", "sim/flightmodel/engine/ENGN_running", 1)
dr_i_arr_get("ENGN_running_RH", "sim/flightmodel/engine/ENGN_running", 2)
---------------- Payload balance -----------------
arft_path = sasl.getAircraftPath() .. "/startup_config.ini"
-- main
dr_f_arr_get("tank_1_mass", "sim/flightmodel/weight/m_fuel", 1) -- left
dr_f_arr_get("tank_2_mass", "sim/flightmodel/weight/m_fuel", 3) --right
-- middle
dr_f_arr_get("tank_3_mass", "sim/flightmodel/weight/m_fuel", 4) -- left
dr_f_arr_get("tank_4_mass", "sim/flightmodel/weight/m_fuel", 5) --right
-- console
dr_f_arr_get("tank_5_mass", "sim/flightmodel/weight/m_fuel", 6) -- left
dr_f_arr_get("tank_6_mass", "sim/flightmodel/weight/m_fuel", 7) --right

dr_f("payload_weight", "sim/flightmodel/weight/m_fixed")

Cdref("required_balance", "cust/t134/misc/required_balance")
dr_f("frame_rate_period", "sim/operation/misc/frame_rate_period")
dr_f_arr_get("ENGN_ITT_c_LH", "sim/flightmodel/engine/ENGN_ITT_c", 1)
dr_f_arr_get("ENGN_ITT_c_RH", "sim/flightmodel/engine/ENGN_ITT_c", 2)


startup_config = {
  balanse = 0,
  main_left_kg= 0,
  main_right_kg= 0,
  middle_left_kg= 0,
  middle_right_kg= 0,
  console_left_kg= 0,
  console_right_kg= 0,
}

startup_config = sasl.readConfig(arft_path, "ini")
  set(required_balance, startup_config.balanse)
--[[  set(tank_1_mass, startup_config.main_left_kg)
  set(tank_2_mass, startup_config.main_right_kg)
  set(tank_3_mass, startup_config.middle_left_kg)
  set(tank_4_mass, startup_config.middle_right_kg)
  set(tank_5_mass, startup_config.console_left_kg)
  set(tank_6_mass, startup_config.console_right_kg)
  set(payload_weight, startup_config.payload_kg)--]]

----------------------------------------------------------------

--------------------------------- Do not change the order of files in the list!!!!! ---------------------------------- 
components = {
  electro_syst {},
  systems {},
  sard_skv {},
  gs_syst {},
  ag_giro {},
  fuel_cons_logic {},
  ap {},
  fl_control {},
  uvid_prss {},
  uvid_alt {},
--  nas_1_2D {position = { 1028, 355, 1024, 400} },  -- position on panels.png
   com_radio { position = { 1000,512, 310*8,115*2 } }, -- 108 , 265  -- 
   com2_radio { position = {1200,512, 310*8,115*2} }, -- 108
   instruments {},
   stabilizer {},
   vc_instruments {},
   --light_boards {},
   gears {},
   diss_anu {position = { 1110,0, 310*8,115*2 }},
   sd_75_panel {position = { 374,298,155*8,57*2 }},
   sd_75 {position = { 85,298,155*8,57*2 }},
   payload_balance {position = { 1793,67, 190*8,50*2 }}, --160  50
   engn_logic_misc {},
   iku1 {},
   ks_8 {},
   custom_sound {},
   ANU {},
   de_ice {},
   light_boards {},
   save_state {},
   vent {},
   rsbn_logic {},
   rsbn_new {},
   kkp_tu134 {},
   msrp_time {},
   msrp_panel {},
   aircraft_config_2 {},
   crew_sound {},
   takeoff_speeds {},
   vbe_altimeter { -- panel for simulated 2D gauges
		position = { 1024, 1024, 424, 424},
	},
   tcas { -- panel for simulated 2D gauges
		position = { 480, 530, 1024, 1024 },
	},
	crew_altimeters {},
	ext {},
	bok {},
	options_save {},
	custom_state {},
	new_anim {},
	xplane_twelwe {},
}



--function onAvionicsDone()	
--end
