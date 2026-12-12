extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#i really tried with this one LOL
func _on_pressed() -> void:
	if !GameState.spoken_today["mr_bright"]:
		if !GameState.current_day == 6 && !GameState.midpoint_reached == true:
			Dialogic.start("res://Scenes/Hallway/mr bright.dtl")
			await Dialogic.timeline_ended
		else:
			Dialogic.VAR.set_variable("interaction", "night")
			Dialogic.start("res://Scenes/Hallway/mr bright.dtl")
			await Dialogic.timeline_ended
