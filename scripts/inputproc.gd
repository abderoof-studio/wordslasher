extends Node2D

@onready var slash_line: Line2D = $Line2D
@onready var sfx_player1 = $"../SlashSFXPlayer1"
@onready var sfx_player2 = $"../SlashSFXPlayer2"

@onready var sword: Sprite2D = $Sword
@onready var sword_trail: GPUParticles2D = $SwordTrail

@onready var ball : Sprite2D = $Ball
@onready var ball_trail: GPUParticles2D = $SwordTrail

@onready var right_hand: Sprite2D = $Right
@onready var left_hand: Sprite2D = $Left
@onready var right_hand2: Sprite2D = $Right2
@onready var left_hand2: Sprite2D = $Left2

var base_sword_scale: Vector2
var base_sword_rotation: float
var base_sword_position: Vector2
var blade_visual_length : float = 1.0

# === SWING WEAPON ===
var swing_active := false
var swing_direction := Vector2.ZERO
var swing_progress := 0.0
var swing_speed := 3.5          # how fast swipe travels
var swing_length := 0.0         # screen distance to travel
var swing_start := Vector2.ZERO
var swing_end := Vector2.ZERO
var swing_finishing := false   # release happened, but we must finish travel
var returning_home := false    # going back to idle position
var idle_loop_dir := 1.0       # direction of looping idle swings

# idle pendulum when player not moving
var idle_time := 0.0
var idle_swinging := false
var idle_amplitude := 140.0     # width of idle swing
var idle_speed := 2.2

var last_drag_time := 0.0
var idle_trigger_delay := 0.12  # how long before idle swing starts

var pressed := false
var gameOver := false
var returning := false
var weapon_equipped : String = "blade" # "blade", "sword", "spin", etc.

var prev_position: Vector2
var cur_position: Vector2

var button_slice_active := false

var return_tween: Tween
var target_sword_pos: Vector2
var sword_velocity: Vector2 = Vector2.ZERO

var sword_smooth_speed := 25.0
var sword_rotation_smooth := 20.0

var blade_anchor_position : Vector2
var blade_length_pixels : float
# ================= PERFORMANCE TUNING =================

var min_point_distance := 6.0          # visual + physics noise filter
var min_cut_speed := 120.0             # prevents slow spam cuts
var max_points := 25                   # trail length
var fade_speed := 0.04                 # fade after release

# One-cut-per-fruit-per-swipe
var cut_this_swipe: Dictionary = {}

var point_lifetime := 0.4   # seconds
var point_times: Array[float] = []

var equipped = "dagger"
var sword_tip_offset: float = 0.0
var sword_pixel_length : float = 0.0

# Cached physics state (IMPORTANT)
var space_state: PhysicsDirectSpaceState2D

func _ready():
	space_state = get_world_2d().get_direct_space_state()
	_setup_line_color()
	if sword and sword.texture:
		# Use texture height as base
		var tex_h = sword.texture.get_height()
		# Calculate REAL distance from pivot to tip
		var tex_size = sword.texture.get_size()

		# Base distance from center → top of texture
		var half_height = tex_size.y * 0.5

		# 🔥 Move slicing point closer to the visible tip.
		# Increase this value to move slice closer to tip.
		# Decrease if it overshoots.
		sword_tip_offset = half_height * 0.5   # ← MAGIC NUMBER (tune 0.75–0.9)
		# IMPORTANT: your blade tip is not the full texture height.
		# Adjust this multiplier until it visually matches.
	if sword:
		base_sword_position = sword.global_position
		base_sword_scale = sword.scale
		if equipped == "spin":
			sword_tip_offset = sword.texture.get_height() * -0.05 * sword.scale.y
		if equipped == "dagger":
			base_sword_rotation = sword.rotation
			

