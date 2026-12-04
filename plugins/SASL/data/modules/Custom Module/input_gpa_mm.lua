
tahoma = sasl.gl.loadFont ("fonts/tahoma.ttf")
clBlc = {1, 1, 1, 1}
local last_char_gpa_mm = " "
local char_gpa_mm = {}
local str_gpa_mm = ""
local chars_gpa_mm = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"}

--defineProperty("gpa_mm_calc", createGlobalPropertyi("cust/t134/navigation/gpa_mm_calc"))

function draw()
      drawAll(components)
      
      if get(register_handler) == true and input_onMouse_status.inp_gpa_mm == 0 then
            drawRectangle(1, 0, 47, 19, {0, 0, 1, 0})
      elseif get(register_handler) == false and input_onMouse_status.inp_gpa_mm == 1 then
            drawRectangle(1, 0, 47, 19, {0, 0.5, 1, 0.7})
      end
      sasl.gl.drawText(tahoma, 24, 2, get(gpa_mm_calc), 20, false, false, TEXT_ALIGN_CENTER, clBlc)
end

local function process_key_gpa_mm(char, vkey, shift, ctrl, alt, event)

      if event == KB_DOWN_EVENT then
            if char == SASL_KEY_ESCAPE or char == SASL_KEY_RETURN then
                  char_gpa_mm = {}
                  str_gpa_mm = ""
                  return true
            end

            if #char_gpa_mm > 3 then
                  table.remove(char_gpa_mm)
            end

            if vkey == SASL_VK_DELETE then
                  char_gpa_mm = {}
                  str_gpa_mm = ""
            else last_char_gpa_mm = string.char(char)
                  for _, v in ipairs(chars_gpa_mm) do
                        if v == last_char_gpa_mm then
                              char_gpa_mm[#char_gpa_mm + 1] = last_char_gpa_mm
                              str_gpa_mm = table.concat(char_gpa_mm)   
                          break
                        end
                  end                  
            end

            if str_gpa_mm ~= "" or tonumber(str_gpa_mm) ~= nil  then
                  set(gpa_mm_calc, tonumber(str_gpa_mm)) 
            else set(gpa_mm_calc, 0)
            end
      end
      return false
end

function onMouseDown() register_handler(process_key_gpa_mm)
   if input_onMouse_status.inp_zpu ~= 1 and input_onMouse_status.inp_vertSpd ~= 1 and input_onMouse_status.inp_dltHight ~= 1
   and input_onMouse_status.inp_feet_m ~= 1 and input_onMouse_status.inp_nm_km ~= 1 then
         input_onMouse_status.inp_gpa_mm = 1
   end    
return true 
end