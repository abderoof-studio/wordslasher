extends Node

var damage_flash_tween: Tween = null

# ===============================
# VISUAL FEEDBACK
# ===============================
func flash_red_screen(damage_flash: ColorRect) -> void:
	if not is_instance_valid(damage_flash):
		return

	# 🧹 Kill previous tween safely
	if damage_flash_tween and damage_flash_tween.is_running():
		damage_flash_tween.kill()

	# 🔴 Reset state
	damage_flash.visible = true
	damage_flash.modulate.a = 0.0

	damage_flash_tween = damage_flash.create_tween()
	damage_flash_tween.set_trans(Tween.TRANS_SINE)
	damage_flash_tween.set_ease(Tween.EASE_OUT)

	damage_flash_tween.tween_property(damage_flash, "modulate:a", 0.45, 0.08)
	damage_flash_tween.tween_interval(0.25)
	damage_flash_tween.tween_property(damage_flash, "modulate:a", 0.0, 0.3)

	damage_flash_tween.finished.connect(func():
		if is_instance_valid(damage_flash):
			damage_flash.visible = false
	)




# ===============================
# FAIL / WRONG SLICE RECOVERY
# ===============================
func handle_wrong_slice_recovery(
	fruits: Node,
	generator: Timer,
	generate_timeout: Callable,
	unlock_input: Callable
) -> void:
	# 🛑 Stop generator immediately
	if generator:
		generator.stop()

	# Short pause for feedback
	await get_tree().create_timer(0.4).timeout

	# 🧹 Clear all fruits
	clear_existing_fruits(fruits)

	# 🍎 Force respawn (CRITICAL)
	if generate_timeout.is_valid():
		generate_timeout.call()

	# Small grace period
	await get_tree().create_timer(0.3).timeout

	# 🔓 Unlock input (owned by game.gd)
	if unlock_input.is_valid():
		unlock_input.call()

	# ▶ Restart generator safely
	if generator:
		generator.start()


# ===============================
# UTILITIES
# ===============================
func clear_existing_fruits(fruits: Node) -> void:
	if not fruits:
		return

	for child in fruits.get_children():
		child.queue_free()

func dec_life(game, missed_texture, missed_fruit_name, extra_name, combo_label, target_word_name, loop_count, bomb_activates, damage_flash, fruits, missed_count, score):
	Ui.update_combo_ui(0, combo_label)

	if GameConfig.zen_mode:
		return

	var sliced_name = extra_name if extra_name != "" else missed_fruit_name
	var is_target = sliced_name == target_word_name
	var is_bomb = sliced_name == "Bomb"
	var is_wrong = not is_target and not is_bomb

	if loop_count <= 1:
		return
	elif loop_count <= 2 and !is_target:
		return
	elif loop_count <= bomb_activates and !(is_target or is_bomb):
		return
	elif loop_count <= 3 and !((is_target or is_bomb or is_wrong)):
		return

	if game.lives <= 0 or game.input_locked:
		return

	# ✅ modify the actual game variables
	game.lives -= 1
	game.input_locked = true

	Damage.flash_red_screen(damage_flash)
	Damage.handle_wrong_slice_recovery(
		fruits,
		game.get_node_or_null("Generator"),
		Callable(game, "_spawn_after_fail"),
		Callable(game, "_unlock_input")
	)

	if not is_bomb:
		var current_language = GameConfig.en_ar_tr
		GameConfig.update_stats(sliced_name, current_language, false)

	if missed_count < 3:
		var icon_path = "MissedFruits/Icon%d" % missed_count
		if game.has_node(icon_path):
			var icon_node = game.get_node(icon_path)

			if missed_texture:
				icon_node.texture = missed_texture
			elif is_wrong:
				var sliced_node = Helpers.find_sliced_fruit_node(sliced_name, fruits)
				if sliced_node and sliced_node.has_node("Sprite"):
					icon_node.texture = sliced_node.get_node("Sprite").texture
				else:
					icon_node.texture = load("res://assets/x.png")
			elif is_bomb:
				icon_node.texture = load("res://assets/icons/bomb_icon.png")
			else:
				icon_node.texture = load("res://assets/icons/missed_target_icon.png")

			icon_node.visible = true
			# Increment missed_count on game
			game.missed_count += 1

	if game.lives == 0:
		game.get_node("InputProcessor").gameOver = true
		GameConfig.add_exp(score)
		game.get_node("GameOverScreen").start()
	
	await get_tree().create_timer(2.0).timeout
	game.input_locked = false
