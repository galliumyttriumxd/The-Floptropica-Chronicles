extends HSlider

@export var audio_bus_name: String
var audio_bus_id := -1

func _ready():
	audio_bus_id = AudioServer.get_bus_index(audio_bus_name)
	if audio_bus_id == -1:
		push_error("Bus not found: " + audio_bus_name)
		return

	#value_changed.connect(_on_value_changed)
	_on_value_changed(value)

func _on_value_changed(v: float):
	var db = linear_to_db(max(v, 0.001))
	AudioServer.set_bus_volume_db(audio_bus_id, db)
