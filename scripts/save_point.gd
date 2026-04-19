extends Node2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func interact(player, dialogue_box):
	dialogue_box.dialogue_lines = [
		tr("SAVE_DET_1"),
		tr("SAVE_DET_2"),
		tr("SAVE_PROG")
	]
	dialogue_box.show_text()
	SaveManager.save_game(player)


func _on_ability_started():
	animation_player.play("aura_on")
	print("aura on")
	
func _on_ability_ended():
	animation_player.play("aura_off")
	print("aura off")
