--include "input_zpu"

--[[defineProperty("gpa_mm_calc", createGlobalPropertyi("cust/t134/navigation/gpa_mm_calc"))
defineProperty("nm_km_calc", createGlobalPropertyi("cust/t134/navigation/nm_km_calc"))
defineProperty("ft_m_calc", createGlobalPropertyi("cust/t134/navigation/ft_m_calc"))
defineProperty("vertSpd_desCulac", createGlobalPropertyi("cust/t134/navigation/vertSpd_desCulac"))
defineProperty("delta_higt_calc", createGlobalPropertyi("cust/t134/navigation/delta_higt_calc"))
defineProperty("lur_zpu_calc", createGlobalPropertyi("cust/t134/navigation/lur_zpu_calc"))--]]

addSearchPath (moduleDirectory.. "/images/")
local background_nas = sasl.gl.loadImage ("background_nas.png", 0, 0, 1024, 400) -- 
local zuk_needle = sasl.gl.loadImage ("lbu_needle_2D.png", 50, 122, 8, 110)       ----- from the down left corner
local lbu_needle_2D = sasl.gl.loadImage ("lbu_needle_2D.png", 298, 0, 78, 200)
local nas_cork = sasl.gl.loadImage ("lbu_needle_2D.png", 20, 86, 71, 71)
local zuk_sw = sasl.gl.loadImage ("lbu_needle_2D.png", 23, 19, 64, 64) 
local nas_b = sasl.gl.loadImage ("lbu_needle_2D.png", 210, 0, 48, 200)
local nas_c = sasl.gl.loadImage ("lbu_needle_2D.png", 127, 0, 48, 200)
local ni_1000 = sasl.gl.loadImage ("background_nas.png", 843, 217, 94, 96)
local sau_on_lit = sasl.gl.loadImage ("background_nas.png", 61, 104, 36, 36)
local ks8_lat_sw = sasl.gl.loadImage ("lbu_needle_2D.png", 403, 83, 117, 117)
local tmbUp = sasl.gl.loadImage ("sw.png", 127, 100, 71, 109)
local tmbDwn = sasl.gl.loadImage ("sw.png", 129, 0, 71, 109)
local tmbLeft = sasl.gl.loadImage ("sw.png", 0, 155, 120, 100)
local tmbRight = sasl.gl.loadImage ("sw.png", 0, 0, 120, 100)
local tmbCenter = sasl.gl.loadImage ("sw.png", 226, 123, 109, 109)
--local draw_bkg = sasl.gl.loadImage ("lbu_needle_2D.png", 462, 9, 58, 30)

rot_click = sasl.al.loadSample ("sounds/rot_click.wav")
button = sasl.al.loadSample ("sounds/button.wav")
tumbler = sasl.al.loadSample ("sounds/tumbler.wav")
metal_switch = sasl.al.loadSample ("sounds/metal_switch.wav")

tahoma = sasl.gl.loadFont ("fonts/tahoma.ttf")
clBlc = {1, 1, 1, 1}

local turn_radius = 0
local turn_angle = 0
local lur = 0
local bur = 0
local t_turne = 0

local altd = 0
local desc_time = 0
local desc_dist = 0

local mtrs = 0
local kmtrs = 0
local mm_rt_st = 0

local main_spare_flag = 0

local nas_C_ = 0


