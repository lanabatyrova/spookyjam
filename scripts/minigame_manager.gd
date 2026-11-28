
extends Node2D

var strikes = 0
# generic fillers for minigames, should all be false 
# at the start of each minigame. Once a correct item
# is clicked, its respective info gets set to true,
# and it will no longer be clickable for that minigame
var convincers = {
	"info_1": false,
	"info_2": false,
	"info_3": false,
	"info_4": false,
	"info_5": false,
	"info_6": false,
	"info_7": false
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_background(0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func use_convincer(id):
	convincers[id] = true
	print("Used Convincer ",id, "\n Result:", convincers)

func reset_convincers(): 
	convincers = {
	"info_1": false,
	"info_2": false,
	"info_3": false,
	"info_4": false,
	"info_5": false,
	"info_6": false,
	"info_7": false
}

func update_background(strike: int):
	pass

func add_strike():
	strikes += 1

func reset_strikes():
	strikes = 0
