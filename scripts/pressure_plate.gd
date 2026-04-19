extends Area2D

signal plate_status_changed(is_active: bool)

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var bodies_on_plate := 0
var active = false

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") or body.is_in_group("box"):
		bodies_on_plate += 1
		update_plate_visuals()

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player") or body.is_in_group("box"):
		bodies_on_plate -= 1
		update_plate_visuals()

func update_plate_visuals():
	var old_state = active
	if bodies_on_plate > 0:
		active = true
		animated_sprite_2d.frame = 1
	else:
		active = false
		animated_sprite_2d.frame = 0

	if old_state != active:
		plate_status_changed.emit(active)
