#version 120
#ifdef GL_ARB_shading_language_420pack
#extension GL_ARB_shading_language_420pack : require
#endif
#extension GL_EXT_gpu_shader4 : require

uniform vec2 tex_sz;
uniform sampler2D tex;
uniform float smooth_val;

void main()
{
    vec2 pos = gl_FragCoord.xy / tex_sz;
    vec4 intens;
    for (int i = -2; i <= 2; i++)
    {
        for (int j = -2; j <= 2; j++)
        {
            intens += texture2D(tex, vec2(pos.x + (float(i) * smooth_val), pos.y + (float(j) * smooth_val)));
        }
    }
    gl_FragData[0] = intens / vec4(25.0);
}

