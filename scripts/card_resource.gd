class_name CardData
extends Resource

enum CardType { NEUTRAL, AMPH, SAD, ANGRY, HAPPY }
enum EnergyGain { ADD, SUBTRACT, NONE }

@export var card_string: String = "idk"
@export var type: CardType = CardType.NEUTRAL
@export var energy_gain: EnergyGain = EnergyGain.ADD
@export var sanity_add: bool = false
@export var day1: String = ""
