extends Control

@onready var pause_menu: Control = $"Pause Menu"
@onready var health_bar = $"Health Bar"
#@onready var tween = get_tree().create_tween()
@onready var animation_player: AnimationPlayer = $AnimationPlayer


var vision_enabled = false

@export var tween_speed = 0.3

func set_max_health(max_value: int):
	health_bar.max_value = max_value

func update_health(value: int):
	#tween.kill()
	#tween = get_tree().create_tween()
	#tween.tween_property(health_bar, "value", value, tween_speed).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	health_bar.value = value
	


func _on_pause_button_pressed() -> void:
	
	if Globals.using_ability == false:
		pause_menu.visible = true
		$"Pause Button".disabled = true
		$"Pause Button".visible = false
		
		get_tree().paused = true


func _input(event):
	
	if event.is_action_pressed("ability") and get_tree().paused == false:
		Globals.using_ability = true
		animation_player.play("vision_on")
		Engine.time_scale = 0.5

		
	if event.is_action_released("ability") and get_tree().paused == false:
		Globals.using_ability = false
		animation_player.play("vision_off")
		Engine.time_scale = 1.0
		
