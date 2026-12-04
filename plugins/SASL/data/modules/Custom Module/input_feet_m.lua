
tahoma = sasl.gl.loadFont ("fonts/tahoma.ttf")
clBlc = {1, 1, 1, 1}
local last_char_ft_m = " "
local char_ft_m = {}
local str_ft_m = ""
local chars_mFt = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"}

--defineProperty("ft_m_calc", createGlobalPropertyi("cust/t134/navigation/ft_m_calc"))

function draw()
      drawAll(components)
      
      if get(register_handler) == true and input_onMouse_status.inp_feet_m == 0 then
            drawRectangle(0, 0, 66, 18, {0, 0, 1, 0})
      elseif get(register_handler) == false and input_onMouse_status.inp_feet_m == 1 then
            drawRectangle(0, 0, 66, 18, {0, 0.5, 1, 0.7})
      end
      sasl.gl.drawText(tahoma, 32, 2, get(ft_m_calc), 20, false, false, TEXT_ALIGN_CENTER, clBlc)
end

local function process_key_ft_m(char, vkey, shift, ctrl, alt, event)

      if event == KB_DOWN_EVENT then
            if char == SASL_KEY_ESCAPE or char == SASL_KEY_RETURN then
                  char_ft_m = {}
                  str_ft_m = ""
                  return true
            end

            if #char_ft_m > 5 then
                  table.remove(char_ft_m)
            end

            if vkey == SASL_VK_DELETE then
                  char_ft_m = {}
                  str_ft_m = ""
            else last_char_ft_m = string.char(char)
                  for _, v in ipairs(chars_mFt) do
                        if v == last_char_ft_m then
                              char_ft_m[#char_ft_m + 1] = last_char_ft_m
                              str_ft_m = table.concat(char_ft_m)   
                          break
                        end
                  end                  
            end

            if str_ft_m ~= "" or tonumber(str_ft_m) ~= nil  then
                  set(ft_m_calc, tonumber(str_ft_m)) 
            else set(ft_m_calc, 0)
            end
      end
      return false
end

function onMouseDown() register_handler(process_key_ft_m)
   if input_onMouse_status.inp_zpu ~= 1 and input_onMouse_status.inp_vertSpd ~= 1 and input_onMouse_status.inp_dltHight ~= 1
   and input_onMouse_status.inp_nm_km ~= 1 and input_onMouse_status.inp_gpa_mm ~= 1 then
         input_onMouse_status.inp_feet_m = 1
   end    
return true 
end