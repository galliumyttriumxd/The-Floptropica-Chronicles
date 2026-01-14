extends CharacterBody2D

@export var speed := 200

func push(dir: Vector2) -> void:
	# iba jeden dominantný smer
	if abs(dir.x) > abs(dir.y):
		dir.y = 0
	else:
		dir.x = 0
	dir = dir.sign()
	velocity = dir * speed  # používa natívnu velocity

func _physics_process(_delta):
	if velocity != Vector2.ZERO:
		move_and_slide()
	velocity = Vector2.ZERO
