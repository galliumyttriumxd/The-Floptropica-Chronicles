extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")

func _ready():
	var all_plates = get_tree().get_nodes_in_group("plates")
	
	for plate in all_plates:
		plate.plate_status_changed.connect(_check_puzzle_status)

func _check_puzzle_status(_status_from_plate):
	var all_plates = get_tree().get_nodes_in_group("plates")
	var active_count = 0

	for plate in all_plates:
		if plate.active:
			active_count += 1
	
	print("Aktívne platne: ", active_count, "/", all_plates.size())
	
	if active_count == all_plates.size():
		puzzle_solved()

func puzzle_solved():
	print("SLAY! Všetky platne sú stlačené!")
