Cdr_i("qfeg1", "cust/t134/crewa/qfeg1") -- команда поставить давление на УВИД капитан метровый 1=QFE 2=QNH 3=STD 4=QFE пользователя (Опции экипажа Ту-134)
Cdr_i("qfeg2", "cust/t134/crewa/qfeg2") -- команда поставить давление на Высотомер резервный капитан 1=QFE 2=QNH 3=STD 4=QFE пользователя (Опции экипажа Ту-134)
Cdr_i("qfeg3", "cust/t134/crewa/qfeg3") -- команда поставить давление на УВИД футовый 1=QFE 2=QNH 3=STD 4=QFE пользователя (Опции экипажа Ту-134)
Cdr_i("qfeg4", "cust/t134/crewa/qfeg4") -- команда поставить давление на ВБЭ 1=QFE 2=QNH 3=STD 4=QFE пользователя (Опции экипажа Ту-134)

Cdr_i("pass_light", "cust134/lights/pass_light")
Cdr_i("pass_light_sw", "cust134/lights/pass_light_sw")

Cdr_i("TA", "cust/t134/crewa/TA") -- прошли высоту перехода, если значение 1
Cdr_i("TL", "cust/t134/crewa/TL") -- прошли эшелон перехода, если значение 1

dr_f("osn", "sim/cockpit2/gauges/indicators/altitude_ft_pilot") -- значение высоты на УВИД капитан метровый
dr_f("rezerv", "sim/cockpit2/gauges/indicators/altitude_ft_stby") -- значение высоты на Высотомер резервный капитан
dr_f("feet", "sim/cockpit2/gauges/indicators/altitude_ft_copilot") -- значение высоты на УВИД футовый
dr_f("altvbe", "cust/t134/vbe/alt_mtr") -- значение высоты на ВБЭ

dr_f("pr", "sim/cockpit/misc/barometer_setting") -- давление на УВИД капитан метровый
dr_f("pre2", "sim/cockpit2/gauges/actuators/barometer_setting_in_hg_stby") -- давление на Высотомер резервный капитан
dr_f("pref", "sim/cockpit/misc/barometer_setting2") -- давление на УВИД футовый
dr_i("pressur", "cust/t134/vbe/pressure") -- давление на ВБЭ

dr_f("qfe", "sim/weather/barometer_current_inhg") -- текущий QFE по погоде
dr_f("qnh1", "sim/weather/barometer_sealevel_inhg") -- текущий QNH по погоде

Cdr_i("TA_alt", "xfo/T134/TA") -- значение высоты перехода (в метрах), задается пользователем через окно Опции экипажа Ту-134
Cdr_i("TL_alt", "xfo/T134/TL") -- значение эшелона перехода (в метрах), задается пользователем через окно Опции экипажа Ту-134
Cdr_i("QFE_u", "xfo/T134/pressureQFE") -- давление QFE после эшелона перехода (мм.рт.ст.), задается пользователем через окно Опции экипажа Ту-134

dr_i("fue", "sim/cockpit2/fuel/fuel_level_indicated_left") -- топливо в левом баке
dr_i("rtsv_l", "cust/t134/instruments/RTSV_10_LH") -- расходомер левый
dr_i("rtsv_r", "cust/t134/instruments/RTSV_10_RH") -- расходомер правый

Cdr_i("rasho_l", "cust/t134/crewa/rashod_l") -- команда поставить на левом расходомере кол-во топлива
Cdr_i("rasho_r", "cust/t134/crewa/rashod_r") -- команда поставить на правом расходомере кол-во топлива

dr_i("s_1", "cust134/lights/cabin_flood_light_sw")
dr_i("s_2", "cust134/lights/cabin_flood_light_sw_2")
Cdr_i("lit", "cust134/lights/cabin_flood_light_sw_lit") -- отображать отражение ночью или нет

Cdr_i("ap_both", "cust/test/ap_both")

