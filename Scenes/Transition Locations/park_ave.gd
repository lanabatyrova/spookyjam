extends Node2D

@onready var epilogue = $Epilogue
@onready var night = $ParkAveNight

var current_day: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_day(GameState.current_day)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day(day: int):
	night.visible = GameState.midpoint_reached
	epilogue.visible = day in [8]


func _on_to_graveyard_way_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Graveyard Way.tscn")


func _on_to_silver_street_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Street/Street.tscn")


func _on_to_school_road_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/School Road.tscn")
