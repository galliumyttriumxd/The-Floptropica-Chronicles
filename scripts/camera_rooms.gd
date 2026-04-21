extends Area2D


@export var friendly := true


@export var l := -1000000 # Left
@export var r := 1000000  # Right
@export var t := -1000000 # Top
@export var b := 1000000  # Bottom

func _on_body_entered(body: Node2D):
	
	if body.is_in_group("player"):
		Globals.change_camera_limits(l, r, t, b)
		if friendly:
			Globals.player.encounters_enabled = false
		else:
			Globals.player.encounters_enabled = true
