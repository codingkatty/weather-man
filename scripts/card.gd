extends Area2D

var draging = false
var hover = false
var placed = false
var in_zone = false
var ori_pos
var ori_rot
var rng = RandomNumberGenerator.new()

@export var card_front_image: Texture2D

func _ready() -> void:
	ori_rot = deg_to_rad(rng.randf_range(-3.0, 3.0))
	ori_pos = position
	$card_front.texture = card_front_image

func _process(delta: float) -> void:
	if draging and not placed:
		var mouse_pos = get_global_mouse_position()
		global_position = global_position.lerp(mouse_pos, delta * 15.0)
		rotation = lerp_angle(rotation, deg_to_rad(-10.2), delta * 10)
	elif not placed:
		rotation = lerp_angle(rotation, ori_rot, delta * 10)
		if not hover:
			global_position = global_position.lerp(ori_pos, delta * 15.0)

func _on_mouse_entered() -> void:
	if not draging and not placed:
		hover = true
		position.y -= 30

func _on_mouse_exited() -> void:
	if not draging and not placed:
		hover = false
		position.y += 30

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("mouse_click") and not placed:
		draging = true

func _input(event: InputEvent) -> void:
	if event.is_action_released("mouse_click") and not placed:
		draging = false
		hover = false

		if in_zone:
			place()

func place():
	placed = true
	rotation += deg_to_rad(3)
	position.x += 20
	position.y += 20
	$AnimationPlayer.play("flip")
	$shake_time.start()

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "flip":
		$AnimationPlayer.play("fade")
	elif anim_name == "fade":
		queue_free()

func _on_shake_time_timeout() -> void:
	%Camera2D.apply_shake()
