extends Control

@onready var pause_menu: Control = $"Pause Menu"
@onready var health_bar = $"Health Bar"
#@onready var tween = get_tree().create_tween()

@export var tween_speed = 0.3

func set_max_health(max_value: int):
	health_bar.max_value = max_value

func update_health(value: int):
	#tween.kill()
	#tween = get_tree().create_tween()
	#tween.tween_property(health_bar, "value", value, tween_speed).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	health_bar.value = value
	


func _on_pause_button_pressed() -> void:
	pause_menu.visible = true
	$"Pause Button".disabled = true
	$"Pause Button".visible = false
	
	get_tree().paused = true
