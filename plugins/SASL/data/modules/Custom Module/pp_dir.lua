Cdref("pp_vert_dir_command", "cust/t134/instruments/pp_vert_dir_command")
Cdref("pp_hor_dir_command", "cust/t134/instruments/pp_hor_dir_command")


function update()
		-- (GRM * (-5) - TANGAZH) * 2
--[[set(pp_hor_dir_command, get(flight_director_pitch_deg) - get(pitch_AHARS_deg_pilot))

set(pp_vert_dir_command, get(flight_director_roll_deg) - get(roll_AHARS_deg_pilot))--]]

--[[sasl.logInfo("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++")
sasl.logInfo("+++++++++++++ pp_vert_dir_command : "..get(pp_vert_dir_command))
sasl.logInfo("++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++")
sasl.logInfo("+++++++++++++ pp_hor_dir_command : "..get(pp_hor_dir_command))--]]
end