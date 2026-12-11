extends Node2D

@onready var epilogue = $Epilogue
@onready var evening = $CityRoadNight

var current_day: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_day(GameState.current_day)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day(day: int):
	evening.visible = GameState.midpoint_reached
	epilogue.visible = day in [8]
	
func _on_library_enter_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Library/Library.tscn")


func _on_to_mine_street_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Inbetween Graveyard and Library.tscn")


func _on_to_silver_street_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/City Road Silver Street.tscn")


func _on_city_hall_pressed() -> void:
	pass # Replace with function body.
