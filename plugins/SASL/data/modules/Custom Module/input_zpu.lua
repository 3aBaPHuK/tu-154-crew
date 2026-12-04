
tahoma = sasl.gl.loadFont ("fonts/tahoma.ttf")
clBlc = {1, 1, 1, 1}
local last_char_zpu_1 = " "
local char_zpu = {}
local str_zpu = ""
local chars_m = {"0", "1", "2", "3", "4", "5", "6", "7", "8", "9"}
local onMouseKnob_2 = 0

--defineProperty("lur_zpu_calc", createGlobalPropertyi("cust/t134/navigation/lur_zpu_calc"))

function draw()
      drawAll(components)

      if get(register_handler) == true and input_onMouse_status.inp_zpu == 0 then
            drawRectangle(15, 0, 45, 18, {0, 0, 1, 0})
      elseif get(register_handler) == false and input_onMouse_status.inp_zpu == 1 then
            drawRectangle(15, 0, 45, 18, {0, 0.5, 1, 0.7})
      end
      sasl.gl.drawText(tahoma, 37, 2, get(lur_zpu_calc), 20, false, false, TEXT_ALIGN_CENTER, clBlc)
end

local function process_key(char, vkey, shift, ctrl, alt, event)

      if event == KB_DOWN_EVENT then
            if char == SASL_KEY_ESCAPE or char == SASL_KEY_RETURN then
                  char_zpu = {}
                  str_zpu = ""
                  return true
            end

            if #char_zpu > 2 then
                  table.remove(char_zpu)
            end

            if vkey == SASL_VK_DELETE then
                  char_zpu = {}
                  str_zpu = ""
            else last_char_zpu_1 = string.char(char)
                  for _, v in ipairs(chars_m) do
                        if v == last_char_zpu_1 then
                              char_zpu[#char_zpu + 1] = last_char_zpu_1
                              str_zpu = table.concat(char_zpu)   
                          break
                        end
                  end                  
            end

            if str_zpu ~= "" or tonumber(str_zpu) ~= nil  then
                  set(lur_zpu_calc, tonumber(str_zpu)) 
            else set(lur_zpu_calc, 0)
            end
      end
      return false
end

function onMouseDown() register_handler(process_key)
  if input_onMouse_status.inp_dltHight ~= 1 and input_onMouse_status.inp_vertSpd ~= 1 and input_onMouse_status.inp_feet_m ~= 1
  and input_onMouse_status.inp_nm_km ~= 1 and input_onMouse_status.inp_gpa_mm ~= 1 then
        input_onMouse_status.inp_zpu = 1
  end
return true 
end
