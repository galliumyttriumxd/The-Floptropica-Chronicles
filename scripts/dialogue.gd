extends Control
@onready var pozadie: Panel = $Panel

@onready var label: RichTextLabel = $RichTextLabel
@onready var timer: Timer = $Timer
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer2D

@onready var player = get_tree().get_first_node_in_group("player")

signal dialogue_started
signal dialogue_finished

var dialogue_lines: Array
var current_line_index: int = 0

func _ready() -> void:
	set_process_input(false)

func start_dialogue(lines: Array):
	dialogue_lines = lines
	current_line_index = 0
	show_text()

func show_text():
	
	if current_line_index < dialogue_lines.size():
		emit_signal("dialogue_started")
		set_process_input(true)
		pozadie.visible = true
		label.visible = true
		Globals.dialogue_active = true
		label.text = dialogue_lines[current_line_index]
		label.visible_ratio = 0.0
		timer.start()
	else:
		pozadie.visible = false
		label.visible = false
		Globals.dialogue_active = false
		timer.stop()
		current_line_index = 0
		set_process_input(false)
		emit_signal("dialogue_finished")
		


func _input(event: InputEvent) -> void:
	if not pozadie.visible:
		return
		
	if event.is_action_pressed("skip dialogue"):
		if label.visible_ratio < 1.0:
			label.visible_ratio = 1.0
			timer.stop()
		return

	if event.is_action_pressed("interact"):
		if label.visible_ratio >= 1.0:
			current_line_index += 1
			show_text()


func _on_timer_timeout():
	if label.visible_ratio < 1.0:
		label.visible_characters += 1
		audio.play()
	else:
		timer.stop()
