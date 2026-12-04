addSearchPath (moduleDirectory.. "/sounds/")
dr_i("has_sound", "sim/operation/sound/has_sound")

defineProperty ("switch_sound_flags", globalPropertyiae("cust134/sounds/switch_sound_flags"))

-- NEW DATAREFS

-- Cdr_i("N1", "cust/t134/v1vrv2/n1") -- TESTING --cust/t134/engine_sys/left_N2_percent --Engine N2 to make sure sounds play only on takeoff/goaround phase
-- Cdr_i("mass", "cust/t134/v1vrv2/mass") -- TESTING --sim/flightmodel/weight/m_total --Airplane gross weight
-- Cdr_i("speed", "cust/t134/v1vrv2/speed") -- TESTING --cust/t134/instruments/ind_airspeed_kph_pil --Airspeed according to indicator

dr_i("mass", "sim/flightmodel/weight/m_total") --Airplane gross weight
Cdr_i("rubez", "cust/t134/v1vrv2/v1")
Cdr_i("podjem", "cust/t134/v1vrv2/vr")
Cdr_i("bezopas", "cust/t134/v1vrv2/v2")

Cdr_i("xfo_full_short", "xfo/T134/full_short")
-- Cdr_i("TA_alt", "xfo/T134/TA") --in crew_altimeters.lua
-- Cdr_i("TL_alt", "xfo/T134/TL") --in crew_altimeters.lua
Cdr_i("xfo_QNH", "xfo/T134/QNH")
-- Cdr_i("QFE_u", "xfo/T134/pressureQFE") --in crew_altimeters.lua
Cdr_i("file", "cust/t134/v1vrv2/file")

--aircraft path = sasl.getAircraftPath() .. "/startup_config.ini"
livery_path = globalPropertys("sim/aircraft/view/acf_livery_path")
cfg_xfo = {
	full_short = 0,
	TA = 0,
	TL = 0,
	QNH = 0,
	pressureQFE = 0,
}

-- SOUND LOAD

v1 = sasl.al.loadSample ("sounds/crew/new/rubez.wav")
vr = sasl.al.loadSample ("sounds/crew/new/podjem.wav")
v2 = sasl.al.loadSample ("sounds/crew/new/bezopas.wav")

-- CREW OPTIONS VALUES READ/SAVE



function update()

local aircraft = get(livery_path)
local file_yes = get(file)
config_xfo_path = aircraft.."../../xfo_config.ini"

	if isFileExists(config_xfo_path) and file_yes == 1 then
    --print(1)
	cfg_xfo = sasl.readConfig(config_xfo_path, "ini") --V
	local xsh = get(cfg_xfo.full_short)
	local xta = get(cfg_xfo.TA)
	local xtl = get(cfg_xfo.TL)
	local xqnh = get(cfg_xfo.QNH)
	local xqfe = get(cfg_xfo.pressureQFE)
	set(xfo_full_short, xsh)
	set(TA_alt, xta)
	set(TL_alt, xtl)
	set(xfo_QNH, xqnh)
	set(QFE_u, xqfe)
	else
	-- set(xfo_full_short, 0)
	-- set(TA_alt, 3000)
	-- set(TL_alt, 3000)
	-- set(xfo_QNH, 0)
	-- set(QFE_u, 760)
	--print(0)
	end

-- local N1 = get(N1) -- TESTING
-- local speed = get(speed) -- TESTING

local N1 = get(left_N2_percent) --Engine N2 to make sure sounds play only on takeoff/goaround phase
local speed = get(ind_airspeed_kph_pil) --Airspeed according to indicator

-- PLAY SOUND WHEN DF EQUALS 1

if get(rubez) == 1 then sasl.al.playSample(v1, false) end
if get(podjem) == 1 then sasl.al.playSample(vr, false) end
if get(bezopas) == 1 then sasl.al.playSample(v2, false) end

-- EXECUTION OF V1 VR V2

-- FLAPS 10
 -- V1
