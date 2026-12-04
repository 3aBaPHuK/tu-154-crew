addSearchPath (moduleDirectory.. "/imagesdoors/")
local background = sasl.gl.loadImage ("background.png", 0, 0, 1024, 400) --
local red1 = sasl.gl.loadImage ("red.png", 538, 185, 34, 12)
local green1 = sasl.gl.loadImage ("green.png", 538, 185, 34, 12)
local red2 = sasl.gl.loadImage ("red.png", 503, 226, 34, 12)
local green2 = sasl.gl.loadImage ("green.png", 503, 226, 34, 12)
local red3 = sasl.gl.loadImage ("red.png", 857, 226, 34, 12)
local green3 = sasl.gl.loadImage ("green.png", 857, 226, 34, 12)
local yel1 = sasl.gl.loadImage ("yellow.png", 538, 185, 34, 12)
local yel2 = sasl.gl.loadImage ("yellow.png", 503, 226, 34, 12)
local yel3 = sasl.gl.loadImage ("yellow.png", 857, 226, 34, 12)

Century_Gothic = sasl.gl.loadFont ("fonts/gothic.ttf")

clRed = {173.0, 0.0, 0.0, 1.0}

function draw()
sasl.gl.drawTexture(background, 0, 0, 1024, 400, {1.0,1.0,1.0,1.0})


if get(choice_sov) == 1 then
sasl.gl.drawText(Century_Gothic, 159, 322, "Советская", 21.65, false, false, TEXT_ALIGN_LEFT, clRed)
end

if get(choice_mod) == 1 then
sasl.gl.drawText(Century_Gothic, 159, 322, "Современная", 21.65, false, false, TEXT_ALIGN_LEFT, clRed)
end

if get(trap_2_click) == 2 then
sasl.gl.drawText(Century_Gothic, 101, 192, "Кухня", 21.65, false, false, TEXT_ALIGN_LEFT, clRed)
end

drawAll(components)

end

