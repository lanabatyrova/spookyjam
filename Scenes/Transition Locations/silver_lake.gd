extends Node2D


@onready var night = $LakeViewNight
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
# Called when the node enters the scene tree for the first time.


func _on_plaque_pressed() -> void:
	Dialogic.start("res://Scenes/Transition Locations/Silver Lake Plaque.dtl")


func _on_to_mine_street_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Mine Street Far.tscn")
