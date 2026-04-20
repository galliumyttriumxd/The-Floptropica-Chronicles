extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sequence_ui: VBoxContainer = $Sequence
@export var is_used := false

var spell_data: Array = []


func _ready() -> void:
	spell_data = sequence_ui.generate_spell()
	sequence_ui.display_new_spell(spell_data)
	sequence_ui.hide()
	

func interact(player, dialogue_box):
	Globals.player_health = Globals.player_max_health
	Globals.player_mana = 100

	dialogue_box.dialogue_lines = [
		tr("TORCH_CORE_POWER"),
		tr("TORCH_RESTORED")
	]
	dialogue_box.show_text()


func _on_ability_started():
	animation_player.play("aura_on")
	if not is_used:
		sequence_ui.show()

func _on_ability_ended():
	animation_player.play("aura_off")
	
func collect_spell(dialogue_box):
	if not is_used:
		Globals.force_ability = true
		is_used = true
		Globals.unlocked_spells.append(spell_data)
		Globals.spell_unlocked.emit()
		var collect_spells_anims = ["collect_spell_1", "collect_spell_2"]
		
		animation_player.play(collect_spells_anims.pick_random())
		await animation_player.animation_finished
		
		sequence_ui.hide()
		
		var category = spell_data[0]
		var spell_key = "SPELL_UNL_" + category
		dialogue_box.dialogue_lines = [
			tr(spell_key),
			tr("SPELL_DESC")
			]
		dialogue_box.show_text()
		await dialogue_box.dialogue_finished
		Globals.force_ability = false
