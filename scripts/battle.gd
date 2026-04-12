extends Control

@onready var dialogue_box: Control = $CanvasLayer/UI/DialogueBox
@onready var buttons: HBoxContainer = $CanvasLayer/UI/Buttons
@onready var attack_minigame: Control = $"CanvasLayer/UI/Attack Minigame"
@onready var ui: Control = $"CanvasLayer/UI/User UI"
@onready var enemies_container: Control = $CanvasLayer/UI/Enemies
@onready var animation_player: AnimationPlayer = $CanvasLayer/UI/Enemies/AnimationPlayer

var enemy_scenes = {
	"onion": preload("res://scenes/npcs/battle/onion.tscn"),
	"banana": preload("res://scenes/npcs/battle/banana.tscn"),
	"blob": preload("res://scenes/npcs/battle/blob.tscn")
}
@onready var chosen = ["onion", "blob"].pick_random()
#@onready var chosen = ["blob"].pick_random()

@onready var enemy = enemy_scenes[chosen].instantiate()


var health = randi_range(1, 50)
signal health_changed(value: int)
func _ready() -> void:
	
	enemies_container.add_child(enemy)
	
	var note_strip_node = ui.get_node("NoteStrip")
	note_strip_node.spell_completed.connect(_on_spell_finished)

	#ui.update_health(Globals.player_health)
	if dialogue_box:
		dialogue_box.dialogue_started.connect(_on_dialogue_started)
		dialogue_box.dialogue_finished.connect(_on_dialogue_finished)
	
	if attack_minigame:
		attack_minigame.attack_done.connect(_on_attack_done)
	
	dialogue_box.dialogue_lines = enemy.entry_dialogue()
	dialogue_box.show_text()



func _on_dialogue_started():
	buttons.visible = false

func _on_dialogue_finished():
	buttons.visible = true

func _on_attack_done(damage):
	print(damage)
	
	health = health - damage
	if health <= 0:
		print("dead!")
	
	attack_minigame.visible = false
	attack_minigame.damage = 0
	attack_minigame.turns = attack_minigame.base_turns

	dialogue_box.dialogue_lines = enemy.damage_dialogue()
	dialogue_box.show_text()
	
	enemy.damage_anim()
	animation_player.play("damage")
	await dialogue_box.dialogue_finished
	enemy.idle_anim()
	enemy_attack()
	
func enemy_attack():
	var attack = enemy.attacks()
	buttons.visible = false
	
	dialogue_box.dialogue_lines = attack.text
	dialogue_box.show_text()
	var damage = attack.damage
	
	
	await dialogue_box.dialogue_finished

func _on_flop_pressed() -> void:
	
	ui.open_spell_selection()
	buttons.visible = false

func _on_flee_pressed() -> void:
	Transition.change_scene(Globals.current_level,false,0.1,0.0,false,true)
	Globals.can_move = true
	pass

func _on_info_pressed() -> void:
	
	dialogue_box.dialogue_lines = enemy.info_dialogue(health)
	dialogue_box.show_text()


func _on_spell_book_pressed() -> void:
	ui.open_spell_selection()

func _on_spell_finished(type, mana, value):
	print("Kúzlo ", type, " s hodnotou ", value, " bolo úspešne zoslané! Slay.")


func _on_skip_pressed() -> void:
	pass # Replace with function body.
