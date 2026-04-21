extends CharacterBody2D

@export var push_speed := 100.0
@onready var animation_player: AnimationPlayer = $AnimationPlayer
func _ready() -> void:
	load_box_position()
	
func load_box_position():
	if Globals.box_positions.has(self.name):
		self.position = Globals.box_positions[self.name]
		print("Krabica ", self.name, " sa presunula na: ", self.position)

func _physics_process(delta):
	update_global_position()
	if velocity.length() > 0:
		move_and_slide()
	velocity = Vector2.ZERO
	
func update_global_position():
	Globals.box_positions[self.name] = self.position
	
func push(direction: Vector2):
	velocity = direction * push_speed



func _on_ability_started():
	animation_player.play("aura_on")
	
	
func _on_ability_ended():
	animation_player.play("aura_off")

	
