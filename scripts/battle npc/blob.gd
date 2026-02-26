extends StaticBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var en_name = "Glup"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func entry_dialogue():
	return [tr("E_GLUP_ENT_1"), tr("E_GLUP_ENT_2")]

func damage_dialogue():
	var lines = ["E_GLUP_DMG_1", "E_GLUP_DMG_2", "E_GLUP_DMG_3", "E_GLUP_DMG_4"]
	return [tr(lines.pick_random())]

func idle_dialogue():
	var lines = ["E_GLUP_IDLE_1", "E_GLUP_IDLE_2", "E_GLUP_IDLE_3", "E_GLUP_IDLE_4", "E_GLUP_IDLE_5"]
	return [tr(lines.pick_random())]
	
func info_dialogue(health):
	return [
		"* HP: [color=yellow]{hp}[/color]".format({"hp":health}),
		tr("E_GLUP_INF_2"),
		tr("E_GLUP_INF_3"),
		tr("E_GLUP_INF_4")
	]
	
func attacks():
	var roll = randf()
	var result = {"text": [], "damage": 0}
	
	if roll < 0.5: 
		result.text = [tr("E_GLUP_ATK_1")]
		result.damage = 5
	elif roll < 0.8:
		result.text = [tr("E_GLUP_ATK_2")]
		result.damage = 12
	elif roll < 0.95:
		result.text = [tr("E_GLUP_ATK_3")]
		result.damage = 25
	else:
		result.text = [tr("E_GLUP_ATK_4")]
		result.damage = 50
		
	return result
	
func damage_anim():
	animated_sprite_2d.play("damage")

func idle_anim():
	animated_sprite_2d.play("angry")
