
tahoma = sasl.gl.loadFont ("fonts/tahoma.ttf")
clBlc = {1, 1, 1, 1}
local last_char_nm_km = " "
local char_nm_km = {}
local str_nm_km = ""
local chars_nm_km = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"}

--defineProperty("nm_km_calc", createGlobalPropertyi("cust/t134/navigation/nm_km_calc"))

function draw()
      drawAll(components)
      
      if get(register_handler) == true and input_onMouse_status.inp_nm_km == 0 then
            drawRectangle(0, 0, 64, 19, {0, 0, 1, 0})
      elseif get(register_handler) == false and input_onMouse_status.inp_nm_km == 1 then
            drawRectangle(0, 0, 64, 19, {0, 0.5, 1, 0.7})
      end
      sasl.gl.drawText(tahoma, 32, 3, get(nm_km_calc), 20, false, false, TEXT_ALIGN_CENTER, clBlc)
end

local function process_key_ft_m(char, vkey, shift, ctrl, alt, event)

      if event == KB_DOWN_EVENT then
            if char == SASL_KEY_ESCAPE or char == SASL_KEY_RETURN then
                  char_nm_km = {}
                  str_nm_km = ""
                  return true
            end

            if #char_nm_km > 3 then
                  table.remove(char_nm_km)
            end

            if vkey == SASL_VK_DELETE then
                  char_nm_km = {}
                  str_nm_km = ""
            else last_char_nm_km = string.char(char)
                  for _, v in ipairs(chars_nm_km) do
                        if v == last_char_nm_km then
                              char_nm_km[#char_nm_km + 1] = last_char_nm_km
                              str_nm_km = table.concat(char_nm_km)   
                          break
                        end
                  end                  
            end

            if str_nm_km ~= "" or tonumber(str_nm_km) ~= nil  then
                  set(nm_km_calc, tonumber(str_nm_km)) 
            else set(nm_km_calc, 0)
            end
      end
      return false
end

function onMouseDown() register_handler(process_key_ft_m)
   if input_onMouse_status.inp_zpu ~= 1 and input_onMouse_status.inp_vertSpd ~= 1 and input_onMouse_status.inp_dltHight ~= 1
   and input_onMouse_status.inp_feet_m ~=1 and input_onMouse_status.inp_gpa_mm ~= 1 then
         input_onMouse_status.inp_nm_km = 1
   end    
return true 
end