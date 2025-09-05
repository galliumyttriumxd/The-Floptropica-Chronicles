extends Control

@onready var panel: Panel = $Panel
@onready var main_buttons: VBoxContainer = $"Main Buttons"


func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_settings_pressed() -> void:
	$"Main Buttons".visible = false
	$Panel.visible = true


func _on_back_pressed() -> void: ## settings
	$"Main Buttons".visible = true
	$Panel.visible = false
