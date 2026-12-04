#version 120
#ifdef GL_ARB_shading_language_420pack
#extension GL_ARB_shading_language_420pack : require
#endif
#extension GL_EXT_gpu_shader4 : require

uniform float brt;
uniform sampler2D tex;
uniform float smear_mult;
uniform bool alert;
uniform vec4 col_ori;
uniform vec4 col_rep;

varying vec2 tex_coord;

vec3 brt_adjust(vec3 c)
{
    float f = pow(4.0, brt) / 4.0;
    return c * vec3(f);
}

void main()
{
    vec4 pixel = texture2D(tex, tex_coord);
    vec2 tex_size = vec2(textureSize2D(tex, 0));
    bool _57 = pixel.x == pixel.y;
    bool _66;
    if (_57)
    {
        _66 = pixel.x == pixel.z;
    }
    else
    {
        _66 = _57;
    }
    if (_66)
    {
        gl_FragData[0] = pixel;
    }
    else
    {
        float s1 = sin(tex_coord.x * 16.1802997589111328125);
        float s2 = sin(tex_coord.x * 95.8280029296875);
        float s3 = sin(tex_coord.x * 181.9589996337890625);
        float s4 = sin(tex_coord.x * 314.15899658203125);
        float s5 = sin(tex_coord.x * 547.36297607421875);
        float smear_s = ((((((2.5 * smear_mult) * s1) * s2) * s3) * s4) * s5) / tex_size.x;
        float t1 = sin(tex_coord.y * 16.1802997589111328125);
        float t2 = sin(tex_coord.y * 95.8280029296875);
        float smear_t = (smear_mult * t1) / tex_size.y;
        gl_FragData[0] = texture2D(tex, vec2(tex_coord.x, clamp(tex_coord.y + smear_s, 0.0, 1.0)));
    }
    if (alert)
    {
        if (all(greaterThanEqual(gl_FragData[0], vec4(col_ori))))
        {
            gl_FragData[0] = vec4(col_rep);
        }
    }
    vec3 param = gl_FragData[0].xyz;
    gl_FragData[0] = vec4(brt_adjust(param), gl_FragData[0].w);
}

