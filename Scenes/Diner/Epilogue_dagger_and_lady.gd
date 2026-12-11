extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	GameState.learn_dialogue_fact("epilogue_d_spoken")
	GameState.learn_dialogue_fact("epilogue_k_spoken")
	get_parent().get_parent().update_day(GameState.current_day)
	Dialogic.start("res://Timelines/Loop Epilogue/diner_ld_epilogue.dtl")
