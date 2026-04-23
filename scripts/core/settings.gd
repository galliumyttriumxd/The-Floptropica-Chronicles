extends Control

var bus_master_id: int
var bus_music_id: int
var bus_sfx_id: int

@onready var master_slider: HSlider = $MarginContainer/ScrollContainer/VBoxContainer/MasterControl
@onready var music_slider: HSlider = $MarginContainer/ScrollContainer/VBoxContainer/MusicControl
@onready var sfx_slider: HSlider = $MarginContainer/ScrollContainer/VBoxContainer/SFXControl

func _ready() -> void:
	bus_master_id = AudioServer.get_bus_index("Master")
	bus_music_id = AudioServer.get_bus_index("Music")
	bus_sfx_id = AudioServer.get_bus_index("SFX")

	var settings = SaveManager.load_and_apply_volume()
	if settings:
		master_slider.value = settings.volume_master
		music_slider.value = settings.volume_music
		sfx_slider.value = settings.volume_sfx
	

func _update_bus_volume(bus_id: int, value: float) -> void:
	if bus_id != -1:
		var db = linear_to_db(max(value, 0.0001))
		AudioServer.set_bus_volume_db(bus_id, db)

func _on_master_control_value_changed(value: float) -> void:
	_update_bus_volume(bus_master_id, value)
	SaveManager.save_volume(master_slider.value, music_slider.value, sfx_slider.value)

func _on_music_control_value_changed(value: float) -> void:
	_update_bus_volume(bus_music_id, value)
	SaveManager.save_volume(master_slider.value, music_slider.value, sfx_slider.value)

func _on_sfx_control_value_changed(value: float) -> void:
	_update_bus_volume(bus_sfx_id, value)
	SaveManager.save_volume(master_slider.value, music_slider.value, sfx_slider.value)

func _on_languages_item_selected(index: int) -> void:
	match index:
		0:
			TranslationServer.set_locale("en")
		1:
			TranslationServer.set_locale("sk")
	
	get_tree().call_group("localized_elements", "update_text")

func _on_fullscreen_btn_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		
