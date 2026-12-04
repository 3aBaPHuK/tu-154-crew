function deferred_command(name,desc,nilFunc)
	c = XLuaCreateCommand(name,desc)
	--print("Deferred command: "..name)
	--XLuaReplaceCommand(c,null_command)
	return nil --make_command_obj(c)
end
function deferred_dataref(name,type,notifier)
	--print("Deffereed dataref: "..name)
	dref=XLuaCreateDataRef(name, type,"yes",notifier)
	return wrap_dref_any(dref,type) 
end


channel = deferred_dataref("sim/custom/xap/An24_rsbn/channel", "number")
channel1 = deferred_dataref("sim/custom/xap/An24_rsbn/channel1", "number")
channel2 = deferred_dataref("sim/custom/xap/An24_rsbn/channel2", "number")
regim = deferred_dataref("sim/custom/xap/An24_rsbn/regim", "number")
azimut24 = deferred_dataref("sim/custom/xap/An24_rsbn/azimut24", "number")
orbita = deferred_dataref("sim/custom/xap/An24_rsbn/orbita", "number")
zpu = deferred_dataref("sim/custom/xap/An24_rsbn/zpu", "number")
uceli = deferred_dataref("sim/custom/xap/An24_rsbn/uceli", "number")
dceli = deferred_dataref("sim/custom/xap/An24_rsbn/dceli", "number")
sc_ZK_curse_angleMy = deferred_dataref("sim/custom/xap/An24_gauges/sc_ZK_curse_angleMy", "number")
