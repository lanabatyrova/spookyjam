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
		Dialogic.VAR.set_variable("current_decision", GameState.dialogue_facts["k_lost_found"])
		Dialogic.start("res://Scenes/Hallway/mr bright.dtl")
