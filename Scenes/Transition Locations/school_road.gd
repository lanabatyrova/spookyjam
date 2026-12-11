extends Node2D

@onready var noah = $NoahButton
@onready var night = $SchoolAveNight
@onready var epilogue = $Epilogue


var current_day: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_day(GameState.current_day)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day(day: int):
	noah.visible = day in [8] && GameState.dialogue_facts["epilogue_n_spoken"]
	night.visible = GameState.midpoint_reached
	epilogue.visible = day in [8]

func _on_community_center_enter_pressed() -> void:
	if GameState.current_day == 8:
		pass
	else:
		get_tree().change_scene_to_file("res://Scenes/Transition Locations/Community Center.tscn")


func _on_to_school_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/School_Outside.tscn")


func _on_to_silver_street_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Park Ave.tscn")
