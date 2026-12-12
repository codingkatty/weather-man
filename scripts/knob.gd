extends Area2D

@export var type = ""
var ori_angle = -33.7
var rain_angle
var sun_angle

#22.1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$knob.rotation = deg_to_rad(ori_angle)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func draw_update():
	if $knob.is_in_group("rain"):
		$knob.rotation = deg_to_rad(ori_angle + 22.1 * (Utils.rain_val - 1))
	elif $knob.is_in_group("sun"):
		$knob.rotation = deg_to_rad(ori_angle + 22.1 * (Utils.sun_val - 1))

func _on_rainy_mouse_exited() -> void:
	if $knob.is_in_group("rain") and Utils.knob_unlocked:
		$knob.modulate = Color8(185, 230, 252)

func _on_rainy_mouse_entered() -> void:
	if $knob.is_in_group("rain") and Utils.knob_unlocked:
		$knob.modulate = Color8(255, 255, 255)

func _on_sunny_mouse_exited() -> void:
	if $knob.is_in_group("sun") and Utils.knob_unlocked:
		$knob.modulate = Color8(252, 214, 196)

func _on_sunny_mouse_entered() -> void:
	if $knob.is_in_group("sun") and Utils.knob_unlocked:
		$knob.modulate = Color8(255, 255, 255)

func _on_rainy_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("mouse_click") and Utils.knob_unlocked:
		if Utils.add:
			Utils.rain_val += 1
		else:
			Utils.rain_val -= 1
		
		if Utils.rain_val < 1:
			Utils.rain_val = 1
		
		if Utils.rain_val > 11:
			Utils.rain_val = 11
		
		Utils.knob_unlocked = false
		Utils.knob_turned.emit()
		Utils.waiting = false
		$knob.modulate = Color8(185, 230, 252)
		draw_update()

func _on_sunny_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("mouse_click") and Utils.knob_unlocked:
		if Utils.add:
			Utils.sun_val += 1
		else:
			Utils.sun_val -= 1

		if Utils.sun_val < 1:
			Utils.sun_val = 1
		
		if Utils.sun_val > 11:
			Utils.sun_val = 11
		
		Utils.knob_unlocked = false
		Utils.knob_turned.emit()
		Utils.waiting = false
		$knob.modulate = Color8(252, 214, 196)
		draw_update()