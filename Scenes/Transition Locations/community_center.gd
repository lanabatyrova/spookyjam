extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if(GameState.current_day == 1):
		Dialogic.start("res://Timelines/Loop 1/CommunityCenter_1.dtl")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_return_to_school_road_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/School Road.tscn")
