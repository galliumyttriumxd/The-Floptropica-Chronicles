extends Area2D

@export var friendly := true


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		
		if friendly:
			Globals.player.encounters_enabled = false
		else:
			Globals.player.encounters_enabled = true
			
