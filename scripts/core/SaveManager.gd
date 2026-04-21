extends Node

const PLAYER_DATA_FILE_PATH := "user://player_data.tres"
const LEVEL_DATA_FILE_PATH := "user://level_data.tres"
const INVENTORY_DATA_FILE_PATH := "user://inventory.tres"
const SETTINGS_FILE_PATH := "user://settings.tres"
const PROPS_DATA_FILE_PATH := "user://props_data.tres"

func new_game():
	var player_data := PlayerData.new()
	var level_data := LevelData.new()
	var inventory_data := InventoryData.new()
	var props_data := PropsData.new()
	player_data.player_position = Vector2(-298, -513)
	player_data.player_health = 100
	player_data.player_mana = 100
	player_data.player_defense = 0
	player_data.player_level = 1
	
	inventory_data.SavedSpells = []
	
	level_data.saved_level = "res://scenes/levels/level_1.tscn"
	props_data.prop_positions = {}
	props_data.used_torches = {}
	
	ResourceSaver.save(props_data, PROPS_DATA_FILE_PATH)
	ResourceSaver.save(player_data, PLAYER_DATA_FILE_PATH)
	ResourceSaver.save(level_data, LEVEL_DATA_FILE_PATH)
	ResourceSaver.save(inventory_data, INVENTORY_DATA_FILE_PATH)
	

func save_game(player: Node):
	var player_data := PlayerData.new()
	var level_data := LevelData.new()
	var inventory_data := InventoryData.new()
	var props_data := PropsData.new()
	
	
	player_data.player_position = player.position
	player_data.player_health = Globals.player_health
	player_data.player_mana = Globals.player_mana
	player_data.player_defense = Globals.player_defense
	player_data.player_level = Globals.player_level
	player_data.player_exp = Globals.player_exp
	inventory_data.SavedSpells = Globals.unlocked_spells
	level_data.saved_level = player.current_level
	
	props_data.prop_positions = Globals.box_positions
	props_data.used_torches = Globals.used_torch
	
	ResourceSaver.save(props_data, PROPS_DATA_FILE_PATH)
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
	if not ResourceLoader.exists(PLAYER_DATA_FILE_PATH):
		return

	var player_data: PlayerData = ResourceLoader.load(PLAYER_DATA_FILE_PATH)
	var props_data: PropsData = ResourceLoader.load(PROPS_DATA_FILE_PATH)
	
	
	if player_data:
		player.position = player_data.player_position
		Globals.player_health = player_data.player_health
		Globals.player_defense = player_data.player_defense
		Globals.player_level = player_data.player_level
		Globals.player_mana = player_data.player_mana
		Globals.player_exp = player_data.player_exp
		load_spells()
		
	if props_data:
		Globals.used_torch = props_data.used_torches
		Globals.box_positions = props_data.prop_positions
	player.get_tree().call_group("torches", "check_if_used")
	player.get_tree().call_group("box", "load_box_position")
func load_scene():
	if not ResourceLoader.exists(LEVEL_DATA_FILE_PATH):
		print("Loading scene error :c")
		return
	var level_data: LevelData = ResourceLoader.load(LEVEL_DATA_FILE_PATH)	
		
	return level_data.saved_level

func load_spells():
	var saved_inventory = ResourceLoader.load(INVENTORY_DATA_FILE_PATH)
	Globals.unlocked_spells = saved_inventory.SavedSpells
	
func save_spells():
	var inventory_data = ResourceLoader.load(INVENTORY_DATA_FILE_PATH)
	inventory_data.SavedSpells = Globals.unlocked_spells
	ResourceSaver.save(inventory_data, INVENTORY_DATA_FILE_PATH)
#
#func save_props():
#
	#var props_data := PropsData.new()
#
	#var boxes = get_tree().get_nodes_in_group("box")
	#for box in boxes:
		#props_data.prop_positions[box.name] = box.position
#
#
	#var torches = get_tree().get_nodes_in_group("torches")
	#for torch in torches:
		#props_data.used_torches[torch.name] = torch.is_used
		#
	#ResourceSaver.save(props_data, PROPS_DATA_FILE_PATH)
	#print("Props saved!")
#

#func load_props():
	#if not ResourceLoader.exists(PROPS_DATA_FILE_PATH):
		#return
		#
	#var props_data: PropsData = ResourceLoader.load(PROPS_DATA_FILE_PATH)
	#if props_data:
		#var boxes = get_tree().get_nodes_in_group("box")
		#for box in boxes:
			#if props_data.prop_positions.has(box.name):
				#box.position = props_data.prop_positions[box.name]
#
		#var torches = get_tree().get_nodes_in_group("torches")
		#for torch in torches:
			#if props_data.used_torches.has(torch.name):
				#torch.is_used = props_data.used_torches[torch.name]
				#if torch.is_used:
					#torch.sequence_ui.hide()
