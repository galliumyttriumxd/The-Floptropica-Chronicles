extends CanvasLayer

@onready var rect: ColorRect = $ColorRect
@onready var anim: AnimationPlayer = $AnimationPlayer

func fade_out(is_death := false):
	if is_death:
		anim.play("fade_in_black_death")
	else:
		anim.play("fade_in_black")
		
func fade_in(is_death := false):
	anim.play("fade_out_normal")

func change_scene(path: String, load := false, black_screen_time := 0.1, death_screen := false):
	
	fade_out(death_screen)
	await anim.animation_finished

	await get_tree().create_timer(black_screen_time).timeout
	get_tree().change_scene_to_file(path)
	await get_tree().process_frame

	if load:
		await get_tree().create_timer(0.1).timeout

		var player: Node = get_tree().current_scene.get_node_or_null("Player")
		if player == null:
			print("⚠️ No player found in scene to load position!")
			fade_in(death_screen)
			await anim.animation_finished
			return

		var camera: Camera2D = player.get_node_or_null("Camera2D")
		if camera:
			camera.position_smoothing_enabled = false

		player.can_move = false

		if !death_screen:
			SaveManager.load_game(player)

		if death_screen:
			fade_in(true)
			await anim.animation_finished
			fade_in(false)
		else:
			fade_in(false)
		await anim.animation_finished

		SaveManager.load_game(player)

		player.can_move = true
		if camera:
			camera.position_smoothing_enabled = true
	else:
		fade_in()
