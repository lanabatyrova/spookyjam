extends Node2D

@onready var night = $Night
@onready var epilogue = $Epilogue
var current_day: int
var is_night: bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_day = GameState.current_day
	is_night = GameState.midpoint_reached
	update_day(current_day)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day(day: int):
	night.visible = is_night
	epilogue.visible = day in [8]


func _on_mine_street_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Mine Street Close.tscn")


func _on_city_road_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Inbetween Graveyard and Library.tscn")
	


func _on_graveyard_way_pressed() -> void:
		get_tree().change_scene_to_file("res://Scenes/Transition Locations/Graveyard Way.tscn")
