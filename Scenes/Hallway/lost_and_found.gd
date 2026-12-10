extends Node2D

@onready var belt = $Belt

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_day()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_day():
	belt.visible = !GameState.inventory["belt"] && GameState.current_day < 8
