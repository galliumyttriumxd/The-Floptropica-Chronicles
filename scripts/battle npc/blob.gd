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
	return ["* A splash of [color=yellow][wave]Glup[/wave][/color] has been sitting out too long!", 
			"* [shake rate=20.0 level=5]The smell is... aggressive."]

func damage_dialogue():
	var lines = [
		"[wave]Oop! My structural integrity! It's a flop!",
		"[wave]Stop, you're making me splash! This is custom-made goo!",
		"[wave]You're making me lumpy! That's literally assault!",
		"[wave]I'm separating! Someone call a whisk!"
	]
	return [lines.pick_random()]

func idle_dialogue():
	var lines = [
		"* You feel a sense of dread. Or maybe that’s just the salmonella energy.",
		"* Glup is vibrating at a frequency that suggests he's fermented.",
		"* Glup tries to form a sentence, but just makes a 'splut' sound.",
		"* The Blob is thinking about a salad he once knew. He misses the croutons.",
		"* Glup identifies as a puddle. Please do not step on the drip."
	]
	return [lines.pick_random()]
	
func info_dialogue(health):
	return ["* HP: [color=yellow]{hp}[/color]".format({"hp":health}),
			"* A sentient splash of buttermilk and bad decisions.",
			"* Technically 'Best Before 2014,' but he's still manifesting a comeback.",
			"* [shake]May cause mild existential dread and indigestion."
			]
	
func attacks():
	var roll = randf()
	var result = {"text": [], "damage": 0}
	
	if roll < 0.5: 
		result.text = ["* Buttermilk Backlash: Glup sneezes a glob of expired dairy at you."]
		result.damage = 5
	
	elif roll < 0.8:
		result.text = ["* Salmonell-Ya: Glup releases a cloud of 2014 energy. It's giving... biological hazard."]
		result.damage = 12
	
	elif roll < 0.95:
		result.text = ["* The Big Drip: Glup jumps up and lands with a heavy 'SPLUT'. Your outfit is ruined!"]
		result.damage = 25
	
	else:
		result.text = ["* Curdle of Doom: Glup vibrates so hard he turns into chunky cheese. The cringe is lethal!"]
		result.damage = 50
		
	return result
	
func damage_anim():
	animated_sprite_2d.play("damage")

func idle_anim():
	animated_sprite_2d.play("angry")
