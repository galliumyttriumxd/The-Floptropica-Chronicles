extends Control

@onready var pause_menu: Control = $"Pause Menu"



func _on_pause_button_pressed() -> void:
	pause_menu.visible = true
	$"Pause Button".disabled = true
	get_tree().paused = true   # pause everything
	
