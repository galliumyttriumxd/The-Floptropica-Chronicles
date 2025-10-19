extends CanvasLayer

@onready var rect: ColorRect = $ColorRect
@onready var anim: AnimationPlayer = $AnimationPlayer


func fade_out():
	anim.play("fade_in_black")
	
func fade_in():
	anim.play("fade_out_normal")
	

func change_scene(path: String, load: bool = false, black_screen_time: float = 0.1):
	fade_out()
	await anim.animation_finished
	var timer = Timer.new()
	timer.wait_time = black_screen_time
	timer.one_shot = true
	add_child(timer)
	timer.start()
	await timer.timeout
	get_tree().change_scene_to_file(path)
	
	await get_tree().process_frame
	
	if load:
		await get_tree().create_timer(0.1).timeout
		var player = get_tree().current_scene.get_node_or_null("Player")
		var camera = player.get_node_or_null("Camera2D")
		
		player.can_move = false
		camera.position_smoothing_enabled = false
		
		if player:
			SaveManager.load_game(player)
		else:
			print("⚠️ No player found in scene to load position!")
	
		fade_in()
		await anim.animation_finished
		
		player.can_move = true
		
		camera.position_smoothing_enabled = true
		
		
	else:
		fade_in()
	