function draw()
      drawAll(components)

      sasl.gl.drawText(tahoma, 461, 143, round(get(nas_b_needle), 1), 22, false, false, TEXT_ALIGN_CENTER, clBlc)
      sasl.gl.drawText(tahoma, 461, 364, round(get(nas_c_needle), 1), 22, false, false, TEXT_ALIGN_CENTER, clBlc)
      sasl.gl.drawText(tahoma, 747, 364, get(map_angle), 22, false, false, TEXT_ALIGN_CENTER, clBlc)
      sasl.gl.drawText(tahoma, 84, 370, get(latitud_cor), 22, false, false, TEXT_ALIGN_CENTER, clBlc)
      sasl.gl.drawText(tahoma, 250, 64, round(lur, 1), 21, false, false, TEXT_ALIGN_CENTER, clBlc)
      sasl.gl.drawText(tahoma, 250, 19, round(bur, 1), 21, false, false, TEXT_ALIGN_CENTER, clBlc)
      if desc_dist == desc_dist then
            sasl.gl.drawText(tahoma, 488, 19, round(desc_dist / 1000, 1), 21, false, false, TEXT_ALIGN_CENTER, clBlc)
      else sasl.gl.drawText(tahoma, 488, 19, "Err", 21, false, false, TEXT_ALIGN_CENTER, clBlc)
      end
      if desc_time == desc_time then
            sasl.gl.drawText(tahoma, 645, 19, round(desc_time / 60, 1), 21, false, false, TEXT_ALIGN_CENTER, clBlc)
      else sasl.gl.drawText(tahoma, 645, 19, "Err", 21, false, false, TEXT_ALIGN_CENTER, clBlc)
      end
      sasl.gl.drawText(tahoma, 980, 101, round(mtrs, 0), 21, false, false, TEXT_ALIGN_CENTER, clBlc)
      sasl.gl.drawText(tahoma, 980, 61, round(kmtrs, 0), 21, false, false, TEXT_ALIGN_CENTER, clBlc)
      sasl.gl.drawText(tahoma, 988, 19, round(mm_rt_st, 0), 21, false, false, TEXT_ALIGN_CENTER, clBlc)
      if get(MK_GPK_mode) == 0 then
            drawRectangle(103, 331, 27, 11, {0, 0, 0, 1})
      else  drawRectangle(31, 331, 27, 11, {0, 0, 0, 1})
      end
      --sasl.gl.drawTexture(draw_bkg, 59, 368, 36, 22)
      
end

