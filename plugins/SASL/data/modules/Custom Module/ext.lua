Cdref("door_1_anim", "cust/t134/ext/door_1_anim")
Cdref("door_2_anim", "cust/t134/ext/door_2_anim")
Cdref("door_3_anim", "cust/t134/ext/door_3_anim")
Cdref("door_4_anim", "cust/t134/ext/door_4_anim")
Cdr_i("door_1_status", "cust/t134/ext/door_1_status")
Cdr_i("door_2_status", "cust/t134/ext/door_2_status")
Cdr_i("door_3_status", "cust/t134/ext/door_3_status")
Cdr_i("door_4_status", "cust/t134/ext/door_4_status")

Cdr_i("door_1_click", "cust/t134/ext/door_1_click")
Cdr_i("door_2_click", "cust/t134/ext/door_2_click")
Cdr_i("door_3_click", "cust/t134/ext/door_3_click")
Cdr_i("door_4_click", "cust/t134/ext/door_4_click")

Cdr_i("gpu_sov", "cust/t134/ext/gpu_sov")
Cdr_i("gpu_mod", "cust/t134/ext/gpu_mod")

Cdr_i("choice_sov", "cust/t134/ext/choice_sov")
Cdr_i("choice_mod", "cust/t134/ext/choice_mod")

Cdr_i("choice_click", "cust/t134/ext/choice_click")

Cdr_i("trap_1_active", "cust/t134/ext/trap_1_active")
Cdr_i("trap_1_click", "cust/t134/ext/trap_1_click")
Cdr_i("trap_1_sov", "cust/t134/ext/trap_1_sov")
Cdr_i("trap_1_mod", "cust/t134/ext/trap_1_mod")

Cdr_i("fuel_active", "cust/t134/ext/fuel_active")
Cdr_i("fuel_click", "cust/t134/ext/fuel_click")
Cdr_i("fuel_sov", "cust/t134/ext/fuel_sov")
Cdr_i("fuel_mod", "cust/t134/ext/fuel_mod")

Cdr_i("galley_2_active", "cust/t134/ext/galley_2_active")
Cdr_i("galley_2_sov", "cust/t134/ext/galley_2_sov")
Cdr_i("galley_2_mod", "cust/t134/ext/galley_2_mod")

Cdr_i("trap_2_active", "cust/t134/ext/trap_2_active")
Cdr_i("trap_2_click", "cust/t134/ext/trap_2_click")
Cdr_i("trap_2_sov", "cust/t134/ext/trap_2_sov")
Cdr_i("trap_2_mod", "cust/t134/ext/trap_2_mod")

Cdr_i("trap_3_active", "cust/t134/ext/trap_3_active")
Cdr_i("trap_3_sov", "cust/t134/ext/trap_3_sov")
Cdr_i("trap_3_mod", "cust/t134/ext/trap_3_mod")

Cdr_i("engine_covers", "cust/t134/ext/engine_covers")
Cdr_i("engine_covers_click", "cust/t134/ext/engine_covers_click")
Cdr_i("chocks", "cust/t134/ext/chocks")
Cdr_i("chocks_click", "cust/t134/ext/chocks_click")

Cdr_i("gpu_sound", "cust/t134/ext/gpu_sound")

createCommand("SCS/t134/ext/door_1_open", "door_1_open")
door_1_open = findCommand("SCS/t134/ext/door_1_open")
function com_door_1_open(phase)

 if 0 == phase then
  set(door_1_click, 0)
  end
  
  if 1 == phase then
   if get(onground_any) == 1 then
  set(door_1_anim, get(door_1_anim) + 0.007)
  end
  if get(door_1_anim) > 1 then
  set(door_1_anim, 1)
  end
  end
    
  if 2 == phase then
  --set(door_1_click, 0)
  end
  return 1
end
registerCommandHandler(door_1_open, 1, com_door_1_open)

createCommand("SCS/t134/ext/door_1_close", "door_1_close")
door_1_close = findCommand("SCS/t134/ext/door_1_close")
function com_door_1_close(phase)

 if 0 == phase then
  end
  
  if 1 == phase then
  set(door_1_anim, get(door_1_anim) - 0.002)
  end
  if get(door_1_anim) < 0 then
  set(door_1_anim, 0)
  end
    
  if 2 == phase then
  end
  return 1
  
end
registerCommandHandler(door_1_close, 1, com_door_1_close)


