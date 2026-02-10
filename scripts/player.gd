extends CharacterBody2D

@export var movement_speed: float

@export var max_health := 100
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
@onready var shadow: ColorRect = $ColorRect
@onready var dialogue_box: Control = $"CanvasLayer/User UI/DialogueBox"
@onready var interact_cooldown: Timer = $"Interact Cooldown"

var last_dir := Vector2.DOWN

var can_move := true
var can_interact := true
var current_interaction: Area2D = null

var encounter_points := 0
@export var encounter_points_needed := 300
@export var enemy_spawn_rate := 0.8

@onready var current_level = get_tree().current_scene.scene_file_path


func _ready() -> void:
	Globals.player = self
	self.emit_signal("health_changed", Globals.player_health)
	
	if dialogue_box:
		dialogue_box.dialogue_started.connect(_on_dialogue_started)
		dialogue_box.dialogue_finished.connect(_on_dialogue_finished)


func _physics_process(_delta: float) -> void:
	var input_vector = Vector2.ZERO

	if can_move:
		input_vector.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
		input_vector.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")

		if input_vector != Vector2.ZERO:
			encounter_points = encounter_points + 1
			#print(encounter_points)
			last_dir = input_vector.normalized()

		input_vector = input_vector.normalized()
		velocity = input_vector * movement_speed

	if input_vector == Vector2.ZERO:
		play_idle_animation()
	else:
		play_walk_animation(input_vector)
		pass

	move_and_slide()
	
	for i in get_slide_collision_count():
		var col = get_slide_collision(i)
		if col.get_collider().is_in_group("pushable"):
			var dir = velocity
			if abs(dir.x) > abs(dir.y):
				dir.y = 0
			else:
				dir.x = 0
			dir = dir.sign()
			push_chain(col.get_collider(), dir)


	if Input.is_action_just_pressed("interact") and can_interact and current_interaction:
		can_interact = false
		

		if current_interaction.is_in_group("save points"):
			dialogue_box.dialogue_lines = [
				"* This project fills you with determination.",
				"* Your progress has been saved."
			]
			dialogue_box.show_text()
			
			SaveManager.save_game(self)

		elif current_interaction.is_in_group("onion"):
			dialogue_box.dialogue_lines = [
				"The Daboysian empire...",
				"[color=red][wave amp=50.0 freq=5.0 connected=1]THEY ARE HERE!",
				"Save us.. [color=pink]Queen Jiafei[/color]!"
			]
			
			dialogue_box.show_text()


	if Input.is_action_just_pressed("debug_damage"):
		take_damage(10)

	if Input.is_action_just_pressed("debug_continue_scene"):
		Transition.change_scene("res://scenes/levels/level_2.tscn")

	#if Input.is_action_just_pressed("ui_accept"):
		#print(Globals.player_health)
		
	if encounter_points > encounter_points_needed:
		#print("Enemy Spawned")
		can_move = false
		velocity = Vector2.ZERO
		#enemy_hint.visible = true
		encounter_points = 0
		Globals.last_pos = Vector2(self.position.x,self.position.y)
		Globals.current_level = get_tree().current_scene.scene_file_path
		Transition.change_scene("res://scenes/battle.tscn", false, 0.1, 1)

func push_chain(box: CharacterBody2D, dir: Vector2, pushed_boxes := []) -> void:
	if box == null:
		return
	if box in pushed_boxes:
		return  # už pushnuté → stop
	pushed_boxes.append(box)
	
	box.push(dir)
	
	for i in box.get_slide_collision_count():
		var col = box.get_slide_collision(i)
		var other = col.get_collider()
		if other.is_in_group("pushable") and other != box:
			push_chain(other, dir, pushed_boxes)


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
		# Move the whole shadow right
		#shadow.position.x = -50
		anim.flip_h = false
	elif input_vector.x < 0:
		anim.play("walk_side")
		# Move the whole shadow left
		#shadow.position.x = -60
		anim.flip_h = true
	elif input_vector.y < 0:
		anim.play("walk_up")
		#shadow.position.x = -45-10 # Center it when walking up
	else:
		anim.play("walk_down")
		#shadow.position.x = -45-10 # Center it when walking down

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
	can_move = false

func _on_dialogue_finished():
	interact_cooldown.start()
	can_move = true


func _on_interact_cooldown_timeout() -> void:
	can_interact = true
