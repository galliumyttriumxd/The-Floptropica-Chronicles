extends Node

const PLAYER_DATA_FILE_PATH := "user://player_data.tres"
const LEVEL_DATA_FILE_PATH := "user://level_data.tres"
const INVENTORY_DATA_FILE_PATH := "user://inventory.tres"
const SETTINGS_FILE_PATH := "user://settings.tres"

func new_game():
	var player_data := PlayerData.new()
	var level_data := LevelData.new()
	var inventory_data := InventoryData.new()
	
	player_data.player_position = Vector2(0.0, 0.0)
	player_data.player_health = 100
	inventory_data.SavedInventory = {}
	
	level_data.saved_level = "res://scenes/levels/level_1.tscn"
	
	ResourceSaver.save(player_data, PLAYER_DATA_FILE_PATH)
	ResourceSaver.save(level_data, LEVEL_DATA_FILE_PATH)
	ResourceSaver.save(inventory_data, INVENTORY_DATA_FILE_PATH)
	

func save_game(player: Node):
	var player_data := PlayerData.new()
	var level_data := LevelData.new()
	var inventory_data := InventoryData.new()
	
	
	player_data.player_position = player.position
	player_data.player_health = Globals.player_health
	inventory_data.SavedInventory = Globals.inventory
	
	level_data.saved_level = player.current_level
	
	ResourceSaver.save(player_data, PLAYER_DATA_FILE_PATH)
	ResourceSaver.save(level_data, LEVEL_DATA_FILE_PATH)
	ResourceSaver.save(inventory_data, INVENTORY_DATA_FILE_PATH)
	

func save_volume(v_music, v_sfx):
	var save_data := SaveSettings.new()
	save_data.volume_music = v_music
	save_data.volume_sfx = v_sfx
	
	ResourceSaver.save(save_data, SETTINGS_FILE_PATH)
#func load_volume():
	#if not ResourceLoader.exists(SETTINGS_FILE_PATH):
		#return 1.0  # default volume
#
	#var save_data: SaveSettings = ResourceLoader.load(SETTINGS_FILE_PATH)
	#if save_data == null:
		#return 1.0
#
	#return save_data.volume_music
func load_game(player: Node) -> void:
	if not ResourceLoader.exists(PLAYER_DATA_FILE_PATH) and not ResourceLoader.exists(LEVEL_DATA_FILE_PATH) :
		print("No save found")
		return
	
	var player_data: PlayerData = ResourceLoader.load(PLAYER_DATA_FILE_PATH)
	
	if player_data == null:
		print("Failed to load save")
		return
	
	player.position = player_data.player_position
	Globals.player_health = player_data.player_health
	
	
	player.emit_signal("health_changed", Globals.player_health)
func load_scene():
	if not ResourceLoader.exists(LEVEL_DATA_FILE_PATH):
		print("Loading scene error :c")
		return
	var level_data: LevelData = ResourceLoader.load(LEVEL_DATA_FILE_PATH)	
		
	return level_data.saved_level

func load_inventory():
	var saved_inventory = ResourceLoader.load(INVENTORY_DATA_FILE_PATH)
	saved_inventory.SavedInventory = Globals.inventory
	
func save_inventory():
	var inventory_data = ResourceLoader.load(INVENTORY_DATA_FILE_PATH)
	inventory_data.SavedInventory = Globals.inventory
	ResourceSaver.save(inventory_data, INVENTORY_DATA_FILE_PATH)
