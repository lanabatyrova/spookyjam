extends Node2D

@onready var barb_noah_juni = $BNJButton
@onready var mom_dad = $ParentButton
@onready var valerie = $ValButton
@onready var knight_dagger = $KDButton

var current_day: int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_day = GameState.current_day
	update_day(current_day)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day(day: int):
	barb_noah_juni.visible = !GameState.dialogue_facts["epilogue_b_spoken"] #chanve if you wanna split them
	mom_dad.visible = !GameState.dialogue_facts["epilogue_parents_spoken"]
	valerie.visible = !GameState.dialogue_facts["epilogue_v_spoken"]
	knight_dagger.visible = !GameState.dialogue_facts["epilogue_k_spoken"]
