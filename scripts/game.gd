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
#
#func _on_area_2d_body_entered(body: CharacterBody2D) -> void:
	#Globals.change_camera_limits(-200, 100000, -250, 100)
	#
#
#func _on_area_2d_body_exited(body: CharacterBody2D) -> void:
	#Globals.change_camera_limits(752, 1000000, -1000000, -250)
#
#
#func _on_area_2_body_entered(body: Node2D) -> void: # 1st save point area
	#Globals.change_camera_limits(200, 752, -680, -453)
#
#
#func _on_area_2_body_exited(body: Node2D) -> void:
	#print("hello")
	#Globals.change_camera_limits(752, 1000000, -1000000, -250)
