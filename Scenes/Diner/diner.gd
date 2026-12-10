extends Node2D

@onready var meds = $AllergyMeds
@onready var barb = $BarbButton
@onready var juniper = $JuniperButton
@onready var noah = $NoahButton
@onready var evening = $DinerNight
@onready var epilogue = $Epilogue
@onready var question = $QuestionMark

var current_day: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_day = GameState.current_day
	update_day(current_day)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day(day: int):
	meds.visible = !GameState.inventory["allergy_meds"] && GameState.current_day < 8
	barb.visible = day in [1,2] && GameState.midpoint_reached
	juniper.visible = day in [1,2] && GameState.midpoint_reached  || day in [4] && GameState.midpoint_reached && !GameState.spoken_today["juniper"]
	noah.visible = day in [1,2] && GameState.midpoint_reached
	evening.visible = GameState.midpoint_reached
	epilogue.visible = day in [8]
	question.visible = day in [3] && GameState.midpoint_reached

func _on_door_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Street/Street.tscn")

func _on_room_door_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Diner_Stairs.tscn")

func _on_texture_button_pressed() -> void:
	Dialogic.start("res://Scenes/Diner/menu.dtl")


func _on_question_mark_pressed() -> void:
	Dialogic.start("res://Timelines/Loop 3/wherearethey.dtl")
