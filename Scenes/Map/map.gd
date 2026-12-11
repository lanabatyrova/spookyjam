extends Control

@onready var tomb_button = $CanvasLayer/TombButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_map()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_map():
	tomb_button.visible = GameState.current_day in [8]
