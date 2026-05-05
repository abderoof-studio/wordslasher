extends RigidBody2D

# ================= NODES =================

@onready var shape: CollisionShape2D = $Shape
@onready var sprite0: Sprite2D = $Sprite0
@onready var sprite01: Sprite2D = $Sprite1
var outline_sprite: Sprite2D  # To hold our new shadow

@onready var viewport: SubViewport = $SubViewport
@onready var animal: Node3D = $SubViewport/Node3D/Animal

@onready var word_container: Node2D = $word
@onready var word_label: RichTextLabel = $word/RichTextLabel

@onready var body1: RigidBody2D = $Body1
@onready var body2: RigidBody2D = $Body2
@onready var sprite1: Sprite2D = $Body1/Sprite1
@onready var sprite2: Sprite2D = $Body2/Sprite2

@onready var body3: RigidBody2D = $Body3
@onready var body4: RigidBody2D = $Body4
@onready var sprite3: Sprite2D = $Body3/Sprite3
@onready var sprite4: Sprite2D = $Body4/Sprite4

@onready var horizontal_halves := [body1, body2]
@onready var vertical_halves := [body3, body4]

@onready var slash_effect = GameConfig.slash_effect
@onready var cut_sfx = $Spawn2

# ================= STATE =================

var is_cut: bool = false     # 🔒 engine safety lock
var did_cut: bool = false    # 🎮 gameplay logic
var fruit_name: String = ""
var write_mode := false

signal score(fruit_name: String)
signal life(missed_texture, missed_name)

var freeze_word := false

const TOP_BOUND := 0.0
const BOTTOM_BOUND := 1080.0

var letter_colors: Array = [
	'#00e1ff',
	'#00ff7e',
	'#00e1ff',
	'#00ff7e',
]

# ================= READY =================

func _ready() -> void:
	cut_sfx = get_node_or_null("/root/Game/Spawn2")
	gravity_scale = 0.35

	# Hide halves and disable physics
	for body in horizontal_halves + vertical_halves:
		if body:
			body.visible = false
			PhysicsServer2D.body_set_mode(
				body.get_rid(),
				PhysicsServer2D.BODY_MODE_KINEMATIC
			)
	if sprite0:
		_create_outline()
#func attach_word(chunks: Array, colors: Array) -> void:
	#if not word_label:
		#return
#
	#word_label.bbcode_enabled = true
	#word_label.text = _colorize_word(chunks, colors)
#
	## Hide fruit visuals in write mode
	#if sprite0:
		#sprite0.visible = false
	#if sprite01:
		#sprite01.visible = false
#
	#await get_tree().process_frame
#
	## Resize collision to text
	#if shape and shape.shape is RectangleShape2D:
		#var size := word_label.size
		#shape.shape.extents = size * 0.5 + Vector2(8, 8)

func _create_outline():
	# Duplicate sprite0
	outline_sprite = sprite0.duplicate()
	
	# Add it as a child of the fruit
	add_child(outline_sprite)
	
	# Move it behind the main fruit
	outline_sprite.show_behind_parent = true
	outline_sprite.z_index = -1
	
	# Scale it up slightly (e.g., 10% bigger)
	outline_sprite.scale = sprite0.scale * 1.1
	
	# Turn it black (or a dark color) for the outline effect
	outline_sprite.modulate = Color(0, 0, 0, 1) # Black with 50% transparency
	
	# Ensure it follows the main sprite's visibility
	outline_sprite.visible = sprite0.visible

func attach_word(chunks: Array, colors: Array) -> void:
	write_mode = true

	# Hide fruit visuals (indicator only)
	if sprite0:
		sprite0.visible = false
	if sprite01:
		sprite01.visible = false

	# Setup word
	if not word_label:
		return

	word_label.bbcode_enabled = true
	word_label.add_theme_font_size_override("normal_font_size", 69)
	word_label.text = _colorize_word(chunks, colors)

	await get_tree().process_frame

	# 🔥 RETARGET COLLISION TO WORD
	if shape and shape.shape is RectangleShape2D:
		var size := word_label.size
		shape.shape.extents = size * 0.5 + Vector2(10, 10)
		shape.position = word_label.position + size * 0.5


func _colorize_word(chunks: Array, colors: Array) -> String:
	var result := ""
	for i in range(chunks.size()):
		result += "[color=%s]%s[/color]" % [colors[i % colors.size()], chunks[i]]
	return result

# ================= FREEZE =================

func freeze() -> void:
	freeze_word = true
	linear_velocity = Vector2.ZERO
	PhysicsServer2D.body_set_mode(get_rid(), PhysicsServer2D.BODY_MODE_KINEMATIC)
	
func unfreeze() -> void:
	freeze_word = false
	PhysicsServer2D.body_set_mode(get_rid(), PhysicsServer2D.BODY_MODE_RIGID)
	sleeping = false
	
