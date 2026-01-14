extends CharacterBody2D

@export var speed := 50.0
@export var turn_strength := 1.5
@export var flutter_amount := 50.0
@export var flutter_speed := 10.0
@export var center := Vector2.ZERO
@export var radius := 64.0
@export var pull_strength := 0.6



var direction := Vector2.RIGHT.rotated(randf() * TAU)
var time := randf() * 10.0

func _ready() -> void:
	$AnimatedSprite2D.modulate = Color.from_hsv(
	randf(),
	0.4,
	1.0)
	center = global_position


func _physics_process(delta):
	time += delta
	
	var turn: float = randf_range(-1.0, 1.0) * turn_strength * delta

	direction = direction.rotated(turn).normalized()
	
	# flutter
	var flutter := sin(time * flutter_speed) * flutter_amount
	var move := direction * speed
	move.y += flutter
	var to_center := center - position
	if to_center.length() > radius:
		direction = direction.lerp(
			to_center.normalized(),
			pull_strength * delta
		).normalized()
	position += move * delta


func rand_dir():
	var turn: float = randf_range(-1.0, 1.0) * turn_strength * 100
	direction = direction.rotated(turn).normalized()

func _on_timer_timeout() -> void:
	$Timer.wait_time = randf_range(0.5, 10.0)
	rand_dir()
