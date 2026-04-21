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
@onready var ui = get_parent()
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
	highlight_first_note()
	Globals.unlocked_clefs = ["TREMBLE", "BASS", "TENOR"]
	#SaveManager.load_spells()
	

func _input(event):
	if can_interact:
		## Lavo / Pravo
		if event.is_action_pressed("move_left"):
			pos_X -= 1
			if pos_X < 0:
				pos_X = 4
			highlight_current_note(pos_X)
			
		if event.is_action_pressed("move_right"):
			pos_X += 1
			if pos_X > 4:
				pos_X = 0
			highlight_current_note(pos_X)

		## Hore / Dole
		var max_y = y_positions.size() - 1

		if event.is_action_pressed("move_up"):
			note_values[pos_X] += 1
			if note_values[pos_X] > max_y:
				note_values[pos_X] = 0
			update_note_visual(pos_X)

		if event.is_action_pressed("move_down"):
			note_values[pos_X] -= 1
			if note_values[pos_X] < 0:
				note_values[pos_X] = max_y
			update_note_visual(pos_X)
			
		if event.is_action_pressed("ui_accept"):
			check_for_spell()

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

func highlight_first_note():
	dots[0].modulate = Color(2.5, 2.5, 2.5)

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

				can_interact = false
				
				for i in range(5):
					play_note_audio(note_values[i], selected_clef)
					highlight_current_note(i)
					await get_tree().create_timer(0.5).timeout
				can_interact = true
				print("SIGNAL")
				spell_completed.emit(spell[0], spell[3], spell[2])
				
				return

func play_note_audio(note_index: int, selected_clef: String):
	var asp = AudioStreamPlayer.new()
	add_child(asp)
	var sound_path = "res://assets/sounds/" + selected_clef + "_note_" + str(note_index + 1) + ".wav"

	asp.stream = load(sound_path)
	asp.finished.connect(asp.queue_free)
	
	asp.play()


func _on_spell_book_pressed() -> void:
	ui.open_spellbook()
