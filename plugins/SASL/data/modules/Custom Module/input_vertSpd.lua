
local tahoma = sasl.gl.loadFont ("fonts/tahoma.ttf")
local clBlc = {1, 1, 1, 1}
local last_char_vertSpd = " "
local char_vertSpd = {}
local str_vertSpd = ""
local chars_mhv = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"}
--local onMouseKnob_1 = 0

--defineProperty("vertSpd_desCulac", createGlobalPropertyi("cust/t134/navigation/vertSpd_desCulac"))

function draw()
      drawAll(components)

      if get(register_handler) == true and input_onMouse_status.inp_vertSpd == 0 then
            drawRectangle(0, 0, 44, 18, {0, 0, 1, 0})
      elseif get(register_handler) == false and input_onMouse_status.inp_vertSpd == 1 then
            drawRectangle(0, 0, 44, 18, {0, 0.5, 1, 0.7})
      end
      sasl.gl.drawText(tahoma, 21, 2, get(vertSpd_desCulac), 20, false, false, TEXT_ALIGN_CENTER, clBlc)
end

local function process_key_ver_spd(char, vkey, shift, ctrl, alt, event)

      if event == KB_DOWN_EVENT then
            if char == SASL_KEY_ESCAPE or char == SASL_KEY_RETURN then
                  char_vertSpd = {}
                  str_vertSpd = ""
                  return true
            end

            if #char_vertSpd > 1 then
                  table.remove(char_vertSpd)
            end

            if vkey == SASL_VK_DELETE then
                  char_vertSpd = {}
                  str_vertSpd = ""
            else last_char_vertSpd = string.char(char)
                  for _, v in ipairs(chars_mhv) do
                        if v == last_char_vertSpd then
                              char_vertSpd[#char_vertSpd + 1] = last_char_vertSpd
                              str_vertSpd = table.concat(char_vertSpd)   
                          break
                        end
                  end                  
            end

            if str_vertSpd ~= "" or tonumber(str_vertSpd) ~= nil  then
                  set(vertSpd_desCulac, tonumber(str_vertSpd)) 
            else set(vertSpd_desCulac, 0)
            end
      end
      return false
end

function onMouseDown() register_handler(process_key_ver_spd)
  if input_onMouse_status.inp_zpu ~= 1 and input_onMouse_status.inp_dltHight ~= 1 and input_onMouse_status.inp_feet_m ~= 1
  and input_onMouse_status.inp_nm_km ~= 1 and input_onMouse_status.inp_gpa_mm ~= 1 then
        input_onMouse_status.inp_vertSpd = 1
  end    
return true 
end
