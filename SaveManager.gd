extends Node

const SAVE_GAME_FILE_PATH := "user://savegame.tres"
const SETTINGS_FILE_PATH := "user://settings.tres"

func new_game():
	var save_data := SaveData.new()
	save_data.saved_level = "res://scenes/levels/level_1.tscn"
	save_data.player_position = Vector2(0.0, 0.0)
	ResourceSaver.save(save_data, SAVE_GAME_FILE_PATH)
	

func save_game(player: Node):
	var save_data := SaveData.new()
	save_data.player_position = player.position
	save_data.saved_level = player.current_level
	save_data.player_health = player.health
	
	ResourceSaver.save(save_data, SAVE_GAME_FILE_PATH)

func save_volume(v_music, v_sfx):
	var save_data := SaveSettings.new()
	save_data.volume_music = v_music
	save_data.volume_sfx = v_sfx
	
	ResourceSaver.save(save_data, SETTINGS_FILE_PATH)

func load_volume():
	var save_data: SaveSettings = ResourceLoader.load(SETTINGS_FILE_PATH)
	if not ResourceLoader.exists(SETTINGS_FILE_PATH):
		return 1.0
	return save_data.volume_music

func load_game(player: Node) -> void:
	if not ResourceLoader.exists(SAVE_GAME_FILE_PATH):
		print("No save found")
		return
	
	var save_data: SaveData = ResourceLoader.load(SAVE_GAME_FILE_PATH)
	if save_data == null:
		print("Failed to load save")
		return
	
	player.position = save_data.player_position
	player.health = save_data.player_health
	player.emit_signal("health_changed", player.health)
	#print("Game loaded!")

func load_scene():
	var save_data: SaveData = ResourceLoader.load(SAVE_GAME_FILE_PATH)	
	if not ResourceLoader.exists("user://savegame.tres"):
		return
	return save_data.saved_level
