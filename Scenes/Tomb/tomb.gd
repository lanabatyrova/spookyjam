extends Node2D

@onready var ladyknight = $LadyKnightButton
@onready var dagger = $DaggerButton

var current_day: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_day = GameState.current_day
	update_day(current_day)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day(day: int):
	ladyknight.visible = day in [8] && GameState.dialogue_facts["epilogue_k_spoken"] && !GameState.dialogue_facts["k_lost_found"]
	dagger.visible = day in [8] && GameState.dialogue_facts["epilogue_k_spoken"] && !GameState.dialogue_facts["k_lost_found"]
