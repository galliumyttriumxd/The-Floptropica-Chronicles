extends Node2D

var save_toggle := false
var can_save := false

func _on_body_entered(body):
	if body.name == "Player":
		can_save = true
		

func _on_body_exited(body):
	if body.name == "Player":
		can_save = false
