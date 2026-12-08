extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func is_convinceable():
	return GameState.inventory["sewing_kit"] && GameState.facts["b_clown_school"] && GameState.facts["b_camp_story"]

func _on_pressed() -> void:
	match GameState.current_day:
		3:
			if is_convinceable():
				Dialogic.start("res://Timelines/Loop 3/hallway_b_3.dtl")
			else:
				Dialogic.VAR.set_variable("interaction", "barb")
				Dialogic.start("res://Timelines/not_ready_vo.dtl")
		_: print("how did this even happen???")
