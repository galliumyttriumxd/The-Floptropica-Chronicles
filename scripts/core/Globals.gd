extends Node

var player: Node2D

signal health_changed 
signal mana_changed
signal defence_changed
signal max_health_changed

var player_level := 1
var player_exp := 0

var player_max_health := 100:
	set(value):
		player_max_health = value
		max_health_changed.emit()

var player_health := 100:
	set(value):
		player_health = value
		health_changed.emit()
		
var player_mana := 100:
	set(value):
		player_mana = value
		mana_changed.emit()

var player_defense := 0:
	set(value):
		player_defense = value
		defence_changed.emit()



var is_dead := false
var can_move = true
var unlocked_spells := []
var unlocked_clefs := []
var last_pos : Vector2
var current_level : String
var using_ability := false
