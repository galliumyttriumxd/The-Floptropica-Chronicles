extends Control

@onready var pause_menu: Control = $"Pause Menu"
@onready var health_bar = $ProgressBar

func set_max_health(max_value: int):
	health_bar.max_value = max_value

func update_health(value: int):
	health_bar.value = value


func _on_pause_button_pressed() -> void:
	pause_menu.visible = true
	$"Pause Button".disabled = true
	get_tree().paused = true
