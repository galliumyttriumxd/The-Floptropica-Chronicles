extends VBoxContainer

@onready var slots = [
	$HBoxContainer/NoteSlot1/Dot, 
	$HBoxContainer/NoteSlot2/Dot, 
	$HBoxContainer/NoteSlot3/Dot, 
	$HBoxContainer/NoteSlot4/Dot, 
	$HBoxContainer/NoteSlot5/Dot
]

@onready var clef_icon = $HBoxContainer/ClefIcon
var clef_images = {
	"TREMBLE": preload("res://assets/UI/huslovy2.png"),
	"BASS": preload("res://assets/UI/basso2.png"),
	"TENOR": preload("res://assets/UI/tretie2.png")
}

func generate_spell(force_cat = null) -> Array:
	var categories: Array
	if force_cat != null:
		categories = [force_cat]
	else:
		categories = ["ATTACK", "DEFENSE", "HEAL"]
		
	var types = ["TREMBLE", "BASS", "TENOR"]

	var list = [
		categories[randi() % categories.size()],
		types[randi() % types.size()],
		randi_range(5, 15),
		randi_range(5, 15),
		randi_range(0, 4),
		randi_range(0, 4),
		randi_range(0, 4),
		randi_range(0, 4),
		randi_range(0, 4)
	]
	return list

func display_new_spell(spell_data: Array):
	var clef_type = spell_data[1]
	clef_icon.texture = clef_images[clef_type]
	var notes_only = spell_data.slice(4) 
	update_notes(notes_only)

func update_notes(note_sequence: Array):
	
	for i in range(note_sequence.size()):

		var note_val = note_sequence[i]
		var dot = slots[i]

		match note_val:
			0: dot.position.y = 35.0
			1: dot.position.y = 30.0
			2: dot.position.y = 25.0
			3: dot.position.y = 20.0
			4: dot.position.y = 15.0
