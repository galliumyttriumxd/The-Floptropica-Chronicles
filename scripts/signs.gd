extends StaticBody2D

@export var frame: int = 0
@export_multiline var dialogue: Array[String] = [] 

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var animated_sprite_effect: AnimatedSprite2D = $AnimatedSprite2D2

func _ready() -> void:
	animated_sprite_2d.frame = frame
	animated_sprite_effect.frame = frame
	
func interact(player, dialogue_box):
	var translated_dialogue: Array[String] = []
	
	for line in dialogue:
		translated_dialogue.append(tr(line))
	
	dialogue_box.dialogue_lines = translated_dialogue
	dialogue_box.show_text()
	
func _on_ability_started():
	animation_player.play("aura_on")
	print("aura on")
	
func _on_ability_ended():
	animation_player.play("aura_off")
	print("aura off")
	
