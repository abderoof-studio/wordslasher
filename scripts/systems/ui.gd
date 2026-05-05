extends Node

@onready var Helper = preload("res://scripts/systems/helpers.gd")

func show_score_ui(slice_pos: Vector2, combo_streak, label: Label) -> void:
	label.visible = true
	label.text = "+" + str(combo_streak)

	# ---------- COMBO STEP SYSTEM ----------
	var raw_combo : int = combo_streak
	var step_start := 0
	var step_size := 3
	var step_max := 30

	var stepped_combo := step_start
	if raw_combo >= step_start:
		stepped_combo = step_start + int((raw_combo - step_start) / step_size) * step_size
		stepped_combo = min(stepped_combo, step_max)

	# ---------- POSITION ----------
	label.global_position = slice_pos

	# ---------- VISUAL TIERS ----------
	var base_scale := Vector2.ONE
	var pop_scale := Vector2(1.15, 1.15)
	var color := Color.WHITE
	var shake_strength := 0.0

	if stepped_combo >= 15:
		color = Color(0.919, 0.054, 0.319, 1.0)      # ORANGE (reward tier)
		shake_strength = 6.0
	if stepped_combo >= 12:
		color = Color(0.846, 0.072, 0.076, 1.0)      # ORANGE (reward tier)
		shake_strength = 5.0
	elif stepped_combo >= 9:
		color = Color(0.918, 0.325, 0.0, 1.0)      # ORANGE (reward tier)
		shake_strength = 4.0
	elif stepped_combo >= 6:
		color = Color(1.0, 0.85, 0.2)      # GOLD / YELLOW
	elif stepped_combo >= 3:
		color = Color(0.3, 0.8, 1.0)       # CYAN / LIGHT BLUE
	else:
		color = Color.WHITE

	label.modulate = color
	label.modulate.a = 1.0
	label.scale = base_scale

	# ---------- TWEEN ----------
	var tween := label.create_tween()

	# Pop (2 sizes only)
	tween.tween_property(
		label,
		"scale",
		pop_scale,
		0.12
	).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

	tween.tween_property(
		label,
		"scale",
		base_scale,
		0.10
	)

	# Float up
	tween.parallel().tween_property(
		label,
		"position:y",
		label.position.y - 45,
		0.6
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

	# Fade out
	tween.parallel().tween_property(
		label,
		"modulate:a",
		0.0,
		0.6
	)

	# ---------- SHAKE (only meaningful tiers) ----------
	if shake_strength > 0.0:
		_apply_shake(label, shake_strength, 0.22)

	tween.finished.connect(func():
		label.visible = false
	)

	
func _apply_shake(node: Control, strength: float, duration: float):
	var tween := node.create_tween()
	var original_pos := node.position
	var steps := 2

	for i in range(steps):
		var offset := Vector2(
			randf_range(-strength, strength),
			randf_range(-strength, strength)
		)
		tween.tween_property(
			node,
			"position",
			original_pos + offset,
			duration / steps
		)

	tween.tween_property(node, "position", original_pos, 0.05)

func update_combo_ui(combo_streak, combo_label):
	if combo_label and combo_label is Label:
		if combo_streak > 1:
			combo_label.text = "Combo x" + str(combo_streak)
			combo_label.visible = true
		else:
			combo_label.visible = false
			


func _update_target_label(primary_chunks: Array, update_visible: bool, secondary_chunks: Array, label1, label2, learn_mode_positions, pos_train) -> void:
	# A single guard clause to handle cases where labels are not found.
	
	if GameConfig.train_mode not in ["train", "read"]:
		return

	_update_wordname_labels(primary_chunks, secondary_chunks, update_visible, label1, label2, learn_mode_positions, pos_train)

func _update_wordname_labels(primary_chunks: Array, secondary_chunks: Array, update_visible: bool, label1, label2, learn_mode_positions, pos_train) -> void:
	var helper = Helper.new()

	if not label1:
		push_warning("WordNameLabel missing")
		return

	label1.visible = update_visible
	label1.bbcode_enabled = true
	label1.text = helper._colorize_text(primary_chunks)

	if GameConfig.learn_mode and learn_mode_positions.size() > 0:
		label1.global_position = learn_mode_positions[pos_train] + Vector2(-380, 0)

	if secondary_chunks.is_empty():
		return

	if not label2:
		push_warning("WordNameLabel2 missing")
		return

	label2.visible = update_visible
	label2.bbcode_enabled = true
	label2.text = helper._colorize_text(secondary_chunks)

	if GameConfig.learn_mode and learn_mode_positions.size() > 0:
		label2.global_position = learn_mode_positions[pos_train] + Vector2(-360, -20)
		pos_train = (pos_train + 1) % learn_mode_positions.size()
