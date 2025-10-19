extends CharacterBody2D

@export var movement_speed: float

@onready var sprite_2d: Sprite2D = $Sprite2D

var can_move := true

var enemySpawn := 0
var current_save_point: Area2D = null

@onready var current_level = get_tree().current_scene.scene_file_path


func _physics_process(delta: float) -> void:
	var position = Vector2.ZERO
	$Sprite2D.rotation += 5 * delta
	
	if can_move:
		position.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
		position.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
		
		position = position.normalized()

		velocity = position * movement_speed
		move_and_slide()
	
	if Input.is_action_just_pressed("interact") and current_save_point:
		if current_save_point.can_save:
			SaveManager.save_game(self)
			
	if Input.is_action_just_pressed("ui_accept"):
		Transition.change_scene("res://scenes/levels/level_2.tscn")


func _on_interact_radius_area_entered(area: Area2D) -> void:
	if area.is_in_group("save points"):
		current_save_point = area
		$Label.visible = true
		#print("Entered save point!")

func _on_interact_radius_area_exited(area: Area2D) -> void:
	if area == current_save_point:
		current_save_point = null
		$Label.visible = false
		
		#print("Left save point!")
