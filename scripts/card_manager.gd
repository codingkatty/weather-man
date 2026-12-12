extends Node2D

var scene = preload("res://scenes/card.tscn")
var current_cards = 0
var sub_card
var rng = RandomNumberGenerator.new()

var crnt_id

@export var cards: Array[CardData] = []

var current_card_id = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Utils.replace.connect(place_card)
	Utils.play_card.connect(card_action)
	Utils.knob_turned.connect(dialog)
	for i in range(4):
		var card = scene.instantiate()
		var id = rng.randi_range(0, 21)
		while id in current_card_id:
			id = rng.randi_range(0, 21)
		current_card_id.append(id)
		card.id = id
		card.str_name = cards[id].card_string
		card.placement = i + 1
		add_sibling.call_deferred(card)
		card.go()

	sub_card = scene.instantiate()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func place_card(placement):
	sub_card.placement = placement
	var id = rng.randi_range(0, 21)
	while id in current_card_id:
		id = rng.randi_range(0, 21)
	current_card_id.append(id)
	sub_card.id = id
	sub_card.str_name = cards[id].card_string
	add_sibling.call_deferred(sub_card)
	sub_card.go()

	sub_card = scene.instantiate()

func card_action(id):
	current_card_id.erase(id)

	#oh waht the heck
	var fin = ""
	match cards[id].energy_gain:
		CardData.EnergyGain.ADD:
			fin = "+1"
			Utils.add = true
		CardData.EnergyGain.SUBTRACT:
			fin = "-1"
			Utils.add = false

	crnt_id = id

	%dialog.text = "%s Energy" % fin
	%hint.visible = true

func dialog():
	if Utils.lvl == "day1":
		%dialog.text = cards[crnt_id].day1
	%hint.visible = false
