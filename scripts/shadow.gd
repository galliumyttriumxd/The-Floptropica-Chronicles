extends ColorRect

@export var shadow_size: Vector2 = Vector2(20, 10) :
	set(value):
		shadow_size = value
		custom_minimum_size = value
		# This centers the shadow based on its size
		pivot_offset = value / 2.0
		position = -pivot_offset 

@export var shadow_opacity: float = 0.4 :
	set(value):
		shadow_opacity = value
		if material:
			material.set_shader_parameter("opacity", value)

func _ready():
	# Initialize settings
	custom_minimum_size = shadow_size
	pivot_offset = shadow_size / 2.0
	position = -pivot_offset
