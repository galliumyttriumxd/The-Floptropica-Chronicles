extends CharacterBody2D

@export var speed := 50.0
@export var turn_strength := 1.5
@export var flutter_amount := 10.0
@export var flutter_speed := 10.0

var direction := Vector2.RIGHT.rotated(randf() * TAU)
var time := randf() * 10.0

func _physics_process(delta):
	time += delta
	
	var turn: float = randf_range(-1.0, 1.0) * turn_strength * delta

	direction = direction.rotated(turn).normalized()
	
	# flutter
	var flutter := sin(time * flutter_speed) * flutter_amount
	var move := direction * speed
	move.y += flutter
	
	position += move * delta

func rand_dir():
	var turn: float = randf_range(-1.0, 1.0) * turn_strength * 100
	direction = direction.rotated(turn).normalized()

func _on_timer_timeout() -> void:
	$Timer.wait_time = randf_range(0.5, 10.0)
	rand_dir()
