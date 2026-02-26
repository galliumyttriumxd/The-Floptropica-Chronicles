extends OptionButton

func _on_item_selected(index: int) -> void:
	match index:
		0:
			TranslationServer.set_locale("en")
		1:
			TranslationServer.set_locale("sk")
	
	# Slay tip: Toto zabezpečí, že sa texty okamžite aktualizujú
	get_tree().call_group("localized_elements", "update_text")
