extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Utils.hurt.connect(play_anim)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func play_anim():
	$AnimationPlayer.play("hurt")
	%text.position = Vector2(randf_range(-10.0, 10.0), randf_range(-10.0, 10.0))
	%text.visible = true
