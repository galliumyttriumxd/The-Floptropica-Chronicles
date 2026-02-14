extends CharacterBody2D

@export var push_speed := 100.0
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _physics_process(delta):
	if velocity.length() > 0:
		move_and_slide()
	velocity = Vector2.ZERO


func push(direction: Vector2):
	velocity = direction * push_speed

	
func _on_ability_started():
	animation_player.play("aura_on")
	print("aura on")
	
func _on_ability_ended():
	animation_player.play("aura_off")
	print("aura off")
	
