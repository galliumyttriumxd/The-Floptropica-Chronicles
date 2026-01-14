extends CanvasLayer

@onready var rect: ColorRect = $ColorRect
@onready var anim: AnimationPlayer = $AnimationPlayer


func play_fade(is_death: bool, is_in: bool):
	var anim_name := ""
	if is_in:
		anim_name = "fade_out_normal"
	else:
		if is_death:
			Globals.is_dead = true
			anim_name = "fade_in_black_death"
		else:
			anim_name = "fade_in_black"

	anim.play(anim_name)
	await anim.animation_finished



func change_scene(path: String, has_to_load := false, black_screen_time := 0.1, death_screen := false, enemy = null):

	await play_fade(death_screen, false)

	await get_tree().create_timer(black_screen_time).timeout
	get_tree().change_scene_to_file(path)
	await get_tree().process_frame

	if enemy != null:
		pass


	if has_to_load:
		await get_tree().create_timer(0.1).timeout

		var player: Node = get_tree().current_scene.get_node_or_null("Player")
		#var pause_button: Node = get_tree().current_scene.get_node_or_null("User UI")
		
		
		
		if player == null:
			print("No player found in scene to load position!")
			await play_fade(death_screen, true)
			return

		var camera: Camera2D = player.get_node_or_null("Camera2D")
		#var pause_button: Button = player.get_node_or_null("Pause Button")
		

		
		if camera:
			camera.position_smoothing_enabled = false

		player.can_move = false

		if !death_screen:
			SaveManager.load_game(player)
		SaveManager.load_game(player)
		player.can_move = true

		await play_fade(death_screen, true)

		

		if camera:
			camera.position_smoothing_enabled = true
	else:
		await play_fade(false, true)