if N1 >= 91 and get(mass) > 29999 and get(mass) < 30999 and speed > 190 and speed < 191 then set(rubez, 1) -- 30t
elseif N1 >= 91 and get(mass) > 30999 and get(mass) < 31999 and speed > 195 and speed < 196 then set(rubez, 1) -- 31t
elseif N1 >= 91 and get(mass) > 31999 and get(mass) < 32999 and speed > 200 and speed < 201 then set(rubez, 1) -- 32t
elseif N1 >= 91 and get(mass) > 32999 and get(mass) < 33999 and speed > 205 and speed < 206 then set(rubez, 1) -- 33t
elseif N1 >= 91 and get(mass) > 33999 and get(mass) < 34999 and speed > 208 and speed < 209 then set(rubez, 1) -- 34t
elseif N1 >= 91 and get(mass) > 34999 and get(mass) < 35999 and speed > 210 and speed < 211 then set(rubez, 1) -- 35t
elseif N1 >= 91 and get(mass) > 35999 and get(mass) < 36999 and speed > 215 and speed < 216 then set(rubez, 1) -- 36t
elseif N1 >= 91 and get(mass) > 36999 and get(mass) < 37999 and speed > 220 and speed < 221 then set(rubez, 1) -- 37t
elseif N1 >= 91 and get(mass) > 37999 and get(mass) < 38999 and speed > 223 and speed < 224 then set(rubez, 1) -- 38t
elseif N1 >= 91 and get(mass) > 38999 and get(mass) < 39999 and speed > 225 and speed < 226 then set(rubez, 1) -- 39t
elseif N1 >= 91 and get(mass) > 39999 and get(mass) < 40999 and speed > 230 and speed < 231 then set(rubez, 1) -- 40t
elseif N1 >= 91 and get(mass) > 40999 and get(mass) < 41999 and speed > 233 and speed < 234 then set(rubez, 1) -- 41t
elseif N1 >= 91 and get(mass) > 41999 and get(mass) < 42999 and speed > 235 and speed < 236 then set(rubez, 1) -- 42t
elseif N1 >= 91 and get(mass) > 42999 and get(mass) < 43999 and speed > 240 and speed < 241 then set(rubez, 1) -- 43t
elseif N1 >= 91 and get(mass) > 43999 and get(mass) < 44999 and speed > 242 and speed < 243 then set(rubez, 1) -- 44t
elseif N1 >= 91 and get(mass) > 44999 and get(mass) < 45999 and speed > 245 and speed < 246 then set(rubez, 1) -- 45t
elseif N1 >= 91 and get(mass) > 45999 and get(mass) < 46999 and speed > 250 and speed < 251 then set(rubez, 1) -- 46t
elseif N1 >= 91 and get(mass) > 46999 and get(mass) < 47999 and speed > 253 and speed < 254 then set(rubez, 1) -- 47t
elseif N1 >= 91 and get(mass) > 47999 and get(mass) < 48999 and speed > 256 and speed < 257 then set(rubez, 1) -- 48t
elseif N1 >= 91 and get(mass) > 48999 and get(mass) < 49999 and speed > 260 and speed < 261 then set(rubez, 1) -- 49t
elseif N1 >= 91 and get(mass) > 49999 and get(mass) < 50999 and speed > 263 and speed < 264 then set(rubez, 1) -- 50t

else set(rubez, 0) 
end

 -- VR
if N1 >= 91 and get(mass) > 29999 and get(mass) < 30999 and speed > 210 then set(podjem, 1) -- 30t
elseif N1 >= 91 and get(mass) > 30999 and get(mass) < 31999 and speed > 215 and speed < 216 then set(podjem, 1) -- 31t
elseif N1 >= 91 and get(mass) > 31999 and get(mass) < 32999 and speed > 220 and speed < 221 then set(podjem, 1) -- 32t
elseif N1 >= 91 and get(mass) > 32999 and get(mass) < 33999 and speed > 225 and speed < 226 then set(podjem, 1) -- 33t
elseif N1 >= 91 and get(mass) > 33999 and get(mass) < 34999 and speed > 228 and speed < 229 then set(podjem, 1) -- 34t
elseif N1 >= 91 and get(mass) > 34999 and get(mass) < 35999 and speed > 230 and speed < 231 then set(podjem, 1) -- 35t
elseif N1 >= 91 and get(mass) > 35999 and get(mass) < 36999 and speed > 235 and speed < 236 then set(podjem, 1) -- 36t
elseif N1 >= 91 and get(mass) > 36999 and get(mass) < 37999 and speed > 240 and speed < 241 then set(podjem, 1) -- 37t
elseif N1 >= 91 and get(mass) > 37999 and get(mass) < 38999 and speed > 243 and speed < 244 then set(podjem, 1) -- 38t
elseif N1 >= 91 and get(mass) > 38999 and get(mass) < 39999 and speed > 245 and speed < 246 then set(podjem, 1) -- 39t
elseif N1 >= 91 and get(mass) > 39999 and get(mass) < 40999 and speed > 250 and speed < 251 then set(podjem, 1) -- 40t
elseif N1 >= 91 and get(mass) > 40999 and get(mass) < 41999 and speed > 253 and speed < 254 then set(podjem, 1) -- 41t
elseif N1 >= 91 and get(mass) > 41999 and get(mass) < 42999 and speed > 255 and speed < 256 then set(podjem, 1) -- 42t
elseif N1 >= 91 and get(mass) > 42999 and get(mass) < 43999 and speed > 260 and speed < 261 then set(podjem, 1) -- 43t
elseif N1 >= 91 and get(mass) > 43999 and get(mass) < 44999 and speed > 262 and speed < 263 then set(podjem, 1) -- 44t
elseif N1 >= 91 and get(mass) > 44999 and get(mass) < 45999 and speed > 265 and speed < 266 then set(podjem, 1) -- 45t
elseif N1 >= 91 and get(mass) > 45999 and get(mass) < 46999 and speed > 270 and speed < 271 then set(podjem, 1) -- 46t
elseif N1 >= 91 and get(mass) > 46999 and get(mass) < 47999 and speed > 273 and speed < 274 then set(podjem, 1) -- 47t
elseif N1 >= 91 and get(mass) > 47999 and get(mass) < 48999 and speed > 276 and speed < 277 then set(podjem, 1) -- 48t
elseif N1 >= 91 and get(mass) > 48999 and get(mass) < 49999 and speed > 280 and speed < 281 then set(podjem, 1) -- 49t
elseif N1 >= 91 and get(mass) > 49999 and get(mass) < 50999 and speed > 283 and speed < 284 then set(podjem, 1) -- 50t

