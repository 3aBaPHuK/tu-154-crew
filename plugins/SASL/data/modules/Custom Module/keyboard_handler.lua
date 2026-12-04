local handler
--defineProperty("isInputFocused", createGlobalPropertyi("cust/t134/misc/isInputFocused")) 
function register_handler(hdl)
	if handler then
		return false
	else
		handler = hdl
		for d, n in pairs(input_onMouse_status) do
        	        input_onMouse_status[d] = 0
        end
		return true
	end
end

local function key_handler(char, vkey, shift, ctrl, alt, event)
	if handler then
		local release = handler(char, vkey, shift, ctrl, alt, event)
		if release then
			handler = false
		end
		return true
	end
	return false
end

registerGlobalKeyHandler(key_handler)