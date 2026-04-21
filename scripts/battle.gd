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
	"blob": preload("res://scenes/npcs/battle/blob.tscn"),
	"ladyshroom": preload("res://scenes/npcs/battle/ladyshroom.tscn"),
	"brocolli": preload("res://scenes/npcs/battle/brocolli.tscn"),
	"shrooms": preload("res://scenes/npcs/battle/brothers.tscn"),
	"shroomzie": preload("res://scenes/npcs/battle/shroom_crazy.tscn")
}
var level_encounters = {
	"res://scenes/levels/level_1.tscn": ["onion"],
	"res://scenes/levels/level_2.tscn": ["onion", "blob"],
	"res://scenes/levels/level_3.tscn": ["brocolli", "blob"],
	"res://scenes/levels/level_4.tscn": ["brocolli", "banana"],
	"res://scenes/levels/level_5.tscn": ["onion", "banana", "blob"],
	"res://scenes/levels/level_6.tscn": ["brocolli", "banana", "ladyshroom"],
	"res://scenes/levels/level_7.tscn": ["ladyshroom", "shrooms"],
	"res://scenes/levels/DEMO1.tscn": ["onion", "blob", "brocolli", "banana"],
	"res://scenes/levels/DEMO2.tscn": ["ladyshroom", "shrooms", "shroomzie"]
}

var enemy

var health = randi_range(1, 50)
signal health_changed(value: int)
func _ready() -> void:

	var current_lv_path = Globals.current_level
	var possible_enemies = []

	if level_encounters.has(current_lv_path):
		possible_enemies = level_encounters[current_lv_path]
	else:
		possible_enemies = ["onion"] 

	var chosen = possible_enemies.pick_random()
	enemy = enemy_scenes[chosen].instantiate()
	enemies_container.add_child(enemy)
	
	var note_strip_node = ui.get_node("NoteStrip")
	note_strip_node.spell_completed.connect(_on_spell_finished)

	#ui.update_health(Globals.player_health)
	if dialogue_box:
		dialogue_box.dialogue_started.connect(_on_dialogue_started)
		dialogue_box.dialogue_finished.connect(_on_dialogue_finished)
	
	#if attack_minigame:
		#attack_minigame.attack_done.connect(_on_attack_done)
	
	dialogue_box.dialogue_lines = enemy.entry_dialogue()
	dialogue_box.show_text()
	$CanvasLayer/UI/Buttons/Spell.grab_focus()


func _on_dialogue_started():
	buttons.visible = false
	for button in buttons.get_children():
		if button is Button:
			button.disabled = true
			button.release_focus()

func _on_dialogue_finished():
	buttons.visible = true
	for button in buttons.get_children():
		if button is Button:
			button.disabled = false
	 
	buttons.get_child(0).grab_focus()

func attack_done(damage):

	health = health - damage
	if health <= 0:
		return true
	

	dialogue_box.dialogue_lines = enemy.damage_dialogue()
	dialogue_box.show_text()
	
	enemy.damage_anim()
	animation_player.play("damage")
	await dialogue_box.dialogue_finished
	enemy.idle_anim()
	
	dialogue_box.dialogue_lines = [tr("BATTLE_DAMAGE") % str(damage)]
	dialogue_box.show_text()
	await dialogue_box.dialogue_finished
	enemy_attack()


func enemy_attack():
	var attack = enemy.attacks()
	
	dialogue_box.dialogue_lines = attack.text
	dialogue_box.show_text()
	
	var raw_damage = attack.damage
	var final_damage = max(0, raw_damage - Globals.player_defense)
	await dialogue_box.dialogue_finished
	
	if final_damage == 0 and raw_damage > 0:
		dialogue_box.dialogue_lines = [tr("BATTLE_FULLY_BLOCKED"), "* - 0 [color=pink]HP[/color]"]
	else:
		dialogue_box.dialogue_lines = ["* -%s [color=pink]HP[/color]" % str(final_damage)]
		
	dialogue_box.show_text()
	await dialogue_box.dialogue_finished
	
	Globals.player_health -= final_damage
	
	Globals.player_defense = max(0, Globals.player_defense - 5)
	
	if Globals.player_health <= 0:
		handle_game_over()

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


func _on_spell_finished(type, mana, value):
	ui.open_spell_selection()
	if (Globals.player_mana-mana) < 0:
		dialogue_box.dialogue_lines = [tr("BATTLE_NO_MANA"), tr("BATTLE_NEED_MANA") % str(mana)]
		dialogue_box.show_text()
		
		return
	else:
		Globals.player_mana -= mana
	if type == "DEFENSE":
		Globals.player_defense = Globals.player_defense + value
		dialogue_box.dialogue_lines = [tr("BATTLE_DEF_BUFF"), "* +%s [color=cyan]DEF[/color]" % str(value)]
		dialogue_box.show_text()
		await dialogue_box.dialogue_finished
		
		enemy_attack()
	elif type == "HEAL":
		
		
		Globals.player_health = min(Globals.player_health + value, Globals.player_max_health)
		dialogue_box.dialogue_lines = [tr("BATTLE_HEALED"), "* +%s [color=pink]HP[/color]" % str(value)]
		dialogue_box.show_text()
		await dialogue_box.dialogue_finished
		enemy_attack()
	elif type == "ATTACK":
		var killed_it = await attack_done(value)
		if killed_it:
			handle_victory()



func _on_skip_pressed() -> void:
	dialogue_box.dialogue_lines = [tr("BATTLE_SKIP"), tr("BATTLE_ADD_MANA")]
	dialogue_box.show_text()
	await dialogue_box.dialogue_finished
	Globals.player_mana += 10

	enemy_attack()

func handle_victory():
	
	var exp_gain = randi_range(20, 50)
	Globals.player_exp += exp_gain
	
	dialogue_box.dialogue_lines = [tr("BATTLE_VICTORY"), tr("BATTLE_EXP_GAIN") % str(exp_gain)]
	dialogue_box.show_text()
	
	if Globals.player_exp > 50:
		Globals.player_exp -= 50
		Globals.player_level += 1
		dialogue_box.dialogue_lines.append(tr("BATTLE_LEVEL_UP"))
	
	
	await dialogue_box.dialogue_finished
	Globals.can_move = true
	Transition.change_scene(Globals.current_level, false, 0.1, 0.0, false, true)

func handle_game_over():
	dialogue_box.dialogue_lines = [tr("BATTLE_DEATH"), tr("BATTLE_LOAD_SAVE")]
	dialogue_box.show_text()
	await dialogue_box.dialogue_finished
	Transition.change_scene(SaveManager.load_scene(), true)

func _input(event):
	if event.is_action_pressed("ui_accept"):
		var focused_node = get_viewport().gui_get_focus_owner()
		if focused_node is Button:
			focused_node.pressed.emit()
