extends Node2D

@onready var Night = $Night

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
	Night.visible = is_night
	
func _on_to_mine_street_far_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Mine Street Far.tscn")

func _on_to_graveyard_junction_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Graveyard Way Junction.tscn")
