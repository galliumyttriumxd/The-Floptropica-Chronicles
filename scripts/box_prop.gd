extends CharacterBody2D

@export var push_speed := 100.0
@onready var animation_player: AnimationPlayer = $AnimationPlayer
var is_on_plate := false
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
	


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("pressure_plate"):
		is_on_plate = true
		print("Slay! The plate is pressed.")
		# Maybe trigger a sound or light effect here?


func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.is_in_group("pressure_plate"):
		is_on_plate = false
		print("Flop! The box moved away.")
