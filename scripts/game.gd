extends Node2D

@onready var enemy_spawn_timer: Timer = $EnemySpawnTimer
@export var EnemySpawnRate := 5.0
@export var EnemySpawnChance := 0.8

func _ready():
	var player = $"Player"
	var ui = $"Player/CanvasLayer/User UI"
	
	#ui.set_max_health(player.max_health)
	ui.update_health(Globals.player_health)

	player.connect("health_changed", Callable(ui, "update_health"))


func _on_timer_timeout() -> void:
	if randf() < EnemySpawnChance:
		print("Enemy Spawned")

	
	enemy_spawn_timer.start(EnemySpawnRate)