dr_i("dme_freq_hzz", "sim/cockpit/radios/dme_freq_hz")

dr_f("window_cap_1", "cust/t134/ventilation/window_cap_1")

Cdr_i("ap_vtopil", "cust/test/ap_vtopil")
Cdr_i("vtopil_mode", "cust/test/ap_vtopil_mode")

dr_f_arr_get("sim_rud_l", "sim/cockpit2/engine/actuators/throttle_ratio", 1)
dr_f_arr_get("sim_rud_r", "sim/cockpit2/engine/actuators/throttle_ratio", 2)

Cdref("rud_l", "cust/test/rud_l")
Cdref("rud_r", "cust/test/rud_r")

dr_f_arr_get("sim_rev_l", "sim/flightmodel2/engines/thrust_reverser_deploy_ratio", 1)
dr_f_arr_get("sim_rev_r", "sim/flightmodel2/engines/thrust_reverser_deploy_ratio", 2)


-- createCommand("SCS/t134/commands/plus_left_right_turn", "plus_left_right_turn")
-- plus_left_right_turn = findCommand("SCS/t134/commands/plus_left_right_turn")
-- function com_plus_left_right_turn(phase)
-- local hihaherz = get(dme_freq_hzz)
-- local matan = (hihaherz/10)%10

 -- if 0 == phase then
  -- end
  -- if 1 == phase then
  
  -- if get(set_left_right_turn) == 0 then
  -- set(nazhat, 1)
  -- end
  
  -- set(set_left_right_turn, get(set_left_right_turn) + 5)
  -- end
  
  -- if get(set_left_right_turn) > 5 then
  -- set(nazhat, 0)
  -- end
  
  -- if get(set_left_right_turn) > 45 then
  -- set(set_left_right_turn, 45)
  -- end
	
  -- if 2 == phase then
  -- end
  -- return 1
-- end
-- registerCommandHandler(plus_left_right_turn, 1, com_plus_left_right_turn)

-- createCommand("SCS/t134/commands/minus_left_right_turn", "minus_left_right_turn")
-- minus_left_right_turn = findCommand("SCS/t134/commands/minus_left_right_turn")
-- function com_minus_left_right_turn(phase)
-- local hihaherz = get(dme_freq_hzz)
-- local matan = (hihaherz/10)%10

 -- if 0 == phase then
  -- end
  -- if 1 == phase then
  
  -- if get(set_left_right_turn) == 0 then
  -- set(nazhat, 1)
  -- end
  
  -- set(set_left_right_turn, get(set_left_right_turn) - 5)
  -- end
  
  -- if get(set_left_right_turn) < -5 then
  -- set(nazhat, 0)
  -- end
  
  -- if get(set_left_right_turn) < -45 then
  -- set(set_left_right_turn, -45)
  -- end
	
  -- if 2 == phase then
  -- end
  -- return 1
-- end
-- registerCommandHandler(minus_left_right_turn, 1, com_minus_left_right_turn)

ClockTimer_AP = createTimer ()
local timerAP = 0
local timerAP2 = 0

function update()

if get(sim_rev_l) < 0.1 then
set(rud_l, get(sim_rud_l))
set(rud_r, get(sim_rud_r))
else set(rud_l, 0) set(rud_r, 0)
end

if get(TA_alt) == 0 then set(TA_alt, 3000) -- по-умолчанию высота перехода равна 3000 метров/10000 футов на случай, если пользователь забудет поставить значение в опциях экипажа, для избежания ступора процедур
end

if get(TL_alt) == 0 then set(TL_alt, 3000) -- по-умолчанию эшелон перехода равен 3000 метров/10000 футов на случай, если пользователь забудет поставить значение в опциях экипажа, для избежания ступора процедур
end

if get(QFE_u) == 0 then set(QFE_u, 760) -- по-умолчанию QFE после эшелона перехода равно 760 мм.рт.ст. на случай, если пользователь забудет поставить значение в опциях экипажа, для избежания ступора процедур/обеспечения безопасности полета
end

