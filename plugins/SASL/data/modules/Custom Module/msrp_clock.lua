-- Custom datarefs
bat_1_on = createGlobalPropertyi("an12/elec/bat_1_on")
bat_1_sw = createGlobalPropertyf("an12/elec/bat_1_sw")
bat_1_bus_volt = createGlobalPropertyf("an12/elec/bat_1_bus_volt")
bat_2_on = createGlobalPropertyi("an12/elec/bat_2_on")
bat_2_sw = createGlobalPropertyf("an12/elec/bat_2_sw")
bat_2_bus_volt = createGlobalPropertyf("an12/elec/bat_2_bus_volt")
bat_3_on = createGlobalPropertyi("an12/elec/bat_3_on")
bat_3_sw = createGlobalPropertyf("an12/elec/bat_3_sw")
bat_3_bus_volt = createGlobalPropertyf("an12/elec/bat_3_bus_volt")
bat_4_on = createGlobalPropertyi("an12/elec/bat_4_on")
bat_4_sw = createGlobalPropertyf("an12/elec/bat_4_sw")
bat_4_bus_volt = createGlobalPropertyf("an12/elec/bat_4_bus_volt")



-- X-Plane default datarefs



-- define local variables
local bat_capacity = 25 - math.random() * 1.5 -- A*H. initial capacity. will use for volt calculations
local BAT_CURRENT_COEF = 2 -- current, that batteries take, when they charge per 1 A*h
local kz_timer = 0 -- heat effect
local KzTimer = 1--0.0069
local thermo = 20












function update ()








end