func _setup_line_color():
	match GameConfig.color_theme:
		"Blue":
			slash_line.default_color = Color.BLUE
		"White":
			slash_line.default_color = Color.WHITE
		"#00b57c":
			slash_line.default_color = Color("#00b57c")
		_:
			slash_line.default_color = Color.WHITE

# called for each point on the slash line
func _check_button_overlap(point: Vector2):
	if button_slice_active:
		return  # Ignore slicing while waiting for previous button press

	var active_control: Control = null

	# Determine which menu/control is visible safely
	if is_instance_valid(%Control) and %Control.visible:
		active_control = %Control
	elif is_instance_valid($"../Control2") and $"../Control2".visible:
		active_control = $"../Control2"
	elif is_instance_valid($"../Personalize_menu") and $"../Personalize_menu".visible:
		active_control = $"../Personalize_menu"
	else:
		return

	for btn in active_control.get_children():
		if btn is Button and not cut_this_swipe.has(btn):
			if btn.get_global_rect().has_point(point):
				cut_this_swipe[btn] = true
				_press_button_with_delay(btn, 1.0)  # 1 second delay
				break  # Stop checking other buttons while delay is active

func _press_button_with_delay(btn: Button, delay_sec: float) -> void:
	button_slice_active = true  # lock further slicing

	# Hide slash line
	pressed = false
	slash_line.clear_points()
	slash_line.modulate.a = 0.0

	# Save original stylebox
	var original_stylebox = btn.get_theme_stylebox("normal")

	# Create a hover style
	var hover_stylebox = StyleBoxFlat.new()
	hover_stylebox.bg_color = Color(1, 1, 1, 0.5)  # semi-transparent hover effect
	btn.add_theme_stylebox_override("normal", hover_stylebox)

	# Use a Timer to wait for delay_sec seconds
	var t = Timer.new()
	t.wait_time = delay_sec
	t.one_shot = true
	add_child(t)
	t.start()
	t.timeout.connect(func() -> void:
		if is_instance_valid(btn):
			# Restore original stylebox
			btn.add_theme_stylebox_override("normal", original_stylebox)
			btn.emit_signal("pressed")
			print("Button pressed after delay:", btn.name)
		button_slice_active = false  # unlock slicing
		t.queue_free()
	)

# Coroutine to wait 1s before pressing the button
func _delayed_button_press(btn: Button) -> void:
	# Stop slash line drawing
	pressed = false
	slash_line.clear_points()
	slash_line.modulate.a = 0.0  # hide line

	# Wait 1 second
	await get_tree().create_timer(0.5).timeout

	# Press the button safely
	if is_instance_valid(btn):
		btn.emit_signal("pressed")
		print("Button pressed after delay:", btn.name)

	# Allow slash line again
	pressed = true

# ================= INPUT =================

func _input(event):
	event = make_input_local(event)

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_on_pressed(event.position)
		else:
			released()

	elif event is InputEventMouseMotion and pressed:
		_on_drag(event.position)

	elif event is InputEventScreenTouch:
		if event.pressed:
			_on_pressed(event.position)
		else:
			released()

	elif event is InputEventScreenDrag and pressed:
		_on_drag(event.position)

# ================= SLASH =================

func _on_pressed(pos: Vector2) -> void:
	if gameOver:
		return
		
	if right_hand and right_hand2:
		right_hand2.visible = true
		right_hand.visible = false

	# If sword was returning, stop it
	if return_tween:
		return_tween.kill()
		returning = false

	pressed = true
	cut_this_swipe.clear()
	
	prev_position = pos
	cur_position = pos
	target_sword_pos = pos
	if sword and weapon_equipped == "blade":
		sword.visible = true
		blade_anchor_position = base_sword_position
		sword.global_position = blade_anchor_position
		sword.scale = base_sword_scale
		sword_trail.emitting = true
		
	if sword and weapon_equipped == "sword":
		sword.visible = true
		target_sword_pos = pos
		sword.global_position = pos
		sword.scale = base_sword_scale
		sword_trail.emitting = true

	# Slash line
	slash_line.modulate.a = 1.0
	slash_line.clear_points()
	slash_line.add_point(pos)
	point_times.append(Time.get_ticks_msec() / 1000.0)

	if sfx_player2:
		sfx_player2.play()

	_cut_between(pos, pos)

