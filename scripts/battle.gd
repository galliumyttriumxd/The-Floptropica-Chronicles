extends Node2D

@onready var dialogue_box: Control = $CanvasLayer/UI/DialogueBox
@onready var buttons: HBoxContainer = $CanvasLayer/UI/Buttons
@onready var attack_minigame: Node2D = $"CanvasLayer/UI/Attack Minigame"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var ui: Control = $"CanvasLayer/UI/User UI"


var enemies = ["Onion", "Xenomorph", "Houndmaster"]

var health = randf_range(1.0, 50.0)
signal health_changed(value: int)
func _ready() -> void:
	
	ui.update_health(Globals.player_health)
	if dialogue_box:
		dialogue_box.dialogue_started.connect(_on_dialogue_started)
		dialogue_box.dialogue_finished.connect(_on_dialogue_finished)
	
	if attack_minigame:
		attack_minigame.attack_done.connect(_on_attack_done)
	
	var current_enemy = enemies.pick_random()
	current_enemy = "Onion" ## debug
	#print(current_enemy, health)
	dialogue_box.dialogue_lines = [
		"* A wild {n} has appeared!".format({"n": current_enemy})
		]
	dialogue_box.show_text()

func _on_dialogue_started():
	buttons.visible = false

func _on_dialogue_finished():
	buttons.visible = true

func _on_attack_done(damage):
	print(damage)
	attack_minigame.visible = false
	attack_minigame.damage = 0
	attack_minigame.turns = attack_minigame.base_turns
	animation_player.play("enemy_move_back")
	buttons.visible = true
	

func _on_flop_pressed() -> void:
	animation_player.play("enemy_move")
	attack_minigame.visible = true
	attack_minigame.active = true
	buttons.visible = false

func _on_flee_pressed() -> void:
	#Transition.change_scene("")
	pass
