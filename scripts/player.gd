extends CharacterBody2D

@export var movement_speed: float

@export var max_health := 100
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var shadow: ColorRect = $ColorRect
@onready var dialogue_box: Control = $"CanvasLayer/User UI/DialogueBox"
@onready var interact_cooldown: Timer = $"Interact Cooldown"

var last_dir := Vector2.DOWN

var can_interact := true
var current_interaction: Area2D = null

var encounter_points := 0
var encounter_points_needed := 300
@export var enemy_spawn_rate := 0.8

@onready var current_level = get_tree().current_scene.scene_file_path

signal update_spellbook

func _ready() -> void:
	Globals.player = self
	
	self.emit_signal("health_changed", Globals.player_health)
	
	if dialogue_box:
		dialogue_box.dialogue_started.connect(_on_dialogue_started)
		dialogue_box.dialogue_finished.connect(_on_dialogue_finished)


func _physics_process(_delta: float) -> void:
	var input_vector = Vector2.ZERO

	if Globals.can_move:
		input_vector = Input.get_vector("move_left", "move_right", "move_up", "move_down")

		if input_vector != Vector2.ZERO:
			encounter_points = encounter_points + 1
			print(encounter_points," ", encounter_points_needed)
			last_dir = input_vector.normalized()

		input_vector = input_vector.normalized()
		velocity = input_vector * movement_speed
	else:
		input_vector = Vector2.ZERO
		velocity = input_vector
		
	if input_vector == Vector2.ZERO:
		play_idle_animation()
	else:
		play_walk_animation(input_vector)
		pass

	move_and_slide()
	
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		
		if collider.has_method("push"):
			collider.push(velocity.normalized())

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("interact") and can_interact and current_interaction:
		if Globals.using_ability:
			return
			
		can_interact = false
		
		# Try to talk to the object directly, or its parent
		var target = current_interaction.get_parent() 
		
		if target.has_method("interact"):
			target.interact(self, dialogue_box)
		elif current_interaction.has_method("interact"):
			current_interaction.interact(self, dialogue_box)


	if Input.is_action_just_pressed("debug_damage"):
		take_damage(10)

	if Input.is_action_just_pressed("debug_continue_scene"):
		Transition.change_scene("res://scenes/levels/level_2.tscn")

	if Input.is_action_just_pressed("interact"):
		var spell = generate_spell()
		print(spell)
		print(Globals.unlocked_spells)
		Globals.unlocked_spells.append(spell)
		update_spellbook.emit()
		#print(Globals)
	
	if encounter_points > encounter_points_needed:

		#print("helloa")
		Globals.can_move = false
		velocity = Vector2.ZERO

		encounter_points = 0
		Globals.last_pos = Vector2(self.position.x,self.position.y)
		Globals.current_level = get_tree().current_scene.scene_file_path
		Transition.change_scene("res://scenes/battle.tscn", false, 0.1, 1)
		

func play_idle_animation():
	if last_dir.x > 0:
		anim.play("idle_right")
		anim.flip_h = false
	elif last_dir.x < 0:
		anim.play("idle_right")
		
		anim.flip_h = true
	elif last_dir.y < 0:
		anim.play("idle_up")
	else:
		anim.play("idle_down")

func play_walk_animation(input_vector: Vector2):
	if input_vector.x > 0:
		anim.play("walk_side")

		anim.flip_h = false
	elif input_vector.x < 0:
		anim.play("walk_side")

		anim.flip_h = true
	elif input_vector.y < 0:
		anim.play("walk_up")

	else:
		anim.play("walk_down")


## Save points


func _on_interact_radius_area_entered(area: Area2D) -> void:
	#$Label.visible = true
	current_interaction = area


func _on_interact_radius_area_exited(_area: Area2D) -> void:
	#$Label.visible = false
	current_interaction = null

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
	#print("Player died, loading file...")
	Globals.is_dead = true
	Transition.change_scene(SaveManager.load_scene(), true, 1.0, true)
	Globals.is_dead = false
	#SaveManager.load_game(self)
	
func add_item(item_name: String, amount: int = 1):
	if item_name in Globals.inventory:
		Globals.inventory[item_name] += amount
	else:
		Globals.inventory[item_name] = amount

func remove_item(item_name: String, amount: int = 1):
	if item_name in Globals.inventory:
		Globals.inventory[item_name] -= amount
		if Globals.inventory[item_name] <= 0:
			Globals.inventory.erase(item_name)


func _on_dialogue_started():
	velocity = Vector2.ZERO
	Globals.can_move = false

func _on_dialogue_finished():
	interact_cooldown.start()
	Globals.can_move = true


func _on_interact_cooldown_timeout() -> void:
	can_interact = true

func generate_spell() -> Array:
	
	var categories = ["ATTACK", "DEFENSE", "HEAL"]
	var types = ["TREMBLE", "BASS", "TENOR"]

	var list = [
		categories[randi() % categories.size()],
		types[randi() % types.size()],
		randi_range(5, 15),
		randi_range(5, 15),
		randi_range(0, 4),
		randi_range(0, 4),
		randi_range(0, 4),
		randi_range(0, 4),
		randi_range(0, 4)
	]
	
	return list
