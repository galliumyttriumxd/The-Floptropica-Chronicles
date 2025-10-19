extends Node2D

@onready var enemy_spawn_timer: Timer = $EnemySpawnTimer
@export var EnemySpawnRate := 5.0
@export var EnemySpawnChance := 0.8

func _ready() -> void:
	#SaveManager.load_game($Player)
	pass
	

func _on_timer_timeout() -> void:
	if randf() < EnemySpawnChance:
		print("Enemy Spawned")
		#get_tree().change_scene_to_file("res://scenes/battle.tscn")
		
	
	enemy_spawn_timer.start(EnemySpawnRate)


func _on_save_pressed() -> void:
		SaveManager.save_game($Player)

func _on_load_pressed() -> void:
		SaveManager.load_game($Player)
