extends Control
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

@onready var clef_icon: TextureRect = $sequence/ClefIcon
@onready var dots = [
	$sequence/NoteSlot1/Dot, 
	$sequence/NoteSlot2/Dot, 
	$sequence/NoteSlot3/Dot, 
	$sequence/NoteSlot4/Dot, 
	$sequence/NoteSlot5/Dot
]

signal spell_completed(type, mana, value)

var clef_library = {
	"TREMBLE": preload("res://assets/UI/huslovy.png"),
	"BASS": preload("res://assets/UI/basso.png"),
	"TENOR": preload("res://assets/UI/tretie.png")
}
var current_clef_index = 0
var pos_X = 0
var y_positions = [43, 34, 25, 16, 8] 
var note_values = [0, 0, 0, 0, 0]
@export var can_interact: bool = false

func _ready() -> void:
	update_all_visuals()
	Globals.unlocked_clefs = ["TREMBLE", "BASS", "TENOR"]
	SaveManager.load_spells()

func _input(event):

	if can_interact:
		##lavo pravo
		if event.is_action_pressed("move_left"):
			pos_X = clampi(pos_X - 1, 0, 4)
			highlight_current_note(pos_X)
			
		if event.is_action_pressed("move_right"):
			pos_X = clampi(pos_X + 1, 0, 4)
			highlight_current_note(pos_X)
		##hore dole
		if event.is_action_pressed("move_up"):
			note_values[pos_X] = clampi(note_values[pos_X] + 1, 0, y_positions.size() - 1)
			update_note_visual(pos_X)

		if event.is_action_pressed("move_down"):
			note_values[pos_X] = clampi(note_values[pos_X] - 1, 0, y_positions.size() - 1)
			update_note_visual(pos_X)
			
		if event.is_action_pressed("ui_accept"):
			check_for_spell()
			
		if event.is_action_pressed("spellbook"):
			change_clef()

func update_note_visual(index):
	dots[index].position.y = y_positions[note_values[index]]

func update_all_visuals():
	for i in range(5):
		update_note_visual(i)

func highlight_current_note(index: int):
	for i in range(dots.size()):
		if i == index:
			dots[i].modulate = Color(2.5, 2.5, 2.5) 
		else:
			dots[i].modulate = Color(1, 1, 1)


func _on_button_pressed() -> void:
	change_clef()
	
	
func change_clef():
	current_clef_index += 1
	if current_clef_index >= Globals.unlocked_clefs.size():
		current_clef_index = 0
	update_clef_visual()
		

func update_clef_visual():
	var clef_name = Globals.unlocked_clefs[current_clef_index]
	clef_icon.texture = clef_library[clef_name]

func check_for_spell():
	var selected_clef = Globals.unlocked_clefs[current_clef_index]
	for spell in Globals.unlocked_spells:
		if spell[1] == selected_clef:
			var spell_notes = spell.slice(4, 9) 
			print(spell_notes)
			
			if Array(note_values) == Array(spell_notes) and selected_clef == spell[1]:
				print("Slay! Kuzlo: ", spell[0])
				
				pass_spell(spell[0], spell[3], spell[2])
				
				can_interact = false
				
				for i in range(5):
					print(note_values)
					play_note_audio(note_values[i])
					highlight_current_note(i)
					await get_tree().create_timer(0.5).timeout
				can_interact = true
				print("SIGNAL")
				spell_completed.emit(spell[0], spell[3], spell[2])
				
				return

func pass_spell(type, mana, value):
	if type == "DEFENSE":
		Globals.player_defense = Globals.player_defense + value
		print(Globals.player_defense)
	elif type == "HEAL":
		Globals.player_health = min(Globals.player_health + value, Globals.player_max_health)
			
		
		
	Globals.player_mana = Globals.player_mana - mana

func play_note_audio(note_index: int):
	var asp = AudioStreamPlayer.new()
	add_child(asp)
	var sound_path = "res://assets/sounds/note_" + str(note_index+1) + ".wav"
	asp.stream = load(sound_path)
	asp.finished.connect(asp.queue_free)
	
	asp.play()
