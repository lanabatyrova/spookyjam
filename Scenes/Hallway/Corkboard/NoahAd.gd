extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	Dialogic.VAR.set_variable("interaction", "poster")
	print("Does dialogic think it's the evening? ",Dialogic.VAR.get_variable("is_evening"))
	print(Dialogic.VAR.get_variable("interaction"),Dialogic.VAR.get_variable("cur_day"))
	print(Dialogic.VAR.get_variable("interaction")," on ",Dialogic.VAR.get_variable("cur_day"))
	
	Dialogic.start("res://Scenes/Hallway/Corkboard/corkboard.dtl")
