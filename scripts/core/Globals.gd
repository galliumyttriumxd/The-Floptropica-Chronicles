extends Node

var player: Node2D
var camera: Camera2D

signal health_changed 
signal mana_changed
signal defence_changed
signal max_health_changed
signal spell_unlocked
signal puzzle_solved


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
var used_torch := {}
var last_pos : Vector2
var current_level : String
var last_visited_level : String
var box_positions := {}

var using_ability := false
var force_ability := false

var dialogue_active := false

func change_camera_limits(left: int, right: int, top: int, bottom: int):
	if camera:
		camera.limit_left = left
		camera.limit_right = right
		camera.limit_top = top
		camera.limit_bottom = bottom

func reset_values():
	unlocked_spells = []
	unlocked_clefs = []
	used_torch = {}
	box_positions = {}
