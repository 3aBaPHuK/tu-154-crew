
tahoma = sasl.gl.loadFont ("fonts/tahoma.ttf")
clBlc = {1, 1, 1, 1}
local last_char_hight_1 = " "
local char_hight = {}
local str_hight = ""
local chars_mh = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"}
local onMouseKnob_1 = 0

--defineProperty("delta_higt_calc", createGlobalPropertyi("cust/t134/navigation/delta_higt_calc"))

function draw()
      drawAll(components)

      if get(register_handler) == true and input_onMouse_status.inp_dltHight == 0 then
            drawRectangle(0, 0, 56, 18, {0, 0, 1, 0})
      elseif get(register_handler) == false and input_onMouse_status.inp_dltHight == 1 then
            drawRectangle(0, 0, 56, 18, {0, 0.5, 1, 0.7})
      end
      sasl.gl.drawText(tahoma, 26, 2, get(delta_higt_calc), 20, false, false, TEXT_ALIGN_CENTER, clBlc)
end

local function process_key_hght(char, vkey, shift, ctrl, alt, event)

      if event == KB_DOWN_EVENT then
            if char == SASL_KEY_ESCAPE or char == SASL_KEY_RETURN then
                  char_hight = {}
                  str_hight = ""
                  return true
            end

            if #char_hight > 4 then
                  table.remove(char_hight)
            end

            if vkey == SASL_VK_DELETE then
                  char_hight = {}
                  str_hight = ""
            else last_char_hight_1 = string.char(char)
                  for _, v in ipairs(chars_mh) do
                        if v == last_char_hight_1 then
                              char_hight[#char_hight + 1] = last_char_hight_1
                              str_hight = table.concat(char_hight)   
                          break
                        end
                  end                  
            end

            if str_hight ~= "" or tonumber(str_hight) ~= nil  then
                  set(delta_higt_calc, tonumber(str_hight)) 
            else set(delta_higt_calc, 0)
            end
      end
      return false
end

function onMouseDown() register_handler(process_key_hght)
  if input_onMouse_status.inp_zpu ~= 1 and input_onMouse_status.inp_vertSpd ~= 1 and input_onMouse_status.inp_feet_m ~= 1
  and input_onMouse_status.inp_nm_km ~= 1 and input_onMouse_status.inp_gpa_mm ~= 1 then
        input_onMouse_status.inp_dltHight = 1
  end    
return true 
end
