extends Control

@onready var settings: Control = $Settings
@onready var buttons_paused: VBoxContainer = $"Buttons Paused"
@onready var panel: Panel = $Panel


func _on_settings_pressed() -> void:
	settings.visible = true
	buttons_paused.visible = false
	panel.visible = false
	

func _on_back_pressed() -> void:
	settings.visible = false
	buttons_paused.visible = true
	panel.visible = true
	$"../Pause Button".visible = false
	

func _on_quit_pressed() -> void:
	Globals.reset_values()
	panel.visible = false
	buttons_paused.visible = false
	
	get_tree().paused = false
	Transition.change_scene("res://scenes/main_menu.tscn")



func _on_continue_pressed() -> void:
	$".".visible = false
	$"../Pause Button".disabled = false
	$"../Pause Button".visible = true

	get_tree().paused = false
	
