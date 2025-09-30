extends Control

@onready var settings: Control = $Settings

@onready var main_buttons: VBoxContainer = $"Main Buttons"
@onready var title: Label = $Title
@onready var avacado: Sprite2D = $Avacado

@export var speed: float  # degrees per second

func _process(delta: float) -> void:
	$Avacado.rotation += speed * delta  # rotate only the icon

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_settings_pressed() -> void:
	$"Main Buttons".visible = false
	$Settings.visible = true
	$Title.text = "Settings"



func _on_back_pressed() -> void:
	$"Main Buttons".visible = true
	$Settings.visible = false
	
	$Title.text = "The Floptropica Chronicles"


func _on_play_pressed() -> void:
	$"Main Buttons/Continue/Play Sound".play()
	Transition.change_scene("res://scenes/levels/level_1.tscn")
