extends Node2D

@onready var goals1 = $Goals1
@onready var goals1B = $Goals1B
@onready var goals2 = $Goals2
@onready var goals2B = $Goals2B
@onready var goals3 = $Goals3
@onready var goals3B = $Goals3B
@onready var goals4 = $Goals4
@onready var goals4B = $Goals4B
@onready var goals5 = $Goals5
@onready var goals5B = $Goals5B
@onready var goals6 = $Goals6
@onready var goals6B = $Goals6B

@onready var know1 = $Know1
@onready var know2 = $Know2
@onready var know3 = $Know3
@onready var know4 = $Know4
@onready var know5 = $Know5
@onready var know6 = $Know6
@onready var know7 = $Know7
@onready var know8 = $Know8
@onready var know9 = $Know9
@onready var know10 = $Know10


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_state(GameState.is_minigame)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_state(minigame):
	# Objectives
	goals1.visible = GameState.objectives["stop_timeloop"] == 1
	goals1B.visible = GameState.objectives["stop_timeloop"] == 2
	goals2.visible = GameState.objectives["convince_V"] == 1
	goals2B.visible = GameState.objectives["convince_V"] == 2
	goals3.visible = GameState.objectives["convince_B"] == 1
	goals3B.visible = GameState.objectives["convince_B"] == 2
	goals4.visible = GameState.objectives["convince_N"] == 1
	goals4B.visible = GameState.objectives["convince_N"] == 2
	goals5.visible = GameState.objectives["convince_J"] == 1
	goals5B.visible = GameState.objectives["convince_J"] == 2
	goals6.visible = GameState.objectives["convince_M"] == 1
	goals6B.visible = GameState.objectives["convince_M"] == 2
	# What I Know
	know1.visible = GameState.objectives["timeloop_aware"]
	know2.visible = GameState.objectives["m_blamed"]
	know3.visible = GameState.objectives["b_dress"]
	know4.visible = GameState.objectives["n_glitter_reaction"]
	know5.visible = GameState.objectives["prank_machine_breaks"]
	know6.visible = GameState.objectives["j_powers_wonky"]
	know7.visible = GameState.objectives["d_oblivious"]
	know8.visible = GameState.objectives["silver_importance"]
	know9.visible = GameState.objectives["m_blamed"]
	know10.visible = GameState.objectives["j_at_fault"]
	
	
	
