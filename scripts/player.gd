extends CharacterBody2D

@export var movement_speed: float

@onready var sprite_2d: Sprite2D = $Sprite2D


var enemySpawn := 0

func _physics_process(delta: float) -> void:
	var position = Vector2.ZERO
	$Sprite2D.rotation += 5 * delta
	
	position.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	position.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	position = position.normalized()

	velocity = position * movement_speed
	move_and_slide()
	