else set(podjem, 0) 
end

 -- V2
if N1 >= 91 and get(mass) > 29999 and get(mass) < 30999 and speed > 225 then set(bezopas, 1) -- 30t
elseif N1 >= 91 and get(mass) > 30999 and get(mass) < 31999 and speed > 230 and speed < 231 then set(bezopas, 1) -- 31t
elseif N1 >= 91 and get(mass) > 31999 and get(mass) < 32999 and speed > 232 and speed < 233 then set(bezopas, 1) -- 32t
elseif N1 >= 91 and get(mass) > 32999 and get(mass) < 33999 and speed > 236 and speed < 237 then set(bezopas, 1) -- 33t
elseif N1 >= 91 and get(mass) > 33999 and get(mass) < 34999 and speed > 240 and speed < 241 then set(bezopas, 1) -- 34t
elseif N1 >= 91 and get(mass) > 34999 and get(mass) < 35999 and speed > 243 and speed < 244 then set(bezopas, 1) -- 35t
elseif N1 >= 91 and get(mass) > 35999 and get(mass) < 36999 and speed > 246 and speed < 247 then set(bezopas, 1) -- 36t
elseif N1 >= 91 and get(mass) > 36999 and get(mass) < 37999 and speed > 250 and speed < 251 then set(bezopas, 1) -- 37t
elseif N1 >= 91 and get(mass) > 37999 and get(mass) < 38999 and speed > 253 and speed < 254 then set(bezopas, 1) -- 38t
elseif N1 >= 91 and get(mass) > 38999 and get(mass) < 39999 and speed > 255 and speed < 256 then set(bezopas, 1) -- 39t
elseif N1 >= 91 and get(mass) > 39999 and get(mass) < 40999 and speed > 260 and speed < 261 then set(bezopas, 1) -- 40t
elseif N1 >= 91 and get(mass) > 40999 and get(mass) < 41999 and speed > 263 and speed < 264 then set(bezopas, 1) -- 41t
elseif N1 >= 91 and get(mass) > 41999 and get(mass) < 42999 and speed > 267 and speed < 268 then set(bezopas, 1) -- 42t
elseif N1 >= 91 and get(mass) > 42999 and get(mass) < 43999 and speed > 270 and speed < 271 then set(bezopas, 1) -- 43t
elseif N1 >= 91 and get(mass) > 43999 and get(mass) < 44999 and speed > 273 and speed < 274 then set(bezopas, 1) -- 44t
elseif N1 >= 91 and get(mass) > 44999 and get(mass) < 45999 and speed > 276 and speed < 277 then set(bezopas, 1) -- 45t
elseif N1 >= 91 and get(mass) > 45999 and get(mass) < 46999 and speed > 279 and speed < 280 then set(bezopas, 1) -- 46t
elseif N1 >= 91 and get(mass) > 46999 and get(mass) < 47999 and speed > 283 and speed < 284 then set(bezopas, 1) -- 47t
elseif N1 >= 91 and get(mass) > 47999 and get(mass) < 48999 and speed > 285 and speed < 286 then set(bezopas, 1) -- 48t
elseif N1 >= 91 and get(mass) > 48999 and get(mass) < 49999 and speed > 288 and speed < 289 then set(bezopas, 1) -- 49t
elseif N1 >= 91 and get(mass) > 49999 and get(mass) < 50999 and speed > 291 and speed < 292 then set(bezopas, 1) -- 50t

else set(bezopas, 0) 
end

end