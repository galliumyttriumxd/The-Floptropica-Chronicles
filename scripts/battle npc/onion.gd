extends StaticBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var en_name = "Lady Allium"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	
func entry_dialogue():
	return [tr("E_LADY_ALLIUM_ENTRY")]

func damage_dialogue():
	var key = ["E_LADY_ALLIUM_DMG_1", "E_LADY_ALLIUM_DMG_2", "E_LADY_ALLIUM_DMG_3", "E_LADY_ALLIUM_DMG_4"]
	var text = tr(key.pick_random())
	return [text]

func idle_dialogue():
	var key = ["E_LADY_ALLIUM_IDLE_1", "E_LADY_ALLIUM_IDLE_2", "E_LADY_ALLIUM_IDLE_3", "E_LADY_ALLIUM_IDLE_4"]
	var text = tr(key.pick_random())
	return [text]
	
func info_dialogue(health):
	return [
		"* HP: [color=yellow]{hp}[/color]".format({"hp":health}),
		tr("E_LADY_ALLIUM_INFO_2"),
		tr("E_LADY_ALLIUM_INFO_3"),
		tr("E_LADY_ALLIUM_INFO_4")
	]

func attacks():
	var roll = randf()
	var result = {"text": [], "damage": 0}
	
	if roll < 0.5: 
		result.text = [tr("E_LADY_ALLIUM_ATK_1")]
		result.damage = 5
	
	elif roll < 0.8: 
		result.text = [tr("E_LADY_ALLIUM_ATK_2")]
		result.damage = 12
	
	elif roll < 0.95: 
		result.text = [tr("E_LADY_ALLIUM_ATK_3")]
		result.damage = 25
	
	else:
		result.text = [tr("E_LADY_ALLIUM_ATK_4")]
		result.damage = 50
		
	return result

func damage_anim():
	animated_sprite_2d.play("damage")

func idle_anim():
	var chosen = ["angry_1", "angry_2"].pick_random()
	animated_sprite_2d.play(chosen)
