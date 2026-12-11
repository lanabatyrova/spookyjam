extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	# Note: she's only here on loop 5 at night!
	if GameState.current_day == 5:
		Dialogic.start("res://Timelines/Loop 5/street_j_5.dtl")
	elif GameState.current_day == 8:
		if !GameState.spoken_today["juniper"]:
			Dialogic.VAR.set_variable("interaction", "Juniper")
			Dialogic.start("res://Timelines/Loop Epilogue/pre-grad.dtl")
			GameState.mark_characters_as_spoken(["juniper"])
