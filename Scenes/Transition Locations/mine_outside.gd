extends Node2D

@onready var Night = $MineEntranceNight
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
	Night.visible = is_night
	epilogue.visible = day in [8]

func _on_mine_enter_pressed() -> void:
	if !current_day in [7,8]:
		Dialogic.VAR.set_variable("interaction", "silver_mine")
		Dialogic.start("res://Timelines/not_allowed.dtl")
	else:
		get_tree().change_scene_to_file("res://Scenes/Silver Mine/SilverMine.tscn")

func _on_to_mine_street_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Mine Street Far.tscn")
