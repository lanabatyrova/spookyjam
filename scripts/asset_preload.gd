extends Node

const BARB_PORTRAIT = preload("res://Characters/Layered Portraits/layered_portrait_barb.tscn")
const DAGGER_PORTRAIT = preload("res://Characters/Layered Portraits/layered_portrait_dagger.tscn")
const JUNIPER_PORTRAIT = preload("res://Characters/Layered Portraits/layered_portrait_juniper.tscn")
const JUNIPER_SERIOUS_PORTRAIT = preload("res://Characters/Layered Portraits/layered_portrait_juniper_serious.tscn")
const KNIGHTMARE_PORTRAIT = preload("res://Characters/Layered Portraits/layered_portrait_knightmare.tscn")
const KNIGHTMARE_ANGRY_PORTRAIT = preload("res://Characters/Layered Portraits/layered_portrait_knightmare_angry.tscn")
const LADY_PORTRAIT = preload("res://Characters/Layered Portraits/layered_portrait_lady macdeath.tscn")
const LIZZY_PORTRAIT = preload("res://Characters/Layered Portraits/layered_portrait_lizzy.tscn")
const NOAH_PORTRAIT = preload("res://Characters/Layered Portraits/layered_portrait_noah.tscn")
const VALERIE_PORTRAIT = preload("res://Characters/Layered Portraits/layered_portrait_valerie.tscn")

func _ready() -> void:
	# Referencing the constants keeps the resources loaded.
	print("Portrait scenes preloaded")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
