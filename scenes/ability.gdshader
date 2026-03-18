shader_type canvas_item;

uniform float wave_speed = 0.5;
uniform float wave_freq = 6.0;
uniform float wave_width = 0.003;

uniform vec3 tint_color = vec3(0.8, 0.2, 0.5);
uniform float tint_strength = 0.4;

uniform float effect_strength = 0.0;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;

void fragment() {
    vec2 uv = SCREEN_UV;

    vec2 center = uv - vec2(0.5);
    float dist = length(center);

    float strength = smoothstep(0.3, 0.6, dist);

    //float wave = sin(uv.y * wave_freq + TIME * wave_speed);
	float wave = sin(uv.y * wave_freq + TIME * wave_speed) * 0.5;

    // wave sa zapína smooth
    uv.x += wave * wave_width * strength * effect_strength;

    vec4 screen_color = texture(SCREEN_TEXTURE, uv);

    // dark tint (nie presvetlený)
    screen_color.rgb *= mix(vec3(1.0), tint_color, tint_strength * effect_strength);

    COLOR = screen_color;
}