local qfeg11 = get(qfeg1)
local qfeg22 = get(qfeg2)
local qfeg33 = get(qfeg3)
local qfeg44 = get(qfeg4)

local alt = get(osn)
local alt2 = get(rezerv)
local altf = get(feet)
local altv = get(altvbe)

local VBE = get(pressur)
local test = 900

--[--------УСТАНОВКА QFE/QNH НА ЗЕМЛЕ--------
     --[----УВИД капитан метровый-----

local QFE = get(qfe)
local QNH = get(qnh1)
local STD = 29.92
local ALTTA = alt2/3.2808
local QFEuser = get(QFE_u) * 0.03937

local FUEL = get(fue)
local rashod_l = get(rasho_l)
local rashod_r = get(rasho_r)
local sw_1 = get(s_1)
local sw_2 = get(s_2)


-- if get(ap_both) == 1 then
-- set(ap_hor_chnl_off, 1)
-- set(ap_vert_chnl_off, 1)
-- set(ap_both, 3)
-- end

-- if get(ap_both) == 0 then
-- set(ap_hor_chnl_off, 0)
-- set(ap_vert_chnl_off, 0)
-- set(ap_both, 3)
-- end

if sw_1 == 1 then
set(lit, 1)
elseif sw_2 == 1 then set(lit, 1)
else set(lit, 0)
end

if qfeg11 == 1 and alt >= 0 then
set(pr, QFE)
set(qfeg1, 0)
elseif qfeg11 == 2 and alt >= 0 then
set(pr, QNH)
set(qfeg1, 0)
end

if qfeg11 == 1 and alt <= 0 then
set(pr, QFE)
set(qfeg1, 0)
elseif qfeg11 == 2 and alt <= 0 then
set(pr, QNH)
set(qfeg1, 0)
end

      -----УВИД капитан метровый----]-
	  --[----Высотомер резервный капитан -----	  
if qfeg22 == 1 and alt2 >= 0 then
set(pre2, QFE)
set(qfeg2, 0)
elseif qfeg22 == 2 and alt2 >= 0 then
set(pre2, QNH)
set(qfeg2, 0)
end

if qfeg22 == 1 and alt2 <= 0 then
set(pre2, QFE)
set(qfeg2, 0)
elseif qfeg22 == 2 and alt2 <= 0 then
set(pre2, QNH)
set(qfeg2, 0)
end
      -----Высотомер резервный капитан----]-
	  --[----УВИД футовый
if qfeg33 == 1 and altf >= 0 then
set(pref, QFE)
set(qfeg3, 0)
elseif qfeg33 == 2 and altf >= 0 then
set(pref, QNH)
set(qfeg3, 0)
end

if qfeg33 == 1 and altf <= 0 then
set(pref, QFE)
set(qfeg3, 0)
elseif qfeg33 == 2 and altf <= 0 then
set(pref, QNH)
set(qfeg3, 0)
end
	  -----УВИД футовый----]-
	  --[----ВБЭ
if qfeg44 == 1 and altv >= 0 then
set(pressur, QFE*33.89)
set(qfeg4, 0)
elseif qfeg44 == 2 and altv >= 0 then
set(pressur, QNH*33.86388)
set(qfeg4, 0)
end

if qfeg44 == 1 and altv <= 0 then
set(pressur, QFE*33.89)
set(qfeg4, 0)
elseif qfeg44 == 2 and altv <= 0 then
set(pressur, QNH*33.86388)
set(qfeg4, 0)
end
	  -----ВБЭ----]-
--------УСТАНОВКА QFE/QNH НА ЗЕМЛЕ--------]--

