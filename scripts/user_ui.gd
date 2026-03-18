extends Control

@onready var pause_menu: Control = $"Pause Menu"
@onready var health_bar = $"Health Bar"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var spell_book: Control = $SpellBook
@onready var color_rect: ColorRect = $ColorRect


var effect_strength := 0.0
var vision_enabled = false
var spellbook_open = false

@export var slowdown_scale = 0.3

func set_max_health(max_value: int):
	health_bar.max_value = max_value

func update_health(value: int):
	health_bar.value = value

func _on_pause_button_pressed() -> void:
	
	if Globals.using_ability == false:
		pause_menu.visible = true
		$"Pause Button".disabled = true
		$"Pause Button".visible = false
		
		get_tree().paused = true


func _input(event):
	
	if event.is_action_pressed("ability") and get_tree().paused == false:
		
		vision_enabled = true
		Globals.using_ability = true
		animation_player.play("vision_on")
		Engine.time_scale = slowdown_scale
		get_tree().call_group("highlight", "_on_ability_started")

	if event.is_action_released("ability") and get_tree().paused == false:
		
		vision_enabled = false
		Globals.using_ability = false
		animation_player.play("vision_off")
		Engine.time_scale = 1.0
		get_tree().call_group("highlight", "_on_ability_ended")
		
	if event.is_action_pressed("spellbook") and get_tree().paused == false:
		if spellbook_open == false:
			spell_book.visible = true
			spellbook_open = true
			Globals.can_move = false
		else:
			spell_book.visible = false
			spellbook_open = false
			Globals.can_move = true
			
func _process(delta):
	var target = 0.0
	
	if vision_enabled:
		target = 1.0
	
	effect_strength = lerp(effect_strength, target, 5 * delta)
	
	color_rect.material.set_shader_parameter("effect_strength", effect_strength)
		
		
