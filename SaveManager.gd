extends Node

func save_game(player: Node):
	var save_data := SaveData.new()
	
	save_data.player_position = player.position
	
	ResourceSaver.save(save_data, "user://savegame.tres")

func load_game(player: Node):
	if not FileAccess.file_exists("user://savegame.tres"):
		return
	var save_data: SaveData = load("user://savegame.tres")
	
	player.position = save_data.player_position
