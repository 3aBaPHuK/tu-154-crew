-- no default texture
defineProperty("image")
defineProperty("angle")
defineProperty("rx")
defineProperty("ry")


function draw(self)
    sasl.gl.drawRotatedTextureCenter(get(image), get(angle), get(rx), get(ry), 0, 0, size[1], size[2])

end
