extends VBoxContainer

#func _ready() -> void:
	#new_sequence()
#
#func new_sequence():
	#
	#var clefs := ["TREMBLE", "BASS", "TENOR"]
	#var sequence := []
	#var note := 0
	#
	#sequence.append(clefs.pick_random())
	#
	#for i in range(5):
		#note = randi_range(1,5)
		#sequence.append(note)
#
	#print(sequence)

func update_info(i_left, i_right):
	$"VBoxContainer/Mana Value".text = str(i_left)
	$"VBoxContainer/ATK Value".text = str(i_right)

func update_notes(note_sequence: Array):
	var slots = [$HBoxContainer/NoteSlot1/Dot, $HBoxContainer/NoteSlot2/Dot, $HBoxContainer/NoteSlot3/Dot, $HBoxContainer/NoteSlot4/Dot, $HBoxContainer/NoteSlot5/Dot]
	
	for i in range(note_sequence.size()):
		var note_val = note_sequence[i]
		var dot = slots[i]
		
		match note_val:
			0: dot.position.y = 43
			1: dot.position.y = 34
			2: dot.position.y = 25
			3: dot.position.y = 16
			4: dot.position.y = 8