func blade_equipped(delta):
	if not sword or not pressed:
		return

	var screen_rect = get_viewport_rect()
	
	# 1. THE ANCHOR (The "Hand")
	# We place an imaginary pivot point below the screen.
	# Using target_sword_pos.x makes the handle follow your finger horizontally.
	var anchor_y = screen_rect.size.y + 200.0
	var hand_anchor = Vector2(target_sword_pos.x, anchor_y)
	
	# 2. THE VECTOR (Always Bottom-to-Top)
	# We calculate the vector from the anchor to the finger.
	# Because the anchor is ALWAYS below the finger, 
	# this vector's Y component will ALWAYS be negative (pointing up).
	var to_cursor = target_sword_pos - hand_anchor
	
	# Safety check: if for some reason the finger is below the anchor, 
	# we force the direction to stay Up.
	if to_cursor.y >= 0:
		to_cursor.y = -0.1
		
	var direction = to_cursor.normalized()

	# 3. ROTATION
	# Using your working negative offset (-PI/2.0).
	# Since 'direction' is locked to pointing up, the handle stays down.
	var rotation_offset := -PI / 2.0 
	var target_rotation = direction.angle() + rotation_offset
	
	# We use a very high lerp weight (or no lerp) to prevent "laggy" flipping
	sword.rotation = lerp_angle(sword.rotation, target_rotation, 30.0 * delta)

	# 4. POSITIONING (Zero Stretch)
	# We place the sword so the TIP is at your finger.
	# True visible tip distance (scaled)
	var sword_length = sword_tip_offset * sword.scale.y

	# Position so the TIP — not the center — hits the cursor
	var final_pos = target_sword_pos - (direction * sword_length)
	
	# Final Position = Finger - (Direction vector * length of the sword)

	# 5. APPLY
	sword.global_position = final_pos
	sword.scale = base_sword_scale 
	sword.visible = true

	# 6. TRAIL
	if sword_trail:
		sword_trail.global_position = target_sword_pos

func _on_drag(pos: Vector2) -> void:
	if not pressed:
		return
	
	# Rotate sword toward movement direction
	var direction = (pos - prev_position)
	if direction.length() > 0:
		if sword:
			target_sword_pos = pos
	
	cur_position = pos

	# Sword follow
	if sword_trail:
		sword_trail.global_position = pos

	var delta := pos - prev_position
	var speed: float = delta.length() / max(get_process_delta_time(), 0.001)

	if speed < min_cut_speed:
		return

	if delta.length() < min_point_distance:
		return
	
	last_drag_time = Time.get_ticks_msec() / 1000.0

	# detect meaningful direction change
	if delta.length() > 20:
		_start_swing(delta.normalized(), pos)

	cur_position = pos

	# Draw
	slash_line.add_point(pos)
	point_times.append(Time.get_ticks_msec() / 1000.0)
	_trim_trail()

	# Cut
	_cut_between(prev_position, cur_position)

	prev_position = cur_position
	if sfx_player1:
		sfx_player1.play()

func released() -> void:
	pressed = false
	# if we were swinging, let it finish naturally
	if swing_active:
		swing_finishing = true
	else:
		_start_return_home()
	
	if sword_trail:
		sword_trail.emitting = false
	
	if sword and weapon_equipped == "sword":
		_animate_sword_return()
		returning = true
		
	if sword and weapon_equipped == "blade":
		var t = create_tween()
		t.set_parallel(true)

		t.tween_property(
			sword, "scale", base_sword_scale, 0.25
		)

		t.tween_property(
			sword, "rotation", base_sword_rotation, 0
		)

		t.tween_property(
			sword, "global_position", base_sword_position, 0.25
		)

		sword_trail.emitting = false
		
	
	if right_hand and right_hand2:
		var t = get_tree().create_timer(0.4)  # duration in seconds
		await t.timeout
		right_hand2.visible = false
		right_hand.visible = true

