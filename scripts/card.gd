extends Area2D

var draging = false
var hover = false
var placed = false
var in_zone = false
var is_discard = false
var lit = false
var ori_pos
var ori_rot
var ori_z
var id
var str_name
var rng = RandomNumberGenerator.new()
var is_moving = true
var ori_mod = Color8(242, 238, 240)

@export var card_front_image: Texture2D
@export var in_deck: bool = true
@export var placement: int

func update_card():
	if lit:
		$card_front.texture = load("res://images/cards/lit/%s.png" % str_name)
	else:
		$card_front.texture = load("res://images/cards/unlit/%s.png" % str_name)

func set_pos():
	if placement == 1:
		ori_pos = Vector2(157, 562)
		ori_z = 10
	elif placement == 2:
		ori_pos = Vector2(308, 544)
		ori_z = 11
	elif placement == 3:
		ori_pos = Vector2(490, 550)
		ori_z = 12
	elif placement == 4:
		ori_pos = Vector2(664, 575)
		ori_z = 13

	z_index = ori_z
	modulate = ori_mod

func _ready() -> void:
	ori_rot = deg_to_rad(rng.randf_range(-3.0, 3.0))
	position = Vector2(1055, 515)
	set_pos()

	if in_deck:
		$card_front.visible = false
		$card_back.visible = true
		scale = Vector2(0.83, 0.83)
	#else:
		#$card_front.texture = card_front_image

func _process(delta: float) -> void:
	if draging and not placed and not in_deck:
		var mouse_pos = get_global_mouse_position()
		global_position = global_position.lerp(mouse_pos, delta * 15.0)
		rotation = lerp_angle(rotation, deg_to_rad(-10.2), delta * 10)
	elif not placed and not in_deck:
		rotation = lerp_angle(rotation, ori_rot, delta * 10)
		if not hover:
			if Utils.waiting:
				global_position = global_position.lerp(Vector2(ori_pos.x, ori_pos.y + 50), delta * 15.0)
			else:
				global_position = global_position.lerp(ori_pos, delta * 15.0)
			if is_moving and global_position.distance_to(ori_pos) < 2.0:
				global_position = ori_pos
				is_moving = false

func _on_mouse_entered() -> void:
	if not draging and not placed and not in_deck and not is_moving and not Utils.no_hover and not Utils.waiting:
		modulate = Color8(255, 255, 255)
		hover = true
		position.y -= 30

func _on_mouse_exited() -> void:
	if not draging and not placed and not in_deck and not is_moving and not Utils.no_hover and not Utils.waiting:
		modulate = ori_mod
		hover = false
		position.y += 30

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("mouse_click") and not placed and not in_deck and not is_moving and not Utils.waiting:
		z_index = 100
		Utils.no_hover = true
		draging = true

func _input(event: InputEvent) -> void:
	if event.is_action_released("mouse_click") and not placed and not in_deck and not Utils.waiting:
		z_index = ori_z
		Utils.no_hover = false
		draging = false
		hover = false

		if in_zone:
			place()

		if is_discard:
			discard()

func place():
	placed = true
	rotation += deg_to_rad(4)
	position.x += 40
	position.y += 40
	Utils.play_card.emit(id)
	Utils.hurt.emit()
	Utils.waiting = true
	Utils.knob_unlocked = true
	$AnimationPlayer.play("flip")
	$shake_time.start()

func discard():
	placed = true
	$AnimationPlayer.play("gone")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "flip":
		$AnimationPlayer.play("fade")
	elif anim_name == "fade":
		Utils.replace.emit(placement)
		queue_free()
	elif anim_name == "gone":
		Utils.replace.emit(placement)
		queue_free()

func _on_shake_time_timeout() -> void:
	Utils.shake.emit()

func go():
	in_deck = false
	update_card()