components = {
      -- textureLit {
    	-- position = {0, 0, 1024, 400},
    	-- image = background,
    -- },
 textureLit {
  position = {538, 185, 34, 12},
  image = yel1,
  visible = function()
   return get(door_1_anim) > 0 and get(door_1_anim) < 1
   end,
  },
 textureLit {
  position = {503, 226, 34, 12},
  image = yel2,
  visible = function()
   return get(door_2_anim) > 0 and get(door_2_anim) < 1
   end,
  },
 textureLit {
  position = {857, 226, 34, 12},
  image = yel3,
  visible = function()
   return get(door_3_anim) > 0 and get(door_3_anim) < 1
   end,
  },
  
 textureLit {
  position = {538, 185, 34, 12},
  image = red1,
  visible = function()
   return get(door_1_anim) == 0
   end,
  },
 textureLit {
  position = {538, 185, 34, 12},
  image = green1,
  visible = function()
   return get(door_1_anim) == 1
   end,
  },
  
 textureLit {
  position = {503, 226, 34, 12},
  image = red2,
  visible = function()
   return get(door_2_anim) == 0
   end,
  },
 textureLit {
  position = {503, 226, 34, 12},
  image = green2,
  visible = function()
   return get(door_2_anim) == 1
   end,
  },
  
 textureLit {
  position = {857, 226, 34, 12},
  image = red3,
  visible = function()
   return get(door_3_anim) == 0
   end,
  },
 textureLit {
  position = {857, 226, 34, 12},
  image = green3,
  visible = function()
   return get(door_3_anim) == 1
   end,
  },
  
   textureLit {
  position = {120, 291, 25, 26},
  image = sasl.gl.loadImage ("gal.png"),
  visible = function()
   return get(chocks) == 1
   end,
  },
  
   textureLit {
  position = {166, 265, 25, 26},
  image = sasl.gl.loadImage ("gal.png"),
  visible = function()
   return get(engine_covers) == 1
   end,
  },
  
   textureLit {
  position = {101, 214, 25, 26},
  image = sasl.gl.loadImage ("gal.png"),
  visible = function()
   return get(trap_1_active) == 1
   end,
  },
  
   textureLit {
  position = {101, 186, 25, 26},
  image = sasl.gl.loadImage ("gal.png"),
  visible = function()
   return get(trap_2_active) == 1
   end,
  },
  
   textureLit {
  position = {120, 291, 25, 26},
  image = sasl.gl.loadImage ("krest.png"),
  visible = function()
   return get(chocks) == 0
   end,
  },
  
   textureLit {
  position = {166, 265, 25, 26},
  image = sasl.gl.loadImage ("krest.png"),
  visible = function()
   return get(engine_covers) == 0
   end,
  },
  
   textureLit {
  position = {101, 214, 25, 26},
  image = sasl.gl.loadImage ("krest.png"),
  visible = function()
   return get(trap_1_active) == 0
   end,
  },
  
   textureLit {
  position = {101, 186, 25, 26},
  image = sasl.gl.loadImage ("krest.png"),
  visible = function()
   return get(trap_2_active) == 0 and get(trap_2_click) == 0
   end,
  },
  
     textureLit {
  position = {230, 238, 25, 26},
  image = sasl.gl.loadImage ("gal.png"),
  visible = function()
   return get(fuel_active) == 1
   end,
  },

   textureLit {
  position = {230, 238, 25, 26},
  image = sasl.gl.loadImage ("krest.png"),
  visible = function()
   return get(fuel_active) == 0
   end,
  },

 clickable {
  position = {538, 185, 34, 12},
  cursor = {
   x = -8,
   y = -8,
   width = 31,
   height = 33,
   shape = sasl.gl.loadImage("mc_button.png"),
   hideOSCursor = true,
   },
   onMouseDown = function()
   set(door_1_click, 1)
   set(door_1_status, 1 - get(door_1_status))
   end
   
  },
  
  clickable {
  position = {503, 226, 34, 12},
  cursor = {
   x = -8,
   y = -8,
   width = 31,
   height = 33,
   shape = sasl.gl.loadImage("mc_button.png"),
   hideOSCursor = true,
   },
   onMouseDown = function()
   set(door_2_click, 1)
   set(door_2_status, 1 - get(door_2_status))
   end
   
  },
  
  clickable {
  position = {857, 226, 34, 12},
  cursor = {
   x = -8,
   y = -8,
   width = 31,
   height = 33,
   shape = sasl.gl.loadImage("mc_button.png"),
   hideOSCursor = true,
   },
   onMouseDown = function()
   set(door_3_click, 1)
   set(door_3_status, 1 - get(door_3_status))
   end
   
  },
  
  clickable {
  position = {159, 317, 177, 25},
  cursor = {
   x = -8,
   y = -8,
   width = 31,
   height = 33,
   shape = sasl.gl.loadImage("mc_button.png"),
   hideOSCursor = true,
   },
   onMouseDown = function()
   set(choice_click, 1 + get(choice_click))
   if get(choice_click) > 2 then
   set(choice_click, 1)
   end
   end
   
  },
  
    clickable {
  position = {120, 291, 25, 26},
  cursor = {
   x = -8,
   y = -8,
   width = 31,
   height = 33,
   shape = sasl.gl.loadImage("mc_button.png"),
   hideOSCursor = true,
   },
   onMouseDown = function()
   set(chocks_click, 1 + get(chocks_click))
   if get(chocks_click) > 1 then
   set(chocks_click, 0)
   end
   end
   
  },
  
    clickable {
  position = {166, 265, 25, 26},
  cursor = {
   x = -8,
   y = -8,
   width = 31,
   height = 33,
   shape = sasl.gl.loadImage("mc_button.png"),
   hideOSCursor = true,
   },
   onMouseDown = function()
   set(engine_covers_click, 1 + get(engine_covers_click))
   if get(engine_covers_click) > 1 then
   set(engine_covers_click, 0)
   end
   end
   
  },
  
    clickable {
  position = {101, 214, 25, 26},
  cursor = {
   x = -8,
   y = -8,
   width = 31,
   height = 33,
   shape = sasl.gl.loadImage("mc_button.png"),
   hideOSCursor = true,
   },
   onMouseDown = function()
   set(trap_1_click, 1 + get(trap_1_click))
   if get(trap_1_click) > 1 then
   set(trap_1_click, 0)
   elseif get(trap_1_click) > 3 then
   set(trap_1_click, 0)
   end
   end
   
  },
  
    clickable {
  position = {101, 186, 25, 26},
  cursor = {
   x = -8,
   y = -8,
   width = 31,
   height = 33,
   shape = sasl.gl.loadImage("mc_button.png"),
   hideOSCursor = true,
   },
   onMouseDown = function()
   set(trap_2_click, 1 + get(trap_2_click))
   if get(trap_2_click) > 2 then
   set(trap_2_click, 0)
   elseif get(trap_2_click) > 3 then
   set(trap_2_click, 0)
   end
   end
   
  },
  
      clickable {
  position = {230, 238, 25, 26},
  cursor = {
   x = -8,
   y = -8,
   width = 31,
   height = 33,
   shape = sasl.gl.loadImage("mc_button.png"),
   hideOSCursor = true,
   },
   onMouseDown = function()
   set(fuel_click, 1 + get(fuel_click))
   if get(fuel_click) > 1 then
   set(fuel_click, 0)
   end
   end
   
  },
  
}
