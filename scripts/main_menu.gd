extends Control

@onready var settings: Control = $Settings

@onready var main_buttons: VBoxContainer = $"Main Buttons"
@onready var title: RichTextLabel = $Title
@onready var avacado: Sprite2D = $Avacado

@export var speed: float  # degrees per second

func _ready() -> void:
	if not FileAccess.file_exists(SaveManager.LEVEL_DATA_FILE_PATH) and not FileAccess.file_exists(SaveManager.PLAYER_DATA_FILE_PATH):
		$"Main Buttons/Continue".disabled = true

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
	
	$Title.text = "[wave amp=50][rainbow freq=0.2 sat=0.5]The Floptropica Chronicles[/rainbow][/wave]"


func _on_continue_pressed() -> void:
	$"Main Buttons/Continue/Play Sound".play()
	#Transition.change_scene()
	
	Transition.change_scene(SaveManager.load_scene(), true)


func _on_new_game_pressed() -> void:
	if not FileAccess.file_exists(SaveManager.LEVEL_DATA_FILE_PATH) and not FileAccess.file_exists(SaveManager.PLAYER_DATA_FILE_PATH):
		SaveManager.new_game()
		Transition.change_scene(SaveManager.load_scene(), true)
		
	else:
		$PanelContainer.visible = true
		$"Main Buttons".visible = false


func _on_proceed_pressed() -> void:
	SaveManager.new_game()
	Transition.change_scene(SaveManager.load_scene(), true)


func _on_cancel_pressed() -> void:
	$PanelContainer.visible = false
	$"Main Buttons".visible = true
