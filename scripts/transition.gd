extends CanvasLayer

@onready var rect: ColorRect = $ColorRect
@onready var anim: AnimationPlayer = $AnimationPlayer
@onready var time_offset_timer: Timer = $"Time Offset"
var player: Node = null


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



func change_scene(path: String, has_to_load := false, black_screen_time := 0.1, time_offset := 0.0, death_screen := false, flee := false, change_level := false):

	await get_tree().create_timer(time_offset).timeout
	await get_tree().process_frame
	await play_fade(death_screen, false)

	await get_tree().create_timer(black_screen_time).timeout
	get_tree().change_scene_to_file(path)
	await get_tree().process_frame
	await get_tree().process_frame
	player = get_tree().get_first_node_in_group("player")

	if change_level:
		Globals.used_torch = {}
		Globals.box_positions = {}
	
	if flee and player:
		player.position = Globals.last_pos
		var camera: Camera2D = player.get_node_or_null("Camera2D")
		
		if camera:
			camera.position_smoothing_enabled = false
			await get_tree().process_frame
			camera.position_smoothing_enabled = true
			
		

	if has_to_load:
		await get_tree().create_timer(0.1).timeout
	
		if player == null:
			print("No player found in scene to load position!")
			await play_fade(death_screen, true)
			return

		var camera: Camera2D = player.get_node_or_null("Camera2D")
		
		if camera:
			camera.position_smoothing_enabled = false

		Globals.can_move = false

		if !death_screen:
			SaveManager.load_game(player)
		SaveManager.load_game(player)
		

		await play_fade(death_screen, true)
		await get_tree().process_frame
		
		Globals.can_move = true
		
		if camera:
			camera.position_smoothing_enabled = true
	else:
		await play_fade(false, true)

	
