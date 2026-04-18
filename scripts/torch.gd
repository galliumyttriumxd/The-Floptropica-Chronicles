extends Node2D

func interact(player, dialogue_box):
	Globals.player_health = Globals.player_max_health
	Globals.player_mana = 100
	dialogue_box.dialogue_lines = [
		tr("TORCH_CORE_POWER"),
		tr("TORCH_RESTORED")
	]
	dialogue_box.show_text()


#func _on_ability_started():
	#animation_player.play("aura_on")
	#print("aura on")
	#
#func _on_ability_ended():
	#animation_player.play("aura_off")
	#print("aura off")
