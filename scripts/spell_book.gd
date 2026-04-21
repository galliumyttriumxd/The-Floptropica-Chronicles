extends Control

@onready var attack_spells: VBoxContainer = $"Attack Spells/MarginContainer/HBoxContainer/ScrollContainer/Left"
@onready var defense_spells: VBoxContainer = $"Defense Spells/MarginContainer/HBoxContainer/ScrollContainer/Right"
@onready var heal_spells: VBoxContainer = $"Heal Spells/MarginContainer/HBoxContainer/ScrollContainer/Left"

var clef_images = {
	"TREMBLE": preload("res://assets/UI/huslovy.png"),
	"BASS": preload("res://assets/UI/basso.png"),
	"TENOR": preload("res://assets/UI/tretie.png")
}


func _ready() -> void:
	#SaveManager.load_spells()
	Globals.spell_unlocked.connect(_on_update_book_visuals)
	update_book_visuals()

func _on_update_book_visuals():
	update_book_visuals()

func update_book_visuals():
	print("hello world - Spellbook is updating! Slay.")
	var lists = [attack_spells, defense_spells, heal_spells]
	for list in lists:
		for child in list.get_children():
			list.remove_child(child) # Okamžite ho vyhodíme zo stromu
			child.queue_free()       # A potom ho v kľude necháme zmazať
	
	for child in attack_spells.get_children():
		child.queue_free()
	for child in defense_spells.get_children():
		child.queue_free()
	for child in heal_spells.get_children():
		child.queue_free()
	for spell in Globals.unlocked_spells:
		var new_row = preload("res://scenes/sequence.tscn").instantiate()
		
		var type = spell[0]
		var clef = spell[1]
		var damage = spell[2]
		var mana = spell[3]
		
		var notes = spell.slice(4, 9)
		#print(notes)
		#print(Globals.unlocked_spells)
		new_row.update_notes(notes)
			
		
		new_row.get_node("HBoxContainer/ClefIcon").texture = clef_images[clef]
		new_row.update_info(mana, damage)
		
		
		if type == "ATTACK":
			attack_spells.add_child(new_row)
		elif type == "DEFENSE":
			defense_spells.add_child(new_row)
		elif type == "HEAL":
			heal_spells.add_child(new_row)
			


func _on_button_toggled(toggled_on: bool) -> void:
	if toggled_on:

		$"Attack Spells".visible = false
		$"Defense Spells".visible = false
		$"Heal Spells".visible = true
		$Button.text = "ATK/DEF"
	else:
		$"Attack Spells".visible = true
		$"Defense Spells".visible = true
		$"Heal Spells".visible = false
		$Button.text = "Heal"
		
