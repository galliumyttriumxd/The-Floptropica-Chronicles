extends Node2D

var enemies = ["Kaneki", "Xenomorph", "Houndmaster"]


func _ready() -> void:
	var current_enemy = enemies.pick_random()
	print(current_enemy)
