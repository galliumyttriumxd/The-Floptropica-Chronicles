extends Node2D

@onready var enemy_hint: Label = $Player/EnemyHint
@onready var player: CharacterBody2D = $Player
@onready var ui: Control = $"Player/CanvasLayer/User UI"



#func _ready():
	#
		#

	#ui.set_max_health(player.max_health)
	#ui.update_health(Globals.player_health)

	#player.connect("health_changed", Callable(ui, "update_health"))
