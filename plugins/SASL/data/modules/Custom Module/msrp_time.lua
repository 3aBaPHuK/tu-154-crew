-- this is MSRP clock panel
--defineProperty("sim_time", globalPropertyf("sim/time/zulu_time_sec"))  -- zulu time
sim_time = globalPropertyf("sim/time/zulu_time_sec")
msrp_power = globalPropertyi("cust/t134/instruments/MSRP_power")  -- MSRP power
digit_1 = createGlobalPropertyi("cust/t134/msrp/digit_1")
digit_2 = createGlobalPropertyi("cust/t134/msrp/digit_2")
digit_3 = createGlobalPropertyi("cust/t134/msrp/digit_3")
digit_4 = createGlobalPropertyi("cust/t134/msrp/digit_4")


local show_time = 0
local power = get(msrp_power) == 1

function update()

	local utc = math.floor(get(sim_time) / 60) -- in minutes
	
	local hours = math.floor(utc / 60)
	
	local minutes = utc - hours * 60
	
	
	show_time = hours * 100 + minutes

	set (digit_1, hours/10)
	set (digit_2, math.floor(hours) % 10)
	set (digit_3, minutes/10)
	set (digit_4, math.floor(minutes) % 10)

	power = get(msrp_power) == 1

end
