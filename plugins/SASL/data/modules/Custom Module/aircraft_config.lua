Cdr_i("ak_show", "cust/t134/visual/ak_show")
Cdr_i("lokator_show", "cust/t134/visual/lokator_show")
Cdr_i("SH_show", "cust/t134/visual/SH_show")
Cdr_i("modern", "cust/t134/visual/modern")
Cdr_i("kln_show", "cust/t134/visual/kln_show")
Cdr_i("gns_show", "cust/t134/visual/gns_show")
Cdr_i("modern_ukv", "cust/t134/visual/modern_ukv")
Cdr_i("transas", "cust/t134/visual/transas")
arft_path = sasl.getAircraftPath() .. "/startup_config.ini"
livery_path = globalPropertys("sim/aircraft/view/acf_livery_path")
config = {
	antenna = 0,
	lokator = 0,
	modern = 0,
	kln = 0,
	gns = 0,
	modern_ukv = 0,
	transas = 0,
}

function onAirportLoaded()


local livery = get(livery_path)
config_path = livery.."/t134_config.ini"

	if isFileExists(config_path) then
	config = sasl.readConfig(config_path, "ini") --V
	local as = get(config.antenna)
	local lok = get(config.lokator)
	local mod = get(config.modern)
	local gn = get(config.gns)
	local kl = get(config.kln)
	local ukv = get(config.modern_ukv)
	local transa = get(config.transas)
	set(ak_show, as)
	set(lokator_show, lok)
	set(modern, mod)
	set(kln_show, kl)
	set(gns_show, gn)
	set(modern_ukv, ukv)
	set(transas, transa)
	else
	set(ak_show, 0)
	set(lokator_show, 0)
	set(modern, 0)
	set(kln_show, 0)
	set(gns_show, 0)
	set(modern_ukv, 0)
	set(transas, 0)
	end
end

function update ()


local livery = get(livery_path)
config_path = livery.."/t134_config.ini"

	if isFileExists(config_path) then
	config = sasl.readConfig(config_path, "ini") --V
	local as = get(config.antenna)
	local lok = get(config.lokator)
	local mod = get(config.modern)
	local gn = get(config.gns)
	local kl = get(config.kln)
	local ukv = get(config.modern_ukv)
	local transa = get(config.transas)
	set(ak_show, as)
	set(lokator_show, lok)
	set(modern, mod)
	set(kln_show, kl)
	set(gns_show, gn)
	set(modern_ukv, ukv)
	set(transas, transa)
	else
	set(ak_show, 0)
	set(lokator_show, 0)
	set(modern, 0)
	set(kln_show, 0)
	set(gns_show, 0)
	set(modern_ukv, 0)
	set(transas, 0)
	end
end
