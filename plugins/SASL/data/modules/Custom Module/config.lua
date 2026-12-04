--custom datarefs
Cdr_i("ak_show", "cust/t134/visual/ak_show")
livery_debug = createGlobalPropertys("cust/t134/visual/livery_debug")
channel1 = createGlobalPropertyi ("cust/t134/visual/channel1")
--sim datarefs
livery_path = globalPropertys("sim/aircraft/view/acf_livery_path")

local filename = 0
local line = 0


channels = {}
local settings = {}
	settings.channel = 0
	settings["channel1"] = 0
	settings["channel2"] = 0
	settings["channel3"] = 0
	settings["channel4"] = 0
--	settings["channel5"] = 0
--	settings["channel6"] = 0	
--	settings["channel7"] = 0
--	settings["channel8"] = 0
--	settings["channel9"] = 0
--	settings["channel10"] = 0
--	settings["channel11"] = 0
--	settings["channel12"] = 0
--	settings["channel13"] = 0
--	settings["channel14"] = 0
--	settings["channel15"] = 0
--	settings["channel16"] = 0	
--	settings["channel17"] = 0
--	settings["channel18"] = 0
--	settings["channel19"] = 0
--	settings["channel20"] = 0
	

	
	config = {}
	livery = get(livery_path)
	config_path = livery.."t134_config.ini"

	if isFileExists ( livery ) then 
	config = sasl.readConfig ( livery , "ini" )
	for i, v in pairs (config) do
		settings[i] = v
	end
	for i = 1,20 do 
	local t = "channel"..i
		channels [i] = settings[t]
	end
	else
	
	local warn_hdr = "[R832]:[WARNING] "
	sasl.log(LOG_WARN, false, warn_hdr, "------------------------------------------------------------")
	sasl.log(LOG_WARN, false, warn_hdr, "Could not find configuration named...")
	sasl.log(LOG_WARN, false, warn_hdr, config_path)
	sasl.log(LOG_WARN, false, warn_hdr, "Aircraft will run with default configuration")
	sasl.log(LOG_WARN, false, warn_hdr, "------------------------------------------------------------")
	end

function antenna ()


	set(get(channel1, channels[1]))

	local t = get(ak_show)
	local c1 = get(channel1)
	set(ak_show, c1)


end


function update()

  antenna ()
 
-- set(livery_debug, get(config_path)
	
	
end
