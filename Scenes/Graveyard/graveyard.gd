extends Node2D

@onready var dagger = $DaggerButton
@onready var shakespeare = $PocketShakespeare
@onready var evening = $GraveyardNight
@onready var day = $daysounds
@onready var night = $nightsounds
@onready var epilogue = $Epilogue

var current_day: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_day = GameState.current_day
	update_day(current_day)
	play_music()
	Dialogic.signal_event.connect(_on_dialogic_signal)
	match GameState.current_day:
		7:
			if GameState.midpoint_reached:
				Dialogic.start("res://Timelines/Loop 7/graveyard_vbndm_7.dtl")

func _on_dialogic_signal(argument: Variant) -> void:
	if argument == "start_ambience":
		play_music()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day(day: int):
	dagger.visible = day in [1,3,4,5,6] && GameState.midpoint_reached
	shakespeare.visible = day in [2] && GameState.midpoint_reached && !GameState.inventory["pocket_shakespeare"]
	evening.visible = GameState.midpoint_reached
	epilogue.visible = day in [8]
	
func play_music():
	if GameState.midpoint_reached:
		night.play()
	else:
		day.play()
		

func _on_to_graveyard_way_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Graveyard Way.tscn")


func _on_dagger_button_pressed() -> void:
	if !GameState.spoken_today["dagger"]:
		night.stop()
