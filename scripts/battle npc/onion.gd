extends StaticBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@onready var en_name = "Onion"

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
		"How dare you! This dress is 100% organic silk-peel!",
		"You're making me cry, and not in the 'happy wedding' way!",
		"Do not peel what is blessed!...",
		"My layers! You've reached my inner child! Stop!"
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
	
func info_dialogue():
	return ["* A high-society vegetable with a tragic backstory.",
			"* Her hobby is making strangers cry in the produce aisle.",
			"* [wave]Very sensitive about her layers.[/wave]"
			]

func damage_anim():
	animated_sprite_2d.play("damage")

func idle_anim():
	var chosen = ["angry_1", "angry_2"].pick_random()
	animated_sprite_2d.play(chosen)
