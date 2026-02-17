extends VBoxContainer

func _ready() -> void:
	new_sequence()

func new_sequence():
	
	var clefs := ["TREMBLE", "BASS", "TENOR"]
	var sequence := []
	var note := 0
	
	sequence.append(clefs.pick_random())
	
	for i in range(5):
		note = randi_range(1,5)
		sequence.append(note)

	print(sequence)

func update_info(i_left, i_right):
	$"VBoxContainer/Mana Value".text = str(i_left)
	$"VBoxContainer/ATK Value".text = str(i_right)
