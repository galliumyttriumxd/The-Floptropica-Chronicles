extends Node2D

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var sequence_ui: VBoxContainer = $Sequence
@export var is_used := false
@export_enum("ATTACK", "DEFENSE", "HEAL") var force_type: String = ""


var spell_data: Array = []


func _ready() -> void:
	
	var category_to_force = null
	if force_type != "":
		category_to_force = force_type
	spell_data = sequence_ui.generate_spell(category_to_force)
	
	
	sequence_ui.display_new_spell(spell_data)
	sequence_ui.hide()
	await get_tree().process_frame 
	print("Used",Globals.used_torch)
	check_if_used()

func check_if_used():
	if Globals.used_torch.has(str(self.name)):
		is_used = true
		sequence_ui.hide()
		print("Fakľa ", self.name, " je v stave USED.")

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
		Globals.can_move = false
		play_sequence(spell_data.slice(4, 9), spell_data[1])
		Globals.force_ability = true
		is_used = true
		Globals.used_torch[str(self.name)] = true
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

func play_note_audio(note_index: int, clef_type: String):
	print(note_index)
	var asp = AudioStreamPlayer.new()
	add_child(asp)
	var sound_path = "res://assets/sounds/" + clef_type + "_note_" + str(note_index + 1) + ".wav"
	
	if ResourceLoader.exists(sound_path):
		asp.stream = load(sound_path)
		asp.play()
		asp.finished.connect(asp.queue_free)
	else:
		print("Chýba zvukový súbor: ", sound_path)
		asp.queue_free()

func play_sequence(note_sequence: Array, clef_type: String):
	for i in range(note_sequence.size()):
		var note_val = note_sequence[i]
		play_note_audio(note_val, clef_type)
		
		await get_tree().create_timer(0.2).timeout
	
