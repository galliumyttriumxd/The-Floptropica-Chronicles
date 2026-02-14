shader_type canvas_item;

uniform vec4 base_color = vec4(1.0, 0.7, 0.8, 0.5);
uniform float darkness = 0.3;

void fragment() {
    // Normalizované súradnice 0-1
    vec2 uv = FRAGCOORD.xy / vec2(SCREEN_PIXEL_SIZE.x, SCREEN_PIXEL_SIZE.y);

    // gradient tmavých shapes (strede)
    float shape = smoothstep(0.3, 0.7, uv.x) * smoothstep(0.3, 0.7, uv.y);
    vec4 dark = vec4(0.0, 0.0, 0.0, darkness) * shape;

    COLOR = base_color + dark;
}
