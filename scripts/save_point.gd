extends Node2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func interact(player, dialogue_box):
	# Hardcode the save dialogue here so you don't have to type it 100 times
	dialogue_box.dialogue_lines = [
		"* This project fills you with determination.",
		"* Your progress has been saved."
	]
	dialogue_box.show_text()
	
	# Actually save the game
	SaveManager.save_game(player)
	print("Floptropica is safe... for now.")

func _on_ability_started():
	animation_player.play("aura_on")
	print("aura on")
	
func _on_ability_ended():
	animation_player.play("aura_off")
	print("aura off")