# ================= SPAWN =================
func _physics_process(_delta: float) -> void:
	if freeze_word or did_cut:
		return
	
	if GameConfig.train_mode == "write" and not did_cut:
		global_position.x += sin(Time.get_ticks_msec() * 0.001) * 0.2

	var pos := global_position
	var vel := linear_velocity

	# Hit bottom → bounce up
	if pos.y > BOTTOM_BOUND:
		pos.y = BOTTOM_BOUND
		vel.y = -abs(vel.y)  # keep same speed, force upward
		linear_velocity = vel
		global_position = pos

	# Hit top → bounce down
	elif pos.y < TOP_BOUND:
		pos.y = TOP_BOUND
		vel.y = abs(vel.y)   # keep same speed, force downward
		linear_velocity = vel
		global_position = pos

func generate(initial_pos: Vector2) -> void:
	if GameConfig.learn_mode:
		global_position = initial_pos
		freeze()
		return

	global_position = initial_pos

	var initial_vel := Vector2(0, randf_range(-850, -650))

	if initial_pos.x < 640.0:
		initial_vel = initial_vel.rotated(deg_to_rad(randf_range(-25.0, 0.0)))
	else:
		initial_vel = initial_vel.rotated(deg_to_rad(randf_range(0.0, 25.0)))

	var angle_deg: float = abs(rad_to_deg(initial_vel.angle()))
	var impulse_scale: float = lerp(1.0, 0.6, clamp(angle_deg / 30.0, 0.0, 1.0))
	initial_vel.x *= impulse_scale

	linear_velocity = initial_vel
	angular_velocity = randf_range(-10.0, 10.0)

# ================= CUT ENTRY =================
# ⚠️ THIS MUST STAY LIGHT

func cut(swipe_direction: Vector2, hit_position: Vector2) -> void:
	if is_cut:
		return
	is_cut = true

	# 🚨 defer ALL heavy logic
	call_deferred("_do_cut", swipe_direction, hit_position)

# ================= CUT LOGIC =================

func _do_cut(swipe_direction: Vector2, hit_position: Vector2) -> void:
	if did_cut:
		return
	did_cut = true

	# 🔊 sound
	if cut_sfx:
		cut_sfx.play()

	emit_signal("score", fruit_name)

	match slash_effect:
		"Disappear":
			queue_free()
			return

		"Shrink":
			var tween := create_tween()
			tween.tween_property(
				self,
				"scale",
				Vector2.ZERO,
				0.3
			).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)
			tween.tween_callback(queue_free)
			return

	_disable_main_body()

	var angle := _get_angle_from_shape_center(hit_position)
	var horizontal := _is_horizontal_angle(angle)

	if horizontal:
		var perp := Vector2(-swipe_direction.y, swipe_direction.x).normalized()
		_perform_cut(body1, body2, perp)
	else:
		_perform_cut(body3, body4, swipe_direction)

# ================= HELPERS =================

func _get_angle_from_shape_center(hit_pos: Vector2) -> float:
	var center := shape.global_position
	var to_hit := hit_pos - center
	return fmod(rad_to_deg(to_hit.angle()) + 360.0, 360.0)

func _is_horizontal_angle(angle: float) -> bool:
	return (angle > 45 and angle < 135) or (angle > 225 and angle < 315)

func _disable_main_body() -> void:
	PhysicsServer2D.body_set_mode(get_rid(), PhysicsServer2D.BODY_MODE_KINEMATIC)
	if is_instance_valid(sprite0):
		sprite0.queue_free()
	# Also remove the outline!
	if is_instance_valid(outline_sprite):
		outline_sprite.queue_free()
	if is_instance_valid(shape):
		shape.queue_free()

# ================= SLICE HALVES =================
# Call this function whenever you want to change color & visibility
func _change_sprite_color():
	# Pick a random color
	var random_color = letter_colors[randi() % letter_colors.size()]
	if sprite01:
		sprite01.modulate = random_color
	
func _perform_cut(body_a: RigidBody2D, body_b: RigidBody2D, offset_dir: Vector2) -> void:
	const OFFSET_DISTANCE := 10.0
	const IMPULSE_STRENGTH := 140.0

	var offset := offset_dir.rotated(global_rotation) * OFFSET_DISTANCE

	for body in [body_a, body_b]:
		if not body:
			continue

		PhysicsServer2D.body_set_mode(body.get_rid(), PhysicsServer2D.BODY_MODE_RIGID)
		body.visible = true
		body.global_position = global_position + (offset if body == body_b else -offset)
		body.global_rotation = global_rotation
		body.gravity_scale = gravity_scale
		body.linear_velocity = linear_velocity

		var impulse := offset.normalized() * IMPULSE_STRENGTH * (1 if body == body_b else -1)
		body.apply_impulse(impulse)
		body.angular_velocity = angular_velocity * (0.5 if body == body_b else 0.9)
		body.sleeping = false

	if freeze_word:
		freeze_word = false

# ================= CLEANUP =================

func _process(delta):
	if not did_cut:
		pass
	else:
		for body in horizontal_halves + vertical_halves:
			if is_instance_valid(body) and body.visible and body.global_position.y > 1080:
				body.queue_free()
