extends CanvasLayer

@onready var rect: ColorRect = $ColorRect
@onready var anim: AnimationPlayer = $AnimationPlayer


func fade_out():
	anim.play("fade_in_black")
	
func fade_in():
	anim.play("fade_out_normal")
	

func change_scene(path: String, black_screen_time: float = 0.1):
	fade_out()
	await anim.animation_finished
	var timer = Timer.new()
	timer.wait_time = black_screen_time
	timer.one_shot = true
	add_child(timer)
	timer.start()
	await timer.timeout
	get_tree().change_scene_to_file(path)
	fade_in()
