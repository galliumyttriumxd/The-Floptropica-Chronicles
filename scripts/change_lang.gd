extends OptionButton

func _on_item_selected(index: int) -> void:
	match index:
		0:
			TranslationServer.set_locale("en")
		1:
			TranslationServer.set_locale("sk")
	
	get_tree().call_group("localized_elements", "update_text")
