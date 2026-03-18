extends Node

var player: Node2D
var player_health := 100
var is_dead := false
var can_move = true
var unlocked_spells := []
var unlocked_clefs := []
var last_pos : Vector2
var current_level : String
var using_ability := false