func _start_return_home():
	if not sword:
		return

	returning_home = true
	swing_active = false
	swing_finishing = false
	idle_swinging = false

	var t = create_tween()
	t.set_trans(Tween.TRANS_CUBIC)
	t.set_ease(Tween.EASE_OUT)

	# Always return to origin position
	t.tween_property(sword, "global_position", base_sword_position, 0.35)

	# Always return scale
	t.parallel().tween_property(sword, "scale", base_sword_scale, 0.25)

	# ✅ ONLY rotate if we're using the sword
	if weapon_equipped == "sword":
		t.parallel().tween_property(sword, "rotation", base_sword_rotation, 0.25)

	t.finished.connect(func():
		returning_home = false
	)

func _start_swing(dir: Vector2, cursor_pos: Vector2) -> void:
	if not sword:
		return
	
	idle_swinging = false
	returning_home = false
	swing_finishing = false
	swing_active = true
	idle_swinging = false
	swing_progress = 0.0
	swing_direction = dir

	var screen := get_viewport_rect().size
	var travel : int = max(screen.x, screen.y) * 1.4
	swing_length = travel

	# start OFFSCREEN opposite direction
	swing_start = cursor_pos - dir * travel * 0.5
	swing_end = cursor_pos + dir * travel

	sword.global_position = swing_start

	# rotate sword to slash direction
	sword.rotation = dir.angle() + PI/2.0

	sword_trail.emitting = true

	
func _animate_sword_return() -> void:
	if not sword:
		return
	
	returning = true

	# Kill old tween if exists
	if return_tween:
		return_tween.kill()
	
	return_tween = create_tween()
	return_tween.set_parallel(true)
	return_tween.set_trans(Tween.TRANS_CUBIC)
	return_tween.set_ease(Tween.EASE_OUT)
	
	var duration := 0.6
	var spin := deg_to_rad(360)

	# Calculate correction so we land perfectly aligned
	var diff := wrapf(base_sword_rotation - sword.rotation, -PI, PI)
	var target_rotation := sword.rotation + spin + diff

	# Rotation
	return_tween.tween_property(
		sword,
		"rotation",
		target_rotation,
		duration
	)

	# Position
	return_tween.tween_property(
		sword,
		"global_position",
		base_sword_position,
		duration
	)

	# ✅ Reset scale properly
	return_tween.tween_property(
		sword,
		"scale",
		base_sword_scale,
		duration
	)

	return_tween.finished.connect(func():
		sword.rotation = base_sword_rotation
		sword.scale = base_sword_scale   # hard reset safety
		returning = false
	)

func get_return_position() -> Vector2:
	var viewport_size = get_viewport_rect().size
	return Vector2(viewport_size.x * 0.5, viewport_size.y - 80)

# ================= CUT =================

func _cut_between(a: Vector2, b: Vector2) -> void:
	if gameOver:
		return

	var steps := int(a.distance_to(b) / min_point_distance)
	if steps < 1:
		steps = 1

	for i in range(steps + 1):
		var point := a.lerp(b, i / steps)
		
		# 1️⃣ Check physics objects (fruits)
		var point_query := PhysicsPointQueryParameters2D.new()
		point_query.position = point
		point_query.collide_with_bodies = true
		point_query.collide_with_areas = true
		
		var overlapping := space_state.intersect_point(point_query, 32)
		for result in overlapping:
			var collider: Node2D = result.collider
			if collider == null:
				continue
			if collider.has_method("cut") and not cut_this_swipe.has(collider):
				cut_this_swipe[collider] = true
				var dir := (b - a).normalized()
				collider.call_deferred("cut", dir, b)

		# 2️⃣ Check UI buttons
		_check_button_overlap(point)

