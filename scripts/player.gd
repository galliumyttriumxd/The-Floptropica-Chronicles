extends CharacterBody2D

@export var movement_speed: float
@onready var sprite_2d: Sprite2D = $Sprite2D

@export var max_health := 100

var can_move := true

var enemySpawn := 0
var current_save_point: Area2D = null

@onready var current_level = get_tree().current_scene.scene_file_path

func _ready() -> void:
	self.emit_signal("health_changed", Globals.player_health)


func _physics_process(delta: float) -> void:
	var position = Vector2.ZERO
	sprite_2d.rotation += 5 * delta
	
	if can_move:
		position.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
		position.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
		
		position = position.normalized()

		velocity = position * movement_speed
		move_and_slide()
	
	if Input.is_action_just_pressed("interact") and current_save_point:
		if current_save_point.can_save:
			SaveManager.save_game(self)

	if Input.is_action_just_pressed("debug_damage"):
		take_damage(10)
		
	if Input.is_action_just_pressed("debug_continue_scene"):
		Transition.change_scene("res://scenes/levels/level_2.tscn")
		
		
	if Input.is_action_just_pressed("ui_accept"):
		#take_damage(10)
		print(Globals.player_health)

## Save points

func _on_interact_radius_area_entered(area: Area2D) -> void:
	if area.is_in_group("save points"):
		current_save_point = area
		$Label.visible = true
		add_item("Bubble")
		 #print("Entered save point!")

func _on_interact_radius_area_exited(area: Area2D) -> void:
	if area == current_save_point:
		current_save_point = null
		$Label.visible = false
		# print("Left save point!")

## Health a zivoty

signal health_changed(value: int)

func take_damage(amount: int):
	Globals.player_health = clamp(Globals.player_health - amount, 0, max_health)
	emit_signal("health_changed", Globals.player_health)
	if Globals.player_health <= 0:
		die()

func heal(amount: int):
	Globals.player_health = clamp(Globals.player_health + amount, 0, max_health)
	emit_signal("health_changed", Globals.player_health)

func die():
	print("Player died, loading file...")
	Globals.is_dead = true
	Transition.change_scene(SaveManager.load_scene(), true, 1.0, true)
	Globals.is_dead = false
	#SaveManager.load_game(self)
	
func add_item(name: String, amount: int = 1):
	if name in Globals.inventory:
		Globals.inventory[name] += amount
	else:
		Globals.inventory[name] = amount

func remove_item(name: String, amount: int = 1):
	if name in Globals.inventory:
		Globals.inventory[name] -= amount
		if Globals.inventory[name] <= 0:
			Globals.inventory.erase(name)
