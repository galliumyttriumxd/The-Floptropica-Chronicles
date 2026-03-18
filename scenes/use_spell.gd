extends Control

@onready var clef_icon: TextureRect = $sequence/ClefIcon
# Predpokladám, že tie sloty sú deti sequence
@onready var dots = [
	$sequence/NoteSlot1/Dot, 
	$sequence/NoteSlot2/Dot, 
	$sequence/NoteSlot3/Dot, 
	$sequence/NoteSlot4/Dot, 
	$sequence/NoteSlot5/Dot
]

var clef_library = {
	"TREMBLE": preload("res://assets/UI/huslovy.png"),
	"BASS": preload("res://assets/UI/basso.png"),
	"TENOR": preload("res://assets/UI/tretie.png")
}
var current_clef_index = 0
var pos_X = 0
var y_positions = [43, 34, 25, 16, 8] 
var note_values = [0, 0, 0, 0, 0]

func _ready() -> void:
	update_all_visuals()
	Globals.unlocked_clefs = ["TREMBLE", "BASS", "TENOR"]
	SaveManager.load_spells()

func _input(event):
	##lavo pravo
	if event.is_action_pressed("move_left"):
		pos_X = clampi(pos_X - 1, 0, 4)
		highlight_current_note()
		
	if event.is_action_pressed("move_right"):
		pos_X = clampi(pos_X + 1, 0, 4)
		highlight_current_note()
	##hore dole
	if event.is_action_pressed("ui_up"):
		note_values[pos_X] = clampi(note_values[pos_X] + 1, 0, y_positions.size() - 1)
		update_note_visual(pos_X)

	if event.is_action_pressed("ui_down"):
		note_values[pos_X] = clampi(note_values[pos_X] - 1, 0, y_positions.size() - 1)
		update_note_visual(pos_X)
		
	if event.is_action_pressed("ui_accept"):
		check_for_spell()

func update_note_visual(index):
	dots[index].position.y = y_positions[note_values[index]]

func update_all_visuals():
	for i in range(5):
		update_note_visual(i)

func highlight_current_note():
	for i in range(dots.size()):
		dots[i].modulate = Color(1.5, 1.5, 1.5) if i == pos_X else Color(1, 1, 1)


func _on_button_pressed() -> void:
	current_clef_index += 1
	if current_clef_index >= Globals.unlocked_clefs.size():
		current_clef_index = 0
	
	update_clef_visual()

func update_clef_visual():
	var clef_name = Globals.unlocked_clefs[current_clef_index]
	clef_icon.texture = clef_library[clef_name]

func check_for_spell():
	# 1. Získame aktuálne vybraný kľúč (string)
	var selected_clef = Globals.unlocked_clefs[current_clef_index]
	
	# 2. Prechádzame všetky odomknuté kúzla
	for spell in Globals.unlocked_spells:
		# spell[1] je kľúč (TREMBLE, BASS, atď.)
		if spell[1] == selected_clef:
			
			# Extrahujeme noty z kúzla (indexy 4 až 8)
			var spell_notes = spell.slice(4, 9) 
			print(spell_notes)
			# Porovnáme ich s hráčovými note_values
			if Array(note_values) == Array(spell_notes):
				print("SLAY! Našiel si kúzlo: ", spell[0])
				#cast_spell(spell)
				return # Ukončíme hľadávanie, našli sme match
				
	print("FLOP! Táto melódia nič nerobí.")
	print(selected_clef, Globals.unlocked_spells)
	# Tu môžeš prehrať ten "falošný" zvuk
