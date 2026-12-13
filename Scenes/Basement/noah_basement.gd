extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func can_be_convinced() -> bool:
	return GameState.inventory["belt"] && GameState.facts["n_detention"] && GameState.inventory["allergy_meds"]

func _on_pressed() -> void:
	if can_be_convinced():
		Dialogic.start("res://Timelines/Loop 4/basement_n_4.dtl")
		var emitted_signal
		while (emitted_signal != "midpoint_updated"):
			emitted_signal = await Dialogic.signal_event
		get_parent().get_parent().update_day(GameState.current_day)
	else:
		print("NOAH PRESSED (basement)")
		if !GameState.spoken_today["noah"]:
			print("should be playing the scene")
			Dialogic.start("res://Scenes/Basement/Noah_Basement.dtl")
