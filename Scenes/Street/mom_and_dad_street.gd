extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_pressed() -> void:
	if !GameState.spoken_today["parents"]:
		Dialogic.VAR.set_variable("interaction", "Parents")
		Dialogic.VAR.set_variable("current_decision", GameState.dialogue_facts["parents_show_knowledge"])
		Dialogic.start("res://Timelines/Loop Epilogue/pre-grad.dtl")
		GameState.mark_characters_as_spoken(["parents"])
		
