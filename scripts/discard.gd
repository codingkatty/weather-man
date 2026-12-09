extends Area2D

var crnt_color = Color8(255, 255, 255)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$Discard.modulate = $Discard.modulate.lerp(crnt_color, delta * 15)

func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("card") and area.is_moving == false:
		area.is_discard = true
		$Discard.position.y -= 20
		crnt_color = Color8(227, 0, 92)

func _on_area_exited(area: Area2D) -> void:
	if area.is_in_group("card") and area.is_moving == false:
		area.is_discard = false
		$Discard.position.y += 20
		crnt_color = Color8(255, 255, 255)
