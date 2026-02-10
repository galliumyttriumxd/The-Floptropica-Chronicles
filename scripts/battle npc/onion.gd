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
	return ["[wave][color=red]Lady Allium[/color][/wave] appears! You already feel emotional."]

func damage_dialogue():
	var chosen = [
		"[wave]How dare you! This dress is 100% organic silk-peel!",
		"[wave]You're making me cry, and not in the 'happy wedding' way!",
		"[wave]Do not peel what is blessed!...",
		"[wave]My layers! You've reached my inner child! Stop!"
		].pick_random()
	var list: Array
	list.append(chosen)
	return list

func idle_dialogue():
	var chosen = [
		"* Lady Allium stares into your soul. You blink and your eyes start to sting.",
		"* Lady Allium is sobbing. She says it's 'performance art,' but it smells like soup.",
		"* Lady Allium is manifesting a world where avocados are out of season.",
		"* You feel a sudden urge to make a Greek salad. You suppress it out of respect."
	].pick_random()
	var list: Array
	list.append(chosen)
	return list
	
func info_dialogue(health):
	return ["* HP: [color=yellow]{hp}".format({"hp":health}),
			"* A high-society vegetable with a tragic backstory.",
			"* Her hobby is making strangers]ry in the produce aisle.",
			"* [wave]Very sensitive about her layers.[/wave]"
			]

func attacks():
	var roll = randf()
	var result = {"text": [], "damage": 0}
	
	if roll < 0.5: 
		result.text = ["* Layer Peel: A silk layer flies at you. It's itchy."]
		result.damage = 5
	
	elif roll < 0.8: 
		result.text = ["* Daboysian Sob: The smell of onion and pre-workout hits your soul."]
		result.damage = 12
	
	elif roll < 0.95: 
		result.text = ["Basso Blast: She hits a low G that shakes your royal crown!"]
		result.damage = 25
	
	else:
		result.text = ["The Ultimate Onion Ring: A proposal? In this economy? Emotional damage!"]
		result.damage = 50
		
	return result

func damage_anim():
	animated_sprite_2d.play("damage")

func idle_anim():
	var chosen = ["angry_1", "angry_2"].pick_random()
	animated_sprite_2d.play(chosen)
