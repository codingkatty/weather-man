extends Camera2D

var randomStrength: float = 20.0
var shakeFade: float = 10.0
var shake_strength: float = 0.0
var rng = RandomNumberGenerator.new()

func _ready() -> void:
	Utils.shake.connect(apply_shake)

func apply_shake():
	shake_strength = randomStrength

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	shake_strength = lerpf(shake_strength, 0, shakeFade * delta)
	offset = Vector2(rng.randf_range(-shake_strength, shake_strength), rng.randf_range(-shake_strength, shake_strength))