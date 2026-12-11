extends Node2D

@onready var Bright = $"OfficeDay/Mr Bright"
@onready var night = $OfficeNight
@onready var lf_no_belt = $LostFoundNoBelt
@onready var ladyknight = $LadyKnightButton
@onready var dagger = $DaggerButton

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
	Bright.visible = !is_night
	lf_no_belt.visible = GameState.inventory["belt"] || GameState.current_day > 7
	ladyknight.visible = day in [8] && GameState.dialogue_facts["epilogue_k_spoken"] && GameState.dialogue_facts["k_lost_found"]
	dagger.visible = day in [8] && GameState.dialogue_facts["epilogue_d_spoken"] && GameState.dialogue_facts["k_lost_found"]

func _on_leave_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/School_Upstairs.tscn")
