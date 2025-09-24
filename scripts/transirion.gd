extends CanvasLayer

@onready var rect: ColorRect = $ColorRect
@onready var anim: AnimationPlayer = $AnimationPlayer
signal finished

func fade_out():
	anim.play("fade_in_black")
	
func fade_in():
	anim.play("fade_out_normal")
	

func change_scene(path: String):
	fade_out()
	await anim.animation_finished
	get_tree().change_scene_to_file(path)
	fade_in()
