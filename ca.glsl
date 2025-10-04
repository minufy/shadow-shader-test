#pragma language glsl3

vec2 direction = vec2(1.0, 0.0);
uniform float strength = 0.005;

vec4 effect(vec4 color, Image tex, vec2 texture_coords, vec2 screen_coords) {
    float r = Texel(tex, texture_coords + direction * strength).r;
    float g = Texel(tex, texture_coords).g;
    float b = Texel(tex, texture_coords - direction * strength).b;
    
    return vec4(r, g, b, Texel(tex, texture_coords).a) * color;
}