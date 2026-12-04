defineProperty("image")

--defineProperty("brt2")

local img = get(image)
--local clr = get(brt2)
--local x,y=getTextureSize(img)
function draw(self)

    sasl.gl.drawTexture(img, 0, 0, size[1], size[2])

end

