extends Node2D

@onready var player = get_tree().get_first_node_in_group("player")
@onready var dialogue_box = get_tree().get_first_node_in_group("dialogue_box")

var unlocked :=false

func _enter_tree() -> void:
	var current_scene = get_tree().current_scene
	var level_path = self.scene_file_path 

	if Globals.last_visited_level != level_path:
		Globals.used_torch = {}
		Globals.box_positions = {}
		
		Globals.last_visited_level = level_path
	else:
		print("Návrat do rovnakého levelu (asi z Battle). Globals ostávajú.")
	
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
	
	if active_count == all_plates.size() and !unlocked:
		dialogue_box.dialogue_lines = [
			tr("MECHANISM_DONE_1"),
		]
		unlocked = true
		dialogue_box.show_text()

		Globals.puzzle_solved.emit()