createCommand("SCS/t134/ext/door_2_open", "door_2_open")
door_2_open = findCommand("SCS/t134/ext/door_2_open")
function com_door_2_open(phase)

 if 0 == phase then
  set(door_2_click, 0)
  end
  
  if 1 == phase then
   if get(onground_any) == 1 then
  set(door_2_anim, get(door_2_anim) + 0.007)
  end
  if get(door_2_anim) > 1 then
  set(door_2_anim, 1)
  end
  end
    
  if 2 == phase then
  end
  return 1
end
registerCommandHandler(door_2_open, 1, com_door_2_open)

createCommand("SCS/t134/ext/door_2_close", "door_2_close")
door_2_close = findCommand("SCS/t134/ext/door_2_close")
function com_door_2_close(phase)

 if 0 == phase then
  end
  
  if 1 == phase then
  set(door_2_anim, get(door_2_anim) - 0.002)
  end
  if get(door_2_anim) < 0 then
  set(door_2_anim, 0)
  end
    
  if 2 == phase then
  end
  return 1
  
end
registerCommandHandler(door_2_close, 1, com_door_2_close)

createCommand("SCS/t134/ext/door_3_open", "door_3_open")
door_3_open = findCommand("SCS/t134/ext/door_3_open")
function com_door_3_open(phase)

 if 0 == phase then
  set(door_3_click, 0)
  end
  
  if 1 == phase then
   if get(onground_any) == 1 then
  set(door_3_anim, get(door_3_anim) + 0.007)
  end
  if get(door_3_anim) > 1 then
  set(door_3_anim, 1)
  end
  end
    
  if 2 == phase then
  end
  return 1
end
registerCommandHandler(door_3_open, 1, com_door_3_open)

createCommand("SCS/t134/ext/door_3_close", "door_3_close")
door_3_close = findCommand("SCS/t134/ext/door_3_close")
function com_door_3_close(phase)

 if 0 == phase then
  end
  
  if 1 == phase then
  set(door_3_anim, get(door_3_anim) - 0.002)
  end
  if get(door_3_anim) < 0 then
  set(door_3_anim, 0)
  end
    
  if 2 == phase then
  end
  return 1
  
end
registerCommandHandler(door_3_close, 1, com_door_3_close)

createCommand("SCS/t134/ext/door_4_open", "door_4_open")
door_4_open = findCommand("SCS/t134/ext/door_4_open")
function com_door_4_open(phase)

 if 0 == phase then
  set(door_4_click, 0)
  end
  
  if 1 == phase then
   if get(onground_any) == 1 then
  set(door_4_anim, get(door_4_anim) + 0.007)
  end
  if get(door_4_anim) > 1 then
  set(door_4_anim, 1)
  end
  end
    
  if 2 == phase then
  end
  return 1
end
registerCommandHandler(door_4_open, 1, com_door_4_open)

createCommand("SCS/t134/ext/door_4_close", "door_4_close")
door_4_close = findCommand("SCS/t134/ext/door_4_close")
function com_door_4_close(phase)

 if 0 == phase then
  end
  
  if 1 == phase then
  set(door_4_anim, get(door_4_anim) - 0.002)
  end
  if get(door_4_anim) < 0 then
  set(door_4_anim, 0)
  end
    
  if 2 == phase then
  end
  return 1
  
end
registerCommandHandler(door_4_close, 1, com_door_4_close)

function onAirportLoaded()

set(choice_click, 1)

end

function update()


if get(chocks_click) == 1 and get(onground_any) == 1 and get(anim_parkbrake) == 1 then
set(chocks, 1)
else set(chocks, 0)
end

if get(engine_covers_click) == 1 and get(left_N1_percent) < 30 and get(onground_any) == 1 then
set(engine_covers, 1)
else set(engine_covers, 0)
end

if get(trap_1_sov) == 1 or get(trap_1_mod) == 1 and get(trap_1_click) == 1 then
set(trap_1_active, 1)
else set(trap_1_active, 0)
end

if get(fuel_sov) == 1 or get(fuel_mod) == 1 and get(fuel_click) == 1 then
set(fuel_active, 1)
else set(fuel_active, 0)
end

if get(trap_2_sov) == 1 or get(trap_2_mod) == 1 and get(trap_2_click) == 1 then
set(trap_2_active, 1)
else set(trap_2_active, 0)
end

