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
	"ladyshroom": preload("res://scenes/npcs/battle/ladyshroom.tscn")
}
#@onready var chosen = ["onion", "blob","ladyshroom"].pick_random()
@onready var chosen = "ladyshroom"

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
	print(damage)
	
	health = health - damage
	if health <= 0:
		return true
	ui.open_spell_selection()

	dialogue_box.dialogue_lines = enemy.damage_dialogue()
	dialogue_box.show_text()
	
	enemy.damage_anim()
	animation_player.play("damage")
	await dialogue_box.dialogue_finished
	enemy.idle_anim()
	#enemy_attack()
	dialogue_box.dialogue_lines = ["Damage:" + str(damage)]
	dialogue_box.show_text()
	await dialogue_box.dialogue_finished

	enemy_attack()
	
	
func enemy_attack():
	var attack = enemy.attacks()
	buttons.visible = false
	
	dialogue_box.dialogue_lines = attack.text
	dialogue_box.show_text()
	
	var raw_damage = attack.damage
	var final_damage = max(0, raw_damage - Globals.player_defense)
	
	await dialogue_box.dialogue_finished
	
	if final_damage == 0 and raw_damage > 0:
		dialogue_box.dialogue_lines = ["FULLY BLOCKED!", "- 0 HP"]
	else:
		dialogue_box.dialogue_lines = ["-" + str(final_damage) + " HP"]
		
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


func _on_spell_book_pressed() -> void:
	ui.open_spell_selection()

func _on_spell_finished(type, mana, value):
	print("Kúzlo ", type, " s hodnotou ", value, " bolo úspešne zoslané! Slay.")
	
	if Globals.player_mana < mana:
		dialogue_box.dialogue_lines = ["Not enough mana, queen!", "You need " + str(mana) + " [color=cyan]MANA[/color] for this."]
		dialogue_box.show_text()
		# We don't call enemy_attack() here so the player can try a different move
		return
	
	if type == "DEFENSE":
		ui.open_spell_selection()
		
		Globals.player_defense = Globals.player_defense + value
		dialogue_box.dialogue_lines = ["Your defence stat is buffed!", "+" + str(value) + " [color=cyan]DEF"]
		dialogue_box.show_text()
		await dialogue_box.dialogue_finished
		
		enemy_attack()
	elif type == "HEAL":
		ui.open_spell_selection()
		
		Globals.player_health = min(Globals.player_health + value, Globals.player_max_health)
		dialogue_box.dialogue_lines = ["You have healed yourself.", "+" + str(value) + " [color=pink]HP"]
		dialogue_box.show_text()
		await dialogue_box.dialogue_finished
		enemy_attack()
	elif type == "ATTACK":
		var killed_it = await attack_done(value)
		if killed_it:
			handle_victory()



func _on_skip_pressed() -> void:
	dialogue_box.dialogue_lines = ["Skipping your turn..", "Added 10 [color=cyan]MANA"]
	dialogue_box.show_text()
	await dialogue_box.dialogue_finished
	Globals.player_mana += 10

	enemy_attack()

func handle_victory():
	
	ui.open_spell_selection()
	
	var exp_gain = randi_range(20, 50)
	Globals.player_exp += exp_gain
	
		
	dialogue_box.dialogue_lines = [
		"The enemy has been saved!", 
		"You gained " + str(exp_gain) + " EXP!"
	]
	dialogue_box.show_text()
	if Globals.player_exp > 50:
		Globals.player_exp -= 50
		Globals.player_level += 1
		dialogue_box.dialogue_lines.append("You have leveled up!")
	
	
	await dialogue_box.dialogue_finished
	Globals.can_move = true
	Transition.change_scene(Globals.current_level, false, 0.1, 0.0, false, true)

func handle_game_over():
	dialogue_box.dialogue_lines = ["You have died.", "Loading most recent save point."]
	dialogue_box.show_text()
	await dialogue_box.dialogue_finished
	Transition.change_scene(SaveManager.load_scene(), true)

func _input(event):
	if event.is_action_pressed("ui_accept"):
		var focused_node = get_viewport().gui_get_focus_owner()
		if focused_node is Button:
			focused_node.pressed.emit()
