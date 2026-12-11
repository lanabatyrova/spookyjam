extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	GameState.learn_dialogue_fact("epilogue_parents_spoken")
	Dialogic.VAR.set_variable("current_decision",GameState.spoken_today["barb"] and GameState.spoken_today["dagger"])
	get_parent().get_parent().update_day(GameState.current_day)
	Dialogic.start("res://Timelines/Loop Epilogue/diner_parents_epilogue.dtl")
