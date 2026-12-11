extends Node2D


@onready var night = $SchoolAveNight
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
	night.visible = is_night
	epilogue.visible = day in [8]


func _on_community_center_enter_pressed() -> void:
	if !current_day in [8]:
		Dialogic.start("res://Timelines/Loop Epilogue/Graduation_CommunityCenter.dtl")
	else:
		get_tree().change_scene_to_file("res://Scenes/Transition Locations/Community Center.tscn")


func _on_to_school_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/School_Outside.tscn")


func _on_to_silver_street_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Park Ave.tscn")


func _on_school_sign_pressed() -> void:
	Dialogic.start("res://Scenes/Hallway/Grad_Sign.dtl")
