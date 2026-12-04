
--dr_f("stab_def_deg", "sim/flightmodel2/controls/stabilizer_deflection_degrees")
dr_f("incid_rat", "sim/flightmodel/controls/incid_rat") -- Actual incidence
Cdref("stab_inc", "cust/t134/controls/stab_inc")
Cdref("stab_up", "cust/t134/controls/stab_up")
Cdref("stab_down", "cust/t134/controls/stab_down")
Cdr_i("stab_set", "cust/t134/controls/stab_set")

tumbler = sasl.al.loadSample ("sounds/tumbler.wav")
sasl.al.setSampleGain (tumbler, 250)

 ----------------- Stab set up/dn ----------------
createCommand("SCS/t134/commands/toggle_stab_up", "Stab up")
toggle_stab_up = findCommand("SCS/t134/commands/toggle_stab_up")
function ktoggle_stab_up(phase)
  if 0 == phase then
    set(stab_up, 1)
    sasl.al.playSample(tumbler, false)
    sasl.al.setSampleGain (tumbler, 250)
  end
  if 1 == phase then
    if get(stab_up) == 1 then
    set(incidence_ratio, get(incidence_ratio)  - 0.00375) set(stab_set, -1)
  end
  end
  if 2 == phase then
    sasl.al.playSample(tumbler, false)
    set(stab_set, 0)
      sasl.al.setSampleGain (tumbler, 250)
  end
   return 0
end
registerCommandHandler(toggle_stab_up, 1, ktoggle_stab_up)

createCommand("SCS/t134/commands/toggle_stab_down", "Stab down")
toggle_stab_down = findCommand("SCS/t134/commands/toggle_stab_down")
function ktoggle_stab_down(phase)
  if 0 == phase then
    set(stab_down, 1)
    sasl.al.playSample(tumbler, false)
      sasl.al.setSampleGain (tumbler, 250)
  end
  if 1 == phase then
    if get(stab_down) == 1 and get(electro_emergency_network_flag) == 1 then
    set(incidence_ratio, get(incidence_ratio)  + 0.00375) set(stab_set, 1)
  end
  end
  if 2 == phase then
    sasl.al.playSample(tumbler, false)
    set(stab_set, 0)
      sasl.al.setSampleGain (tumbler, 250)
  end
   return 0 
end
registerCommandHandler(toggle_stab_down, 1, ktoggle_stab_down)



function update()
		if get(incidence_ratio) < 0 then set(incidence_ratio, 0) end
		if get(incidence_ratio) > 1 then set(incidence_ratio, 1) end --0.83

	if get(electro_emergency_network_flag) == 1 then
    set(stab_inc, get(incid_rat))
  end
		

end

 