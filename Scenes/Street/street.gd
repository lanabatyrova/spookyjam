extends Node2D

@onready var juniper = $JuniperButton
@onready var parents = $ParentButton
@onready var evening = $StreetNight
@onready var epilogue = $Epilogue

var current_day: int
var is_night: bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_day = GameState.current_day
	is_night = GameState.midpoint_reached
	update_day(current_day, is_night)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day(day: int, is_night):
	juniper.visible = (day in [8] && GameState.dialogue_facts["epilogue_j_spoken"]) || (day in [5] && GameState.midpoint_reached)
	parents.visible = day in [8] && GameState.dialogue_facts["epilogue_parents_spoken"]
	evening.visible = is_night
	epilogue.visible = day in [8]


func _on_door_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Diner/Diner.tscn")


func _on_to_park_ave_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Park Ave.tscn")


func _on_to_city_road_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/City Road Silver Street.tscn")
