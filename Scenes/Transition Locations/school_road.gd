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
	#print("New ", ProgressionTracker.requirement_sets["8"]["parents_dialog"])
	if GameState.current_day == 8:
		if ProgressionTracker.is_requirement_met("8"):
			play_epilogue()
		elif !ProgressionTracker.requirement_sets["8"]["parents_dialog"]:
			Dialogic.VAR.set_variable("interaction", "parents_missing")
			Dialogic.start("res://Timelines/Loop Epilogue/Graduation_CommunityCenter.dtl")
		else:
			Dialogic.VAR.set_variable("interaction", "stuff_missing")
			Dialogic.start("res://Timelines/Loop Epilogue/Graduation_CommunityCenter.dtl")
	else:
		get_tree().change_scene_to_file("res://Scenes/Transition Locations/Community Center.tscn")

func play_epilogue():
	Dialogic.signal_event.connect(_on_dialogic_signal)
	Dialogic.VAR.set_variable("interaction", "complete")
	Dialogic.VAR.set_variable("current_decision", GameState.dialogue_facts["k_lost_found"])
	Dialogic.start("res://Timelines/Loop Epilogue/Graduation_CommunityCenter.dtl")

func _on_dialogic_signal(arg):
	print("Signal sent! ",arg)
	if arg == "end":
		get_tree().change_scene_to_file("res://Scenes/Main Menu/The Game.tscn")

func _on_to_school_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/School_Outside.tscn")


func _on_to_silver_street_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Transition Locations/Park Ave.tscn")


func _on_gradsign_pressed() -> void:
	Dialogic.start("res://Scenes/Hallway/Grad_Sign.dtl")
