#version 120
#ifdef GL_ARB_shading_language_420pack
#extension GL_ARB_shading_language_420pack : require
#endif
#extension GL_EXT_gpu_shader4 : require

uniform sampler2D tex;
uniform vec2 tex_sz;

float _131;

float compute_intens(vec2 pos)
{
    vec4 color = texture2D(tex, pos);
    if (color.z > 0.100000001490116119384765625)
    {
        if (color.w < 0.949999988079071044921875)
        {
            return 0.0;
        }
        else
        {
            float _45 = color.x;
            bool _47 = _45 > 0.89999997615814208984375;
            bool _54;
            if (_47)
            {
                _54 = color.y > 0.89999997615814208984375;
            }
            else
            {
                _54 = _47;
            }
            if (_54)
            {
                return 0.75;
            }
            else
            {
                if (color.x > 0.89999997615814208984375)
                {
                    return 1.0;
                }
                else
                {
                    if (color.y > 0.89999997615814208984375)
                    {
                        return 0.25;
                    }
                    else
                    {
                        if (color.y > 0.699999988079071044921875)
                        {
                            return 0.5;
                        }
                        else
                        {
                            return 0.0;
                        }
                    }
                }
            }
        }
    }
    else
    {
        if (color.w < 0.949999988079071044921875)
        {
            return 0.0;
        }
        else
        {
            float _95 = color.x;
            bool _96 = _95 > 0.89999997615814208984375;
            bool _102;
            if (_96)
            {
                _102 = color.y > 0.89999997615814208984375;
            }
            else
            {
                _102 = _96;
            }
            if (_102)
            {
                return 0.75;
            }
            else
            {
                if (color.x > 0.89999997615814208984375)
                {
                    return 1.0;
                }
                else
                {
                    if (color.y > 0.800000011920928955078125)
                    {
                        return 0.25;
                    }
                    else
                    {
                        if (color.y > 0.4000000059604644775390625)
                        {
                            return 0.5;
                        }
                        else
                        {
                            return 0.0;
                        }
                    }
                }
            }
        }
    }
}

void main()
{
    vec2 pos = gl_FragCoord.xy / tex_sz;
    vec2 param = pos;
    gl_FragData[0] = vec4(compute_intens(param), 0.0, 0.0, 1.0);
}