# ================= TRAIL LIFE =================

func _process(delta):
	_remove_expired_points()
	
	if sword and weapon_equipped == "swing":
		_update_swing(delta)

	# existing fade logic
	if not pressed and slash_line.points.size() > 0:
		slash_line.modulate.a -= fade_speed
		if slash_line.modulate.a <= 0.0:
			slash_line.clear_points()
			point_times.clear()
			slash_line.modulate.a = 1.0
	match weapon_equipped:
		"blade":
			blade_equipped(delta)
		"sword":
			sword_equipped(delta)

func _update_swing(delta: float) -> void:
	if not sword or returning_home:
		return

	var now := Time.get_ticks_msec() / 1000.0

	# =====================================================
	# IDLE MODE (player holding but not moving)
	# Instead of wobble → perform REAL repeated slashes
	# =====================================================
	if pressed and now - last_drag_time > idle_trigger_delay:
		if not idle_swinging:
			_idle_begin_loop(target_sword_pos)

	if idle_swinging:
		swing_progress += delta * swing_speed

		var t := swing_progress
		if t >= 1.0:
			# restart from opposite side → continuous attack loop
			idle_loop_dir *= -1.0
			_idle_begin_loop(target_sword_pos)
			return

		t = ease(t, -2.0)
		sword.global_position = swing_start.lerp(swing_end, t)
		return

	# =====================================================
	# ACTIVE PLAYER SWING
	# =====================================================
	if not swing_active:
		return

	swing_progress += delta * swing_speed

	var t := swing_progress
	if t >= 1.0:
		swing_active = false

		# if mouse released earlier → now we can return home
		if swing_finishing:
			_start_return_home()
		return

	t = ease(t, -2.2)
	sword.global_position = swing_start.lerp(swing_end, t)

func _idle_begin_loop(center: Vector2):
	idle_swinging = true
	swing_active = false
	swing_finishing = false
	swing_progress = 0.0

	var screen := get_viewport_rect().size
	var travel :int = max(screen.x, screen.y) * 1.5

	# always horizontal idle attacks (feels intentional)
	var dir := Vector2(idle_loop_dir, 0)

	swing_start = center - dir * travel * 0.5
	swing_end   = center + dir * travel

	sword.global_position = swing_start
	sword.rotation = dir.angle() + PI/2.0
		
func sword_equipped(delta):
	if sword and pressed and not returning:
		# Smooth follow FIRST
		# Smooth move first
		var smoothed_pos = sword.global_position.lerp(
			target_sword_pos,
			sword_smooth_speed * delta
		)

		# Calculate direction sword is facing
		var direction = Vector2.UP.rotated(sword.rotation)

		# Offset backwards so TIP lands on cursor
		var corrected_position = smoothed_pos - direction * sword_tip_offset

		sword.global_position = corrected_position


		# Calculate movement AFTER smoothing
		var move_dir := target_sword_pos - sword.global_position
		var speed := move_dir.length()

		# Stretch effect (use float!)
		var stretch : float = clamp(speed / 30.0, 1.0, 1.4)
		sword.scale = Vector2(
			base_sword_scale.x,
			base_sword_scale.y * stretch
		)

		# Smooth rotation
		if speed > 1.0:
			var target_rot := move_dir.angle()
			sword.rotation = lerp_angle(
				sword.rotation,
				target_rot,
				sword_rotation_smooth * delta
			)

		# Keep trail attached
		if sword_trail:
			sword_trail.global_position = sword.global_position

func _remove_expired_points():
	var now := Time.get_ticks_msec() / 1000.0

	while point_times.size() > 0:
		if now - point_times[0] > point_lifetime:
			slash_line.remove_point(0)
			point_times.remove_at(0)
		else:
			break

func _trim_trail():
	while slash_line.points.size() > max_points:
		slash_line.remove_point(0)
