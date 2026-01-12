shader_type canvas_item;

uniform float pixel_size = 10.0;
uniform float opacity = 0.4; // Controlled by script

void fragment() {
    vec2 grid_uv = floor(UV * pixel_size) / pixel_size;
    float dist = distance(grid_uv, vec2(0.5, 0.5));
    
    if (dist < 0.5) {
        COLOR = vec4(0.0, 0.0, 0.0, opacity);
    } else {
        discard;
    }
}