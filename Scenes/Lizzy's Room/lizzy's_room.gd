extends Node2D

@onready var belt = $Belt
@onready var sewing = $SewingKit
@onready var night = $BedroomNight

var current_day: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_day = GameState.current_day
	update_day(current_day)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day(day: int):
	belt.visible = !GameState.inventory["belt"] && GameState.current_day < 8
	sewing.visible = !GameState.inventory["sewing_kit"] && GameState.current_day < 7
	night.visible = GameState.midpoint_reached


func _on_hallway_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Diner_Upstairs_Hallway.tscn")


func _on_bed_pressed() -> void:
	Dialogic.start("res://Scenes/Lizzy's Room/Bed.dtl")
