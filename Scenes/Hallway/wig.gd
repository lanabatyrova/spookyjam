extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_pressed() -> void:
	Dialogic.VAR.set_variable("interaction", "wig")
	Dialogic.VAR.set_variable("current_decision", GameState.dialogue_facts["k_lost_found"])
	#print(Dialogic.VAR.get_variable("interaction"),Dialogic.VAR.get_variable("cur_day"))
	Dialogic.start("res://Scenes/Hallway/lostandfounditems.dtl")