--[--------УСТАНОВКА СТАНДАРТНОГО ДАВЛЕНИЯ ПОСЛЕ ПРОЛЕТА ВЫСОТЫ ПЕРЕХОДА--------
if qfeg11 == 3 then
set(pr, STD)
set(qfeg1, 0)
end

if qfeg22 == 3 then
set(pre2, STD)
set(qfeg2, 0)
end

if qfeg33 == 3 then
set(pref, STD)
set(qfeg3, 0)
end

if qfeg44 == 3 then
set(pressur, STD*33.86388)
set(qfeg4, 0)
end

if ALTTA > get(TA_alt) then
set(TA, 1)
else set(TA, 0)
end
-------УСТАНОВКА СТАНДАРТНОГО ДАВЛЕНИЯ ПОСЛЕ ПРОЛЕТА ВЫСОТЫ ПЕРЕХОДА--------]--

--[--------УСТАНОВКА ВЫСОТОМЕРОВ НА ЭШЕЛОНЕ ПЕРЕХОДА--------
if ALTTA < get(TL_alt) then
set(TL, 1)
else set(TL, 0)
end

----QFE----
if qfeg11 == 4 then
set(pr, QFEuser)
set(qfeg1, 0)
end

if qfeg22 == 4 then
set(pre2, QFEuser)
set(qfeg2, 0)
end

if qfeg33 == 4 then
set(pref, QFEuser)
set(qfeg3, 0)
end

if qfeg44 == 4 then
set(pressur, QFEuser*33.89)
set(qfeg4, 0)
end
----QFE----
-------УСТАНОВКА ВЫСОТОМЕРОВ НА ЭШЕЛОНЕ ПЕРЕХОДА--------]--

----------РАСХОДОМЕРЫ----------
if rashod_l == 1 then 
set(rtsv_l, FUEL)
set(rasho_l, 0)
end

if rashod_r == 1 then 
set(rtsv_r, FUEL)
set(rasho_r, 0)
end
----------РАСХОДОМЕРЫ----------

-- if get(set_left_right_turn) > 0 and get(set_left_right_turn) < 5 then
 -- set(set_left_right_turn, -1) 
 -- startTimer(ClockTimer_AP)
 -- commandBegin(ap_utap)
 -- timerAP = 1
-- end
 
-- if getElapsedSeconds(ClockTimer_AP) > 0.2 and timerAP == 1 then
 -- commandEnd(ap_utap)
 -- set(set_left_right_turn, 5)
 -- resetTimer(ClockTimer_AP)
 -- stopTimer(ClockTimer_AP)
 -- timerAP = 0
-- end
 
 
-- if get(set_left_right_turn) < -1 and get(set_left_right_turn) > -5 then
 -- set(set_left_right_turn, 0) 
 -- startTimer(ClockTimer_AP)
 -- commandBegin(ap_utap)
 -- timerAP2 = 1
-- end
 
-- if getElapsedSeconds(ClockTimer_AP) > 0.2 and timerAP2 == 1 then
 -- commandEnd(ap_utap)
 -- set(set_left_right_turn, -6)
 -- resetTimer(ClockTimer_AP)
 -- stopTimer(ClockTimer_AP)
 -- timerAP2 = 0
-- end 


 -- if get(set_left_right_turn) == 0 then
 -- commandEnd(ap_utap)
 -- end
 



end



createCommand("SCS/t134/commands/active_dme_fine_up", "active_dme_fine_up")
actv_dme_fine_up = findCommand("SCS/t134/commands/active_dme_fine_up")
function com_actv_dme_fine_up(phase)
local hihaherz = get(dme_freq_hzz)
local matan = (hihaherz/10)%10

 if 0 == phase then
  end
  if 1 == phase then
  set(dme_freq_hzz, get(dme_freq_hzz) + 5)
  set(dme_freq_hz_1_anim, get(dme_freq_hz_1_anim) + 5)
  set(dme_freq_hz_anim, get(dme_freq_hz_anim) + 5)
  end
  		-- if matan == 0 then
	-- set(dme_freq_hzz, get(dme_freq_hzz) - 100)
	-- end
  if get(dme_freq_hzz) > 11799 then
  set(dme_freq_hzz, 10800)
    set(dme_freq_hz_1_anim, 0)
  set(dme_freq_hz_anim, 0)
    end
	if get(dme_freq_hz_1_anim) > 9 then
	set(dme_freq_hz_1_anim, 0)
	end

	
  if 2 == phase then
  end
  return 1
