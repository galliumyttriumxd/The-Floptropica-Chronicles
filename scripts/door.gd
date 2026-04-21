extends Area2D

var unlocked := false
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var next_level_path : String
func _ready() -> void:
	Globals.puzzle_solved.connect(_on_puzzle_solved)

func interact(player, dialogue_box):
	if unlocked:
		dialogue_box.dialogue_lines = [
			tr("CONTINUE_LEVEL")
		]
		
		dialogue_box.show_text()
		await dialogue_box.dialogue_finished
		
		Globals.used_torch = {}
		Globals.box_positions = {}
		
		Transition.change_scene(next_level_path)
		
	else:
		dialogue_box.dialogue_lines = [
			tr("CONTINUE_LOCKED_1"),
			tr("CONTINUE_LOCKED_2")
		]
		
		dialogue_box.show_text()
		await dialogue_box.dialogue_finished


func _on_puzzle_solved():
	unlocked = true
	animated_sprite_2d.frame = 1
