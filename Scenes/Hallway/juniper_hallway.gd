extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:
	match GameState.current_day:
		1:
			if !GameState.spoken_today["juniper"]:
				Dialogic.start("res://Timelines/Loop 1/hallway_jbn_1.dtl")
				await Dialogic.timeline_ended
				if ProgressionTracker.is_requirement_met("1A"):
					Dialogic.start("res://Timelines/Loop 1/midpoint_1.dtl")
					var emitted_signal
					while (emitted_signal != "midpoint_updated"):
						emitted_signal = await Dialogic.signal_event
					get_parent().get_parent().update_day(GameState.current_day)
		2:
			if !GameState.spoken_today["juniper"]:
				Dialogic.start("res://Timelines/Loop 2/hallway_jbn_2.dtl")
		3:
			if !GameState.spoken_today["juniper"]:
				Dialogic.start("res://Timelines/Loop 3/hallway_jbn_3.dtl")
				await Dialogic.timeline_ended
				if ProgressionTracker.is_requirement_met("3A"):
					Dialogic.start("res://Timelines/Loop 3/midpoint_3.dtl")
					var emitted_signal
					while (emitted_signal != "midpoint_updated"):
						emitted_signal = await Dialogic.signal_event
					get_parent().get_parent().update_day(GameState.current_day)
		4:
			if !GameState.spoken_today["juniper"]:
				Dialogic.start("res://Timelines/Loop 4/hallway_j_4.dtl")
				GameState.mark_characters_as_spoken(["juniper"])
				get_parent().get_parent().update_day(GameState.current_day)
		8:
			if !GameState.spoken_today["juniper"]:
				Dialogic.start("res://Timelines/Loop Epilogue/hallway_jnbv_epilogue.dtl")
				var emitted_signal
				while (emitted_signal != "ending_started"):
						emitted_signal = await Dialogic.signal_event
				get_tree().change_scene_to_file("res://Scenes/BlackScreen.tscn")
				await Dialogic.timeline_ended
				get_tree().change_scene_to_file("res://Scenes/Main Menu/The Game.tscn")
		_: print("how did this even happen???")

func _on_dialogic_signal(argument:String):
	if argument == "end":
			get_tree().change_scene_to_file("res://Scenes/Main Menu/The Game.tscn")
