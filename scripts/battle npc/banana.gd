extends StaticBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var en_name = "Bananarock"

func entry_dialogue():
	return [tr("E_BANANA_ENT_1")]

func damage_dialogue():
	var lines = ["E_BANANA_DMG_1", "E_BANANA_DMG_2"]
	return [tr(lines.pick_random())]

func idle_dialogue():
	var lines = ["E_BANANA_IDLE_1", "E_BANANA_IDLE_2", "E_BANANA_IDLE_3"]
	return [tr(lines.pick_random())]
	
func info_dialogue(health):
	return [
		"* HP: [color=yellow]{hp}[/color]".format({"hp":health}),
		tr("E_BANANA_INF_1"),
		tr("E_BANANA_INF_2")
	]
	
func attacks():
	var roll = randf()
	var result = {"text": [], "damage": 0}
	
	if roll < 0.5: 
		result.text = [tr("E_BANANA_ATK_1")]
		result.damage = 10
	elif roll < 0.8:
		result.text = [tr("E_BANANA_ATK_2")]
		result.damage = 20
	elif roll < 0.95:
		result.text = [tr("E_BANANA_ATK_3")]
		result.damage = 35
	else:
		result.text = [tr("E_BANANA_ATK_4")]
		result.damage = 55
		
	return result
	
func damage_anim():
	animated_sprite_2d.play("damage")

func idle_anim():
	# Predpokladám, že má animáciu kde headbanguje
	animated_sprite_2d.play("angry")
