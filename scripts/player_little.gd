extends CharacterBody2D

@export var movement_speed: float

func _physics_process(_delta: float) -> void:
	var input_vector = Vector2.ZERO

	input_vector.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	input_vector.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")

	input_vector = input_vector.normalized()
	velocity = input_vector * movement_speed

	move_and_slide()
