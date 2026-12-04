dr_i_arr_get("landing_lights_switch", "sim/cockpit2/switches/landing_lights_switch", 3)
dr_i("taxi_light_on", "sim/cockpit2/switches/taxi_light_on")

function update()

if get(on_off_fuse_lmp_sw) == -1 then
set(landing_lights_switch, 1)
elseif get(on_off_wings_lmp_sw) == -1 then
set(landing_lights_switch, 1)
else set(landing_lights_switch, 0)
end

if get(on_off_fuse_lmp_sw) == 1 then
set(taxi_light_on, 1)
elseif get(on_off_wings_lmp_sw) == 1 then
set(taxi_light_on, 1)
else set(taxi_light_on, 0)
end

if get(dg_drift_ele_deg) < 0 then
set(dg_drift_ele_deg, 0)
end

if get(dg_drift_ele2_deg) < 0 then
set(dg_drift_ele2_deg, 0)
end

if get(dg_drift_ele_deg) > 358 then
set(dg_drift_ele_deg, get(dg_drift_ele_deg) - 359)
end

if get(dg_drift_ele2_deg) > 358 then
set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) - 359)
end

if get(MK_GPK_mode) == 0 and get(dg_main_spare_sw) == 0 then
set(dg_drift_ele_deg, get(dg_drift_ele_deg) + 0.0001)
end

if get(MK_GPK_mode) == 0 and get(dg_main_spare_sw) == 1 then
set(dg_drift_ele2_deg, get(dg_drift_ele2_deg) + 0.0001)
end

end

