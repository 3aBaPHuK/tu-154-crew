Cdr_i("save_make", "cust/t134/test/save_make")
Cdr_i("save_success", "cust/t134/test/save_success")

-- settings table
local settings_table = {}
	settings_table["LBU"] = 0
	settings_table["LD"] = 0
	settings_table["VXFO"] = 0
	settings_table["RSBN"] = 0
	
-- reading file or set properties with default values

function onAirportLoaded()

local filename = panelDir .. "/tu134_settings.ini"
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
		set(LBU_control, settings_table["LBU"])
		set(bok_on_off, settings_table["LD"])
		set(file, settings_table["VXFO"])
		set(dataset, settings_table["RSBN"])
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
	
	
if get(save_make) == 1 then
local filename = panelDir .. "/tu134_settings.ini"
local success = false -- check operation
local filesave = io.open(filename, "w")
	filesave:write("LBU","=",get(LBU_control)," \n")
	filesave:write("LD","=",get(bok_on_off)," \n")
	filesave:write("VXFO","=",get(file)," \n")
	filesave:write("RSBN","=",get(dataset)," \n")
	if filesave then success = true end
	filesave:close()
	if filesave then
	print("saving file with settings - success") 
	set(save_make, 0)
    set(save_success, 1)
	return success
	else print("saving file with settings - error") 
    set(save_success, 0)
end
end
set(save_make, 0)

		
end
