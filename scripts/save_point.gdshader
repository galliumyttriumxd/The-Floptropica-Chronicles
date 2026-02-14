shader_type canvas_item;

// This lets you control the "Yellow-ness" from 0.0 to 1.0
uniform float mix_amount : hint_range(0.0, 1.0) = 0.0;
uniform vec4 flat_color : source_color = vec4(1.0, 1.0, 0.0, 1.0);

void fragment() {
	vec4 texture_color = texture(TEXTURE, UV);
	// We mix the original texture with the flat color based on mix_amount
	// We also multiply by COLOR.a to respect the AnimationPlayer's transparency!
	vec3 final_rgb = mix(texture_color.rgb, flat_color.rgb, mix_amount);
	COLOR = vec4(final_rgb, texture_color.a * COLOR.a);
}