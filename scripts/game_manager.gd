extends Node

signal shake
signal replace(placement)
signal play_card(id)
signal hurt
signal knob_turned

var no_hover = false
var waiting = false

var rain_val = 1
var sun_val = 1
var knob_unlocked = false

var add = false

var lvl = "day1"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_viewport().physics_object_picking_sort = true
	get_viewport().physics_object_picking_first_only = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
