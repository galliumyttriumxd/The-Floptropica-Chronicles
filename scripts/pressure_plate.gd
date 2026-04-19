extends Area2D

var is_pressed := false

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("pressure_plate_activate"):
		is_pressed = true
		print("Slay! The plate is pressed.")


func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group("pressure_plate_activate"):
		is_pressed = false
		print("Flop! The box moved away.")
