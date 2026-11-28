extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	Dialogic.VAR.set_variable("Interaction", "poster")
	print(Dialogic.VAR.get_variable("Interaction"),Dialogic.VAR.get_variable("cur_day"))
	Dialogic.start("res://Scenes/Hallway/Corkboard/Noah_Ad.dtl")
	print("worked!")
