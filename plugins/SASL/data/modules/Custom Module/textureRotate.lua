-- no default texture
defineProperty("image")
defineProperty("angle")


function draw(self)
    sasl.gl.drawRotatedTexture(get(image), get(angle), 0, 0, size[1], size[2])
end
