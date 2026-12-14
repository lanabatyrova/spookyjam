extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_update_hover_state()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _update_hover_state():
	if !GameState.is_minigame || MinigameManager.convincers["info_6"] && (GameState.current_day == 6 || GameState.current_day == 7):
		mouse_filter = Control.MOUSE_FILTER_IGNORE
	else:
		mouse_filter = Control.MOUSE_FILTER_STOP

func _on_pressed() -> void:
	if(GameState.is_minigame):
		if(GameState.current_day == 6):
			Dialogic.VAR.set_variable("is_success", true)
			Dialogic.VAR.set_variable("current_item", "lm_dagger_vouch")
			MinigameManager.use_convincer("info_6")
			MenuManager.close_journal()
		if(GameState.current_day == 7):
			Dialogic.VAR.set_variable("is_success", true)
			Dialogic.VAR.set_variable("current_item", "dagger")
			#print(Dialogic.VAR.get_variable("current_item"))
			MinigameManager.use_convincer("info_6")
			MenuManager.close_journal()
		else:
			MenuManager.close_journal()
