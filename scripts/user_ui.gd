extends Control

@onready var pause_menu: Control = $"Pause Menu"
@onready var health_bar = $"Health Bar"
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var spellbook: Control = $SpellBook
@onready var color_rect: ColorRect = $ColorRect
@onready var note_strip: Control = $NoteStrip
@onready var player_stats: RichTextLabel = $"Player Stats"




var effect_strength := 0.0
var vision_enabled = false
var spellbook_open = false
var note_strip_open = false

@export var slowdown_scale = 0.3

func _ready() -> void:
	#Globals.health_changed.connect(update_stats())
	Globals.health_changed.connect(update_stats)
	Globals.mana_changed.connect(update_stats)
	Globals.defence_changed.connect(update_stats)
	update_stats()


func set_max_health(max_value: int):
	health_bar.max_value = max_value

func update_stats():
	player_stats.text = "LVL: {lvl}   EXP: {exp}   HP: [color=pink]{hp}/{max_hp}[/color]   Mana: [color=cyan]{mana}[/color]   Def: {def}".format({
		"lvl": Globals.player_level,
		"exp": Globals.player_exp,
		"hp": Globals.player_health,
		"max_hp": Globals.player_max_health,
		"mana": Globals.player_mana,
		"def": Globals.player_defense
	})
func _on_pause_button_pressed() -> void:
	
	if !Globals.using_ability and !spellbook_open and !Globals.dialogue_active:
		pause_menu.visible = true
		$"Pause Button".disabled = true
		$"Pause Button".visible = false
		
		get_tree().paused = true


func _input(event):
	
	if event.is_action_pressed("ability") and get_tree().paused == false and spellbook_open == false:
		start_vision()

	if event.is_action_released("ability") and !Globals.force_ability:
		stop_vision()
		
	if event.is_action_pressed("spellbook") and get_tree().paused == false and note_strip_open == false and !vision_enabled and !Globals.dialogue_active:
		open_spellbook()
	
	if event.is_action_pressed("use_spell") and get_tree().paused == false and spellbook_open == false:
		#open_spell_selection()
		pass
		
	if event.is_action_pressed("view player stats"):
		player_stats.visible = true

	if event.is_action_released("view player stats"):
		player_stats.visible = false

func start_vision():
	if vision_enabled or Globals.dialogue_active: return
	vision_enabled = true
	Globals.using_ability = true
	animation_player.play("vision_on")
	Engine.time_scale = slowdown_scale
	get_tree().call_group("highlight", "_on_ability_started")

func stop_vision():
	if !vision_enabled: return
	vision_enabled = false
	Globals.using_ability = false
	animation_player.play("vision_off")
	Engine.time_scale = 1.0
	get_tree().call_group("highlight", "_on_ability_ended")

func open_spellbook():
	spellbook.update_book_visuals()
	if spellbook_open == false:
		spellbook.visible = true
		spellbook_open = true
		Globals.can_move = false
	else:
		spellbook.visible = false
		spellbook_open = false
		Globals.can_move = true


func open_spell_selection():
	if note_strip_open == false:
		note_strip.can_interact = true	
		note_strip.visible = true
		note_strip_open = true
		Globals.can_move = false
	else:
		note_strip.can_interact = false
		note_strip.visible = false
		note_strip_open = false
		Globals.can_move = true

func _process(delta):
	if Globals.force_ability and !vision_enabled:
		start_vision()
	elif !Globals.force_ability and vision_enabled and !Input.is_action_pressed("ability"):

		stop_vision()

	var target = 1.0 if vision_enabled else 0.0
	effect_strength = lerp(effect_strength, target, 5 * delta)
	color_rect.material.set_shader_parameter("effect_strength", effect_strength)