if get(trap_3_sov) == 1 or get(trap_3_mod) == 1 and get(trap_3_click) == 1 then
set(trap_3_active, 1)
else set(trap_3_active, 0)
end

if get(choice_click) == 1 then
set(choice_sov, 1)
end
if get(choice_sov) == 1 then
set(choice_mod, 0)
end

if get(choice_click) == 2 then
set(choice_mod, 1)
end
if get(choice_mod) == 1 then
set(choice_sov, 0)
end


if get(choice_sov) == 1 and get(onground_any) == 1 and get(fuel_click) == 1 and get(anim_parkbrake) == 1 then
set(fuel_sov, 1)
else set(fuel_sov, 0)
end

if get(choice_mod) == 1 and get(onground_any) == 1 and get(fuel_click) == 1 and get(anim_parkbrake) == 1 then
set(fuel_mod, 1)
else set(fuel_mod, 0)
end


if get(choice_sov) == 1 and get(onground_any) == 1 and get(trap_1_click) == 1 and get(anim_parkbrake) == 1 then
set(trap_1_sov, 1)
else set(trap_1_sov, 0)
end

if get(choice_mod) == 1 and get(onground_any) == 1 and get(trap_1_click) == 1 and get(anim_parkbrake) == 1 then
set(trap_1_mod, 1)
else set(trap_1_mod, 0)
end



if get(choice_sov) == 1 and get(onground_any) == 1 and get(trap_2_click) == 1 and get(anim_parkbrake) == 1 then
set(trap_2_sov, 1)
else set(trap_2_sov, 0)
end

if get(choice_mod) == 1 and get(onground_any) == 1 and get(trap_2_click) == 1 and get(anim_parkbrake) == 1 then
set(trap_2_mod, 1)
else set(trap_2_mod, 0)
end

if get(choice_sov) == 1 and get(apu_gpu_sw) == -1 and get(onground_any) == 1 and get(anim_parkbrake) == 1 then
set(gpu_sov, 1)
else set(gpu_sov, 0)
end

if get(choice_mod) == 1 and get(apu_gpu_sw) == -1 and get(onground_any) == 1 and get(anim_parkbrake) == 1 then
set(gpu_mod, 1)
else set(gpu_mod, 0)
end

if get(gpu_sov) == 1 or get(gpu_mod) == 1 then
set(gpu_sound, 1)
else set(gpu_sound, 0)
end

if get(choice_mod) == 1 and get(onground_any) == 1 and get(trap_2_click) == 2 and get(anim_parkbrake) == 1 then
set(galley_2_mod, 1)
else set(galley_2_mod, 0)
end

if get(choice_sov) == 1 and get(onground_any) == 1 and get(trap_2_click) == 2 and get(anim_parkbrake) == 1 then
set(galley_2_sov, 1)
else set(galley_2_sov, 0)
end
------------------
if get(door_1_status) == 1 and get(door_1_click) == 1 then
commandBegin(door_1_open)
end

if get(door_1_anim) == 1 then
commandEnd(door_1_open)
end

if get(door_1_status) == 0 and get(door_1_click) == 1 then
commandBegin(door_1_close)
end

if get(door_1_anim) == 0 then
commandEnd(door_1_close)
end
------------------

------------------
if get(door_2_status) == 1 and get(door_2_click) == 1 then
commandBegin(door_2_open)
end

if get(door_2_anim) == 1 then
commandEnd(door_2_open)
end

if get(door_2_status) == 0 and get(door_2_click) == 1 then
commandBegin(door_2_close)
end

if get(door_2_anim) == 0 then
commandEnd(door_2_close)
end
------------------

------------------
if get(door_3_status) == 1 and get(door_3_click) == 1 then
commandBegin(door_3_open)
end

if get(door_3_anim) == 1 then
commandEnd(door_3_open)
end

if get(door_3_status) == 0 and get(door_3_click) == 1 then
commandBegin(door_3_close)
end

if get(door_3_anim) == 0 then
commandEnd(door_3_close)
end
------------------

------------------
if get(door_4_status) == 1 and get(door_4_click) == 1 then
commandBegin(door_4_open)
end

if get(door_4_anim) == 1 then
commandEnd(door_4_open)
end

if get(door_4_status) == 0 and get(door_4_click) == 1 then
commandBegin(door_4_close)
end

if get(door_4_anim) == 0 then
commandEnd(door_4_close)
end
------------------

end