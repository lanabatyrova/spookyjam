extends Node2D


@onready var epilogue = $Epilogue

var current_day: int
var is_night: bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
func update_day(day: int, is_night):
	epilogue.visible = day in [8]

func _on_to_silver_street_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Street/Street.tscn")


func _on_to_city_road_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/City Road.tscn")
