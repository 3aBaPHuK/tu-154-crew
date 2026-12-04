Cdr_i("make_save", "cust/t134/visual/make_save")
Cdr_i("save_success", "cust/t134/visual/save_success")

Cdr_i("modern", "cust/t134/visual/modern")
Cdr_i("kln_show", "cust/t134/visual/kln_show")
Cdr_i("gns_show", "cust/t134/visual/gns_show")
Cdr_i("ukv", "cust/t134/visual/modern_ukv")
Cdr_i("transas", "cust/t134/visual/transas")
Cdr_i("rdr", "cust/t134/visual/rdr")

arft_path = sasl.getAircraftPath() .. "/startup_config.ini"
livery_path = globalPropertys("sim/aircraft/view/acf_livery_path")

-- settings table
local settings_table = {}
	settings_table["modern"] = 0
	settings_table["kln"] = 0
	settings_table["gns"] = 0
	settings_table["ukv"] = 0
	settings_table["transas"] = 0
	settings_table["rdr"] = 0
	
-- reading file or set properties with default values


function onAirportLoaded()

local livery = get(livery_path)
local filename = livery.."/t134_config.ini"
local filel = io.open(filename, "r")
	-- if file exist - read it and fill the variables with new values
	if filel then
		local lines = filel:read("*a")
		print("reading settings")
		for k, v in string.gmatch(lines, "(%w+)=(%d+)") do
			settings_table[k] = tonumber(v)
			print(k, v)
		end
		filel:close()
		-- update values from table
		set(modern, settings_table["modern"])
		set(kln_show, settings_table["kln"])
		set(gns_show, settings_table["gns"])
		set(ukv, settings_table["ukv"])
		set(transas, settings_table["transas"])
		set(rdr, settings_table["rdr"])
		print("settings read successfully")
		else print ("no .ini file with settings - using default values")
	end
	return true	

end



local notLoaded = true


function update()

	-- if notLoaded then
		-- file_read()
		-- notLoaded = false
	-- end
	
	
if get(make_save) == 1 then
local livery = get(livery_path)
local filename = livery.."/t134_config.ini"
local success = false -- check operation
local savefile = io.open(filename, "w")
	savefile:write("modern","=",get(modern)," \n")
	savefile:write("kln","=",get(kln_show)," \n")
	savefile:write("gns","=",get(gns_show)," \n")
	savefile:write("ukv","=",get(ukv)," \n")
	savefile:write("transas","=",get(transas)," \n")
	savefile:write("rdr","=",get(rdr)," \n")
	if savefile then success = true end
	savefile:close()
	if savefile then
	print("saving file with settings - success") 
	set(make_save, 0)
    set(save_success, 1)
	return success
	else print("saving file with settings - error") 
    set(save_success, 0)
end
end
set(make_save, 0)

		
end

