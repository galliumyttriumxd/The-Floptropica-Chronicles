extends Control

@export var speed := 600.0
@export var max_damage := 20
@export var base_turns := 1

var turns = base_turns
var direction := 1
var active := false

var damage = 0

@onready var marker: ColorRect = $Marker
@onready var perfect_zone: ColorRect = $PerfectZone
@onready var bar: ColorRect = $Bar

signal attack_done(damage)

func _ready() -> void:
	randomise_perfect()


func randomise_perfect():
	perfect_zone.position.x = randf_range(bar.position.x, bar.size.x) 

func _process(delta):
	if not active:
		return
	
	marker.position.x += speed * direction * delta

	if marker.position.x <= 0:
		direction = 1
	elif marker.position.x + marker.size.x >= bar.size.x:
		direction = -1

		
	if Input.is_action_just_pressed("interact"):
		confirm_attack()
		
	if turns == 0:
		emit_signal("attack_done", damage)
		active = false


func confirm_attack():

	if marker.global_position.x >= perfect_zone.global_position.x and marker.global_position.x <= perfect_zone.global_position.x + perfect_zone.size.x:
		damage = damage + max_damage
		direction = direction * -1
	else:
		var dist = abs(marker.global_position.x - perfect_zone.global_position.x)
		damage = damage + int(max_damage * clamp(1.0 - dist / bar.size.x, 0.2, 1.0))

	randomise_perfect()
	print(damage)
	turns = turns - 1