components = {
      textureRotate {
      position = {554, 266, 94, 96},
      image = ni_1000,
      angle = function()
                  return  nas_c_1000
                end,
    },
      textureLit {
    	position = {0, 0, 1024, 400},
    	image = background_nas,
    },
      textureRotate {
      position = {26, 76, 106, 106},
      image = ks8_lat_sw,
      angle = function()
                  return get(latitud_cor_anim)
                end,
    },
      textureRotate_CR {
  
      position = {879, 222, 16, 220},
      image = zuk_needle,
      angle = function()
                  return get(map_angle)
                end,
      rx = 10,
      ry = 46,
    },
      textureRotate {
  
      position = {818, 194, 138, 138},
      image = nas_cork,
      angle = function()
                  return 0
                end,
    },

      textureRotate {
  
      position = {833, 210, 109, 109},
      image = zuk_sw,
      angle = function()
                  return get(map_angle)
                end,

    },

      textureRotate_CR {
  
      position = {589, 256, 26, 105},
      image = nas_b,
      angle = function()
                  return nas_b_ndl
                end,
      rx = 13,
      ry = 12, -- 4
    },

      textureRotate_CR {
  
      position = {588, 256, 26, 105},
      image = nas_c,
      angle = function()
                  return nas_c_ndl                                                                      
                end,
      rx = 13,
      ry = 12,
    },
      textureLit {
      position = {302, 203, 25, 25},
      image = sau_on_lit,
      visible = function()
            return get(SAU_on) > 0
            end,
    },

      textureRotate_CR {
  
      position = {291, 251, 43, 110},
      image = get(lbu_needle_2D),
      angle = function()
                  return lbu_ndl
                end,
      rx = 23,
      ry = 37,
    },
      textureLit {
      position = {102, 218, 19, 29},
      image = tmbUp,
      visible = function()
            return get(dg_main_spare_sw) == 0
            end,
    },
      textureLit {
      position = {102, 210, 19, 26},
      image = tmbDwn,
      visible = function()
            return get(dg_main_spare_sw) == 1
            end,
    },
      textureLit {
      position = {35, 218, 19, 29},
      image = tmbUp,
      visible = function()
            return get(dg_north_south_sw) == 0
            end,
    },
      textureLit {
      position = {35, 210, 19, 26},
      image = tmbDwn,
      visible = function()
            return get(dg_north_south_sw) == 1
            end,
    },

      textureLit {
      position = {58, 276, 30, 26}, --{68, 230, 19, 26},
      image = tmbLeft,
      visible = function()
            return get(ks_8_zk_correction_anim) == -1
            end,
    },
      textureLit {
      position = {67, 267, 30, 26}, --{68, 230, 19, 26},
      image = tmbRight,
      visible = function()
            return get(ks_8_zk_correction_anim) == 1
            end,
    },

      textureLit {
      position = {62, 264, 36, 36}, --{68, 230, 19, 26},
      image = tmbCenter,
      visible = function()
            return get(ks_8_zk_correction_anim) == 0
            end,
    },

      clickable {
            position = {20, 254, 33, 40},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_lft.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  if get(ks_8_zk_correction_anim) == 0 then
                        set(ks_8_zk_correction_anim, -1)
                  end
            return true
            end,
            onMouseUp = function()
                  if get(ks_8_zk_correction_anim) == -1 then
                        set(ks_8_zk_correction_anim, 0)
                  end
                  return true
                  end,
            },
      clickable {
            position = {95, 254, 33, 40},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_rgt.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  if get(ks_8_zk_correction_anim) == 0 then
                        set(ks_8_zk_correction_anim, 1)
                  end
            return true
            end,
            onMouseUp = function()
                  if get(ks_8_zk_correction_anim) == 1 then
                        set(ks_8_zk_correction_anim, 0)
                  end
                  return true
                  end,
            },
      clickable {
            position = {584, 271, 53, 53},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
            sasl.commandOnce(sasl.findCommand("SCS/t134/commands/set_nas_c_zero"))
            return false
            end
            },
      clickable {
            position = {584, 162, 53, 53},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
            sasl.commandOnce(sasl.findCommand("SCS/t134/commands/set_nas_b_zero"))
            return false
            end
            },  --
      clickable {
            position = {203, 158, 64, 64},
            cursor = { 
                  x =  -8,
                  y =  -8,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.commandOnce(findCommand("SCS/t134/commands/set_SAU_ON"))
                  return false
                  end
            },
      clickable {
            position = {314, 158, 64, 64},
            cursor = { 
                  x =  -12,
                  y =  -12,
                  width = 32,
                  height = 47,
                  shape = sasl.gl.loadImage("mc_rot3_lft.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_LEFT then
                        set(lbu_coord_counter, get(lbu_coord_counter) - 5)
                  end
                  return true
                  end,
            onMouseHold = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_RIGHT then
                        set(lbu_coord_counter, get(lbu_coord_counter) - 1)
                  end
                  return true
                  end,
            onMouseWheel = function(x,y,w,h,r,t,clicks)
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if clicks > 0 then set(lbu_coord_counter, get(lbu_coord_counter) + 0.25) -- 1
                  elseif clicks < 0 then set(lbu_coord_counter, get(lbu_coord_counter) - 0.25)
                  end
            return false
            end,
            },
            clickable {
            position = {412, 158, 64, 64},
            cursor = { 
                  x =  -12,
                  y =  -12,
                  width = 32,
                  height = 47,
                  shape = sasl.gl.loadImage("mc_rot3_rgt.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_LEFT then
                        set(lbu_coord_counter, get(lbu_coord_counter) + 5)
                  end
                  return true
                  end,
            onMouseHold = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_RIGHT then
                        set(lbu_coord_counter, get(lbu_coord_counter) + 1)
                  end
                  return true
                  end,
            onMouseWheel = function(x,y,w,h,r,t,clicks)
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if clicks > 0 then set(lbu_coord_counter, get(lbu_coord_counter) + 0.25)--1
                  elseif clicks < 0 then set(lbu_coord_counter, get(lbu_coord_counter) - 0.25)
                  end
                  return false
                  end,
            },
            clickable {
            position = {688, 287, 32, 36},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 32,
                  height = 47,
                  shape = sasl.gl.loadImage("mc_rot3_lft.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_LEFT then
                        set(nas_b_coord, get(nas_b_coord) - 100)
                  end
                  return true
                  end,
            onMouseHold = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_RIGHT then
                        set(nas_b_coord, get(nas_b_coord) - 10)
                  end
                  return true
                  end,
            onMouseWheel = function(x,y,w,h,r,t,clicks)
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if clicks > 0 then set(nas_b_coord, get(nas_b_coord) + 1) -- 10
                  elseif clicks < 0 then set(nas_b_coord, get(nas_b_coord) - 1)
                  end
            return false
            end,
            },
              clickable {
            position = {726, 287, 32, 36},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 32,
                  height = 47,
                  shape = sasl.gl.loadImage("mc_rot3_rgt.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_LEFT then
                        set(nas_b_coord, get(nas_b_coord) + 100)
                  end
                  return true
                  end,
            onMouseHold = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_RIGHT then
                        set(nas_b_coord, get(nas_b_coord) + 10)
                  end
                  return true
                  end,
            onMouseWheel = function(x,y,w,h,r,t,clicks)
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if clicks > 0 then set(nas_b_coord, get(nas_b_coord) + 1) --10
                  elseif clicks < 0 then set(nas_b_coord, get(nas_b_coord) - 1)
                  end
            return false
            end,
            },
            clickable {
            position = {688, 191, 32, 46},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 32,
                  height = 47,
                  shape = sasl.gl.loadImage("mc_rot3_lft.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_LEFT then
                        set(nas_c_coord, get(nas_c_coord) - 100)
                  end
                  return true
                  end,
            onMouseHold = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_RIGHT then
                        set(nas_c_coord, get(nas_c_coord) - 10)
                  end
                  return true
                  end,
            onMouseWheel = function(x,y,w,h,r,t,clicks)
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if clicks > 0 then set(nas_c_coord, get(nas_c_coord) + 1) --10
                  elseif clicks < 0 then set(nas_c_coord, get(nas_c_coord) - 1)
                  end
            return false
            end,
            },
            clickable {
            position = {726, 191, 32, 46},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 32,
                  height = 47,
                  shape = sasl.gl.loadImage("mc_rot3_rgt.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_LEFT then
                        set(nas_c_coord, get(nas_c_coord) + 100)
                  end
                  return true
                  end,
            onMouseHold = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_RIGHT then
                        set(nas_c_coord, get(nas_c_coord) + 10)
                  end
                  return true
                  end,
            onMouseWheel = function(x,y,w,h,r,t,clicks)
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if clicks > 0 then set(nas_c_coord, get(nas_c_coord) + 1) --10
                  elseif clicks < 0 then set(nas_c_coord, get(nas_c_coord) - 1)
                  end
                  return false
                  end,
            },            
            clickable {
            position = {802, 238, 57, 62},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 40,
                  height = 47,
                  shape = sasl.gl.loadImage("mc_rot3_lft.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_LEFT then
                        sasl.commandOnce(sasl.findCommand("SCS/t134/commands/set_map_angle_pos"))
                  end
                  --set(map_angle, get(map_angle) + 9)
                  return true
                  end,
            onMouseHold = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_RIGHT then
                       set(map_angle, get(map_angle) + 4) 
                        --sasl.commandOnce(sasl.findCommand("SCS/t134/commands/set_map_angle_pos"))
                  end
                  --
                  return true
                  end,
            onMouseWheel = function(x,y,w,h,r,t,clicks)
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if clicks > 0 then sasl.commandOnce(sasl.findCommand("SCS/t134/commands/set_map_angle_pos"))
                  elseif clicks < 0 then sasl.commandOnce(sasl.findCommand("SCS/t134/commands/set_map_angle_neg"))
                  end
            return false
            end,
            },
             clickable {
            position = {924, 238, 57, 62},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 40,
                  height = 47,
                  shape = sasl.gl.loadImage("mc_rot3_rgt.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_LEFT then
                        sasl.commandOnce(sasl.findCommand("SCS/t134/commands/set_map_angle_neg"))
                  end
                  --set(map_angle, get(map_angle) - 9)
                  return true
                  end,
            onMouseHold = function()
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if button == MB_RIGHT then
                        set(map_angle, get(map_angle) - 4)
                        --sasl.commandOnce(sasl.findCommand("SCS/t134/commands/set_map_angle_neg"))
                  end
                  
                  return true
                  end,
            onMouseWheel = function(x,y,w,h,r,t,clicks)
                  sasl.al.playSample(rot_click, false)
                  sasl.al.setSampleGain (rot_click, 250)
                  if clicks > 0 then sasl.commandOnce(sasl.findCommand("SCS/t134/commands/set_map_angle_pos"))
                  elseif clicks < 0 then sasl.commandOnce(sasl.findCommand("SCS/t134/commands/set_map_angle_neg"))
                  end
                  return false
                  end,
            },
            clickable {
            position = {60, 17, 41, 41},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 41,
                  height = 41,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(button, false)
                  sasl.al.setSampleGain (button, 250)
                  set(ks_8_fast_adj_knob_anim, 1)
                  return true
                  end,
            onMouseUp = function()
                  sasl.al.playSample(button, false)
                  sasl.al.setSampleGain (button, 250)
                  set(ks_8_fast_adj_knob_anim, 0)
                  return true
                  end,
            },
            clickable {
            position = {102, 218, 26, 26},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 41,
                  height = 41,
                  shape = sasl.gl.loadImage("mc_up_dn.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(tumbler, false)
                  sasl.al.setSampleGain (tumbler, 250)
                  sasl.commandOnce(sasl.findCommand("SCS/t134/commands/dg_first_second"))
                  --[[if get(dg_main_spare_sw) == 0 then
                        set(dg_main_spare_sw, 1)
                        main_spare_flag = 1
                  else set(dg_main_spare_sw, 0)
                        main_spare_flag = 1
                  end--]]
                  return true
                  end,
            },
            clickable {
            position = {35, 218, 19, 26},
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 41,
                  height = 41,
                  shape = sasl.gl.loadImage("mc_up_dn.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.playSample(tumbler, false)
                  sasl.al.setSampleGain (tumbler, 250)
                  if get(dg_north_south_sw) == 0 then
                        set(dg_north_south_sw, 1)
                  else set(dg_north_south_sw, 0)
                  end
                  return true
                  end,
            },
            clickable {
            position = {56, 76, 70, 70}, -- 26
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 32,
                  height = 47,
                  shape = sasl.gl.loadImage("mc_rot3_rgt.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                        sasl.al.setSampleGain (rot_click, 250)
                        if get(latitud_cor) > 0 and get(latitud_cor) < 90 then
                             sasl.al.playSample(rot_click, false) 
                        end
                        set(latitud_cor, get(latitud_cor) - 1)
                        if get(latitud_cor) < 0 then
                              set(latitud_cor, 0)
                        elseif get(latitud_cor) > 90 then
                              set(latitud_cor, 90)
                        end
                  return false
                  end,
            onMouseWheel = function(x,y,w,h,r,t,clicks)
                   sasl.al.setSampleGain (rot_click, 250)
                  if get(latitud_cor) > 0 and get(latitud_cor) < 90 then
                        sasl.al.playSample(rot_click, false)
                  end
                  if clicks > 0 then set(latitud_cor, get(latitud_cor) + 1)
                  elseif clicks < 0 then set(latitud_cor, get(latitud_cor) - 1)
                  end
                  if get(latitud_cor) < 0 then
                        set(latitud_cor, 0)
                  elseif get(latitud_cor) > 90 then
                        set(latitud_cor, 90)
                  end
                  return false
                  end,
            },
            clickable {
            position = {6, 76, 70, 70}, -- 26
            cursor = { 
                  x =  -10,
                  y =  -10,
                  width = 32,
                  height = 47,
                  shape = sasl.gl.loadImage("mc_rot3_lft.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                  sasl.al.setSampleGain (rot_click, 250)
                  if get(latitud_cor) > 0 and get(latitud_cor) < 90 then
                        sasl.al.playSample(rot_click, false)
                  end
                  set(latitud_cor, get(latitud_cor) + 1)
                  if get(latitud_cor) < 0 then
                        set(latitud_cor, 0)
                  elseif get(latitud_cor) > 90 then
                        set(latitud_cor, 90)
                  end
                  return false
                  end,
            onMouseWheel = function(x,y,w,h,r,t,clicks)
                  sasl.al.setSampleGain (rot_click, 250)
                  if get(latitud_cor) > 0 and get(latitud_cor) < 90 then
                       sasl.al.playSample(rot_click, false) 
                  end
                  if clicks > 0 then set(latitud_cor, get(latitud_cor) + 1)
                  elseif clicks < 0 then set(latitud_cor, get(latitud_cor) - 1)
                  end
                  if get(latitud_cor) < 0 then
                        set(latitud_cor, 0)
                  elseif get(latitud_cor) > 90 then
                        set(latitud_cor, 90)
                  end
                  return false
                  end,
            },
            clickable {
            position = {340, 85, 50, 25}, -- 26
            cursor = { 
                  x =  -8,
                  y =  -8,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                        sasl.al.setSampleGain (button, 250)
                        sasl.al.playSample(button, false)
                        turn_radius = (get(grspd) * 0.278)^2 / 3.571
                        turn_angle = math.rad(get(ks8_course) - get(lur_zpu_calc)) -- radians!
                        lur = (math.abs(turn_radius * math.tan(0.5 * turn_angle)) ) / 1000
                        bur = (lur * math.sin(turn_angle)) * -1
                  return false
                  end,
            },
            clickable {
            position = {603, 59, 50, 25}, --position = {467, 85, 50, 25}, S !!
            cursor = { 
                  x =  -8,
                  y =  -8,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                        sasl.al.setSampleGain (button, 250)
                        sasl.al.playSample(button, false)
                        altd = get(delta_higt_calc)
                        desc_time = altd / get(vertSpd_desCulac) -- /60
                        desc_dist = (get(grspd) * 0.278) * desc_time -- / 1000
                  return false
                  end,
            },
            clickable {
            position = {840, 96, 50, 25},
            cursor = { 
                  x =  -8,
                  y =  -8,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                        sasl.al.setSampleGain (button, 250)
                        sasl.al.playSample(button, false)
                        mtrs = get(ft_m_calc) * 0.3048
                  return false
                  end,
            },
            clickable {
            position = {838, 57, 50, 25},
            cursor = { 
                  x =  -8,
                  y =  -8,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                        sasl.al.setSampleGain (button, 250)
                        sasl.al.playSample(button, false)
                        kmtrs = get(nm_km_calc) * 1.852 -- 1.6093
                  return false
                  end,
            },
            clickable {
            position = {838, 17, 50, 25},
            cursor = { 
                  x =  -8,
                  y =  -8,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                        sasl.al.setSampleGain (button, 250)
                        sasl.al.playSample(button, false)
                        mm_rt_st = get(gpa_mm_calc) * 0.750064                
                  return false
                  end,
            },
            clickable {
            position = {61, 330, 50, 25},
            cursor = { 
                  x =  -8,
                  y =  -8,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                        sasl.al.setSampleGain (metal_switch, 250)
                        sasl.al.playSample(metal_switch, false)
                        if get(MK_GPK_mode) == 0 then
                              set(MK_GPK_mode, 1)
                        else set(MK_GPK_mode, 0)
                        end              
                  return false
                  end,
            },

            clickable {
            position = {280, 220, 64, 64},
            cursor = { 
                  x =  -6,
                  y =  -6,
                  width = 31,
                  height = 33,
                  shape = sasl.gl.loadImage("mc_button.png"),
                  hideOSCursor = true,
                  },
            onMouseDown = function()
                        --set(lbu_coord_counter, 0)
                        sasl.commandOnce(findCommand("SCS/t134/commands/lbu_coord_counter_setzero"))
                  return false
                  end,
            },
            
}


function update()

      if get(map_angle) > 360 then
            set(map_angle, math.abs( 360 - get(map_angle)) )
      end
     --[[ if get(map_angle) < -360 then
            set(map_angle, math.abs( 360 + get(map_angle)) )
      end--]]
      if get(map_angle) < 0 then
            set(map_angle, math.abs( 360 + get(map_angle)) )
      elseif get(map_angle) == 0 then
            set(map_angle, 360)
      end

      interpolate_nas_c_needle = createLinearInterpolator({0, 50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950, 1000}, 
      {0, 17.5, 35, 70.5, 106, 142, 178, 215.5, 252.5, 289, 325, 342.5, 359.9})
      nas_c_ndl = interpolateLinear (interpolate_nas_c_needle, get(nas_c_needle))

      interpolate_nas_b_needle = createLinearInterpolator({0, 50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 950, 1000}, 
      {0, 17.5, 35, 70.5, 106, 142, 178, 215.5, 252.5, 289, 325, 342.5, 359.9})
      nas_b_ndl = interpolateLinear (interpolate_nas_b_needle, get(nas_b_needle))

      interpolate_lbu_needle = createLinearInterpolator({-25, -20, -15, -10, -5, 0, 5, 10, 15, 20, 25}, 
      {-150, -121, -90.5, -61, -30.5, 0, 30.5, 61.5, 91.5, 121, 151})
      lbu_ndl = interpolateLinear (interpolate_lbu_needle, get(LBU_needle))

      interpolate_nas_c_1000 = createLinearInterpolator({0, 500, 1000, 1500, 2000, 2500, 3000, 3500, 4000, 4500}, 
      {0, -35, -70, -107, -143, -181, -218, -254, -290, -327})
      nas_c_1000 = interpolateLinear (interpolate_nas_c_1000, get(nas_c_needle))

      interpolate_ks_lat_corr = createLinearInterpolator({0, 10, 20, 30, 40, 50, 60, 70, 80, 90}, 
      {0, -57, -111, -160.5, -199.5, -236, -260.5, -276.5, -287.8, -293.8})
      latitud_cor_anim = interpolateLinear (interpolate_ks_lat_corr, get(latitud_cor))

          --t_turne = math.abs((math.deg(turn_angle) / 360) * ((6.28 * turn_radius) / get(true_airspeed))) / 60-- sec
      --sasl.logInfo("--------- t_turne: ".. t_turne.. "---------")

          
end


