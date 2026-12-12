extends Node2D

@onready var belt = $Belt

var current_day: int
var is_night: bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_day = GameState.current_day
	is_night = GameState.midpoint_reached
	update_day()
	match GameState.current_day:
		6:
			if GameState.midpoint_reached:
				Dialogic.VAR.set_variable("interaction", "6")
				#print(Dialogic.VAR.get_variable("interaction"),Dialogic.VAR.get_variable("cur_day"))
				Dialogic.start("res://Scenes/Hallway/lostandfounditems.dtl")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day():
	belt.visible = !GameState.inventory["belt"] && GameState.current_day < 8