end
registerCommandHandler(actv_dme_fine_up, 1, com_actv_dme_fine_up)

createCommand("SCS/t134/commands/active_dme_fine_down", "active_dme_fine_down")
actv_dme_fine_down = findCommand("SCS/t134/commands/active_dme_fine_down")
function com_actv_dme_fine_down(phase)
local hihaherz = get(dme_freq_hzz)
local matan = (hihaherz/10)%10
 if 0 == phase then
  end
  if 1 == phase then
  set(dme_freq_hzz, get(dme_freq_hzz) - 5)
    set(dme_freq_hz_1_anim, get(dme_freq_hz_1_anim) - 5)
	  set(dme_freq_hz_anim, get(dme_freq_hz_anim) - 5)
  end
    		-- if matan == 0 then
	-- set(dme_freq_hzz, get(dme_freq_hzz) - 100)
	-- end
  if get(dme_freq_hzz) < 10800 then
  set(dme_freq_hzz, 11800)
      set(dme_freq_hz_1_anim, 0)
  set(dme_freq_hz_anim, 0)
    end
		if get(dme_freq_hz_1_anim) < 0 then
	set(dme_freq_hz_1_anim, 5)
	end
  if 2 == phase then
  end
  return 1
end
registerCommandHandler(actv_dme_fine_down, 1, com_actv_dme_fine_down)


createCommand("SCS/t134/commands/window_1_open", "window_1_open")
window_1_open = findCommand("SCS/t134/commands/window_1_open")
function com_window_1_open(phase)

 if 0 == phase then
  end
  
  if 1 == phase then
  set(window_cap_1, get(window_cap_1) + 0.007)
  end
  
  if get(window_cap_1) > 1 then
  set(window_cap_1, 1)
  end
  
  
  if 2 == phase then
  end
  return 1
end
registerCommandHandler(window_1_open, 1, com_window_1_open)

createCommand("SCS/t134/commands/window_1_close", "window_1_close")
window_1_close = findCommand("SCS/t134/commands/window_1_close")
function com_window_1_close(phase)

 if 0 == phase then
  end
  
  if 1 == phase then
  set(window_cap_1, get(window_cap_1) - 0.007)
  end
  
  if get(window_cap_1) < 0 then
  set(window_cap_1, 0)
  end
  
  
  if 2 == phase then
  end
  return 1
end
registerCommandHandler(window_1_close, 1, com_window_1_close)

createCommand("SCS/t134/commands/window_1_open_holodno", "window_1_open_holodno")
window_1_open_holodno = findCommand("SCS/t134/commands/window_1_open_holodno")
function com_window_1_open_holodno(phase)

 if 0 == phase then
  end
  
  if 1 == phase then
  set(window_cap_1, get(window_cap_1) + 0.007)
  end
  
  if get(window_cap_1) > 0.3 then
  set(window_cap_1, 0.3)
  end
  
  
  if 2 == phase then
  end
  return 1
end
registerCommandHandler(window_1_open_holodno, 1, com_window_1_open_holodno)

createCommand("SCS/t134/commands/ap_utap", "ap_utap")
ap_utap = findCommand("SCS/t134/commands/ap_utap")
function com_ap_utap(phase)

 if 0 == phase then
  end
  
  if 1 == phase then
  set(vtopil, 1)
  end
    
  if 2 == phase then
  set(vtopil, 0)
  end
  return 1
end
registerCommandHandler(ap_utap, 1, com_ap_utap)
