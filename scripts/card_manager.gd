extends Node2D

var scene = preload("res://scenes/card.tscn")
var current_cards = 0
var sub_card

@export var cards: Array[CardData] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Utils.replace.connect(place_card)
	for i in range(4):
		var card = scene.instantiate()
		card.placement = i + 1
		add_sibling.call_deferred(card)
		card.go()

	sub_card = scene.instantiate()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func place_card(placement):
	sub_card.placement = placement
	add_sibling.call_deferred(sub_card)
	sub_card.go()

	sub_card = scene.instantiate()
