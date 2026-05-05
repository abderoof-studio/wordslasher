extends Node2D

@onready var fruits = get_node("Fruits")
@onready var background_sprite = $Background
@onready var myLang_label = $Languages/VBoxContainer/RichTextLabel
@onready var newLang_label = $Languages/VBoxContainer/RichTextLabel2
@onready var newSpeak_label = $Languages/VBoxContainer/RichTextLabel3
@onready var myLang2_label = $FruitNameLabel2 as Label
@onready var myscore_label = $Control/Label

@onready var damage_flash: ColorRect = $DamageFlash
@onready var Helper = preload("res://scripts/systems/helpers.gd")

@onready var sfx = $Spawn
# IMPORTANT: Ensure you have added an AudioStreamPlayer2D node named "MyLanguageSfx" to your scene.
@onready var my_lang_sfx = $my_language
@onready var audio_stitcher := AudioStitcher.new()
@onready var  tab_container = $TabContainer

const MAX_COMBO := 100
const COMBO_TIMEOUT := 2  # seconds

var combo_streak := 0
var last_combo_time := 0.0

var score = 0
var lives = 3
var target_word_name = ""
var target_word_no = 0
var missed_count = 0
var bomb_activates = 20
var shuffled_targets: Array = []
var phrase_fruits := []
var phrase_slice_index := -1
var phrase_slices := []
var phrase: bool = false
var learn_repeat_count: int = 0
var learn_mode_pos_index: int = 0
var learn_mode_positions: Array[Vector2] = []
var loop_count: int

var pos_train = 0
var timer := Timer.new()
var learn_cycle_count := 0

const BASE_GRAVITY_SCALE = 0
const GRAVITY_INCREMENT_PER_LOOP = 0.005
const MAX_GRAVITY_SCALE = 1

var input_locked := false
var spawn_locked := false

# Configurable variables at the top of your script
var spawn_effect: String = "pop_in"  # Options: "pop_in", "fade_in", "none"
var pop_duration: float = 1.0        # duration for pop/scale animation
var fade_duration: float = 0.5       # duration for fade-in
var start_scale: Vector2 = Vector2(0.1, 0.1)  # starting scale for pop

var cached_fruit_defs: Dictionary = {}
var combo_label = get_node_or_null("MissedFruits/Combo")

func _ready():
	background_sprite.texture = load(GameConfig.background_path)
	add_child(audio_stitcher)

	if GameConfig.learn_mode:
		get_node("Generator").stop()
		call_deferred("_on_Generator_timeout")
		
		# --- ADD THIS: automatic fruit timer in learn mode ---
		timer.wait_time = 8.0  # change to whatever interval you want
		timer.one_shot = false
		timer.autostart = true
		timer.timeout.connect(_on_Generator_timeout)
		add_child(timer)
		
	if not GameConfig.learn_mode:
		spawn_next_fruit_delayed()
	
	var size = get_viewport().get_visible_rect().size
	learn_mode_positions = [
		# --- Top row ---
		Vector2(size.x * 0.24, size.y * 0.22),
		Vector2(size.x * 0.55, size.y * 0.22),
		Vector2(size.x * 0.87, size.y * 0.22),

		# --- Middle row (NEW) ---
		Vector2(size.x * 0.24, size.y * 0.46),
		Vector2(size.x * 0.55, size.y * 0.46),
		Vector2(size.x * 0.87, size.y * 0.46),

		# --- Bottom row ---
		Vector2(size.x * 0.24, size.y * 0.70),
		Vector2(size.x * 0.55, size.y * 0.70),
		Vector2(size.x * 0.87, size.y * 0.70),
	]

func _on_Generator_timeout():
	if lives <= 0 or input_locked:
		return

	Damage.clear_existing_fruits(fruits)
	phrase_slices.clear()

	cached_fruit_defs = load_fruit_scenes()

	if GameConfig.learn_mode:
		_generate_learn_mode_randoms(cached_fruit_defs, target_word_name)
	else:
		generate_random_fruits(cached_fruit_defs)

	generate_target_fruit(cached_fruit_defs)
	loop_count += 1


func _generate_learn_mode_randoms(
	fruit_defs: Dictionary,
	exclude_target
) -> void:

	if learn_cycle_count < 1:
		return

	var random_count := learn_cycle_count
	var allowed_targets := _get_allowed_targets(fruit_defs)

	# ✅ Remove target for THIS spawn only
	allowed_targets.erase(exclude_target)

	if allowed_targets.is_empty():
		return

	allowed_targets.shuffle()

	var spawn_count: int = min(random_count, allowed_targets.size())

	for i in range(spawn_count):
		var random_name = allowed_targets[i]
		var pos := Vector2(
			randf_range(300, 980),
			randf_range(600, 900)
		)
		_spawn_fruit(fruit_defs, random_name, pos)

func generate_random_fruits(fruit_defs: Dictionary) -> void:
	if fruit_defs.is_empty():
		return

	var item_names = fruit_defs.keys()
	var allowed_targets = item_names.duplicate()
	allowed_targets.erase("Bomb")
	var loop_tier = loop_count / 10
	var max_items = clamp(3 + int(loop_tier), 3, 10)
	var item_count = randi() % max_items + 1
	var max_bombs = loop_count / 5
	var bomb_count = randi() % (max_bombs + 1) if loop_count >= 1 else 0

	if not allowed_targets.is_empty():
		for i in range(item_count):
			var random_name = allowed_targets[randi() % allowed_targets.size()]
			var entry = fruit_defs.get(random_name, null)
			
			if entry and entry.has("scene"):
				# The previous code here caused sound to be interrupted.
				# We will no longer play sounds for random fruits.
				var fruit_scene = entry["scene"]
				var obj = fruit_scene.instantiate()
				var new_gravity = BASE_GRAVITY_SCALE + (loop_count * GRAVITY_INCREMENT_PER_LOOP)
				if obj is RigidBody2D:
					obj.gravity_scale = clampf(new_gravity, BASE_GRAVITY_SCALE, MAX_GRAVITY_SCALE)
				if "fruit_name" in obj:
					obj.fruit_name = random_name
				if obj.has_signal("score"):
					obj.score.connect(Callable(self, "inc_score"))

				if loop_count >= 31 and random_name != target_word_name:
					if obj.has_signal("life"):
						var missed_texture = obj.get_node("Sprite0").texture if obj.has_node("Sprite0") else null
						obj.life.connect(Callable(self, "dec_life").bind(missed_texture, random_name))

				if obj.has_method("generate"):
					obj.generate(Vector2(randf_range(800, 1080), 1000))
				else:
					obj.position = Vector2(randf_range(800, 1080), 1000)

				fruits.add_child(obj)

	if fruit_defs.has("Bomb") and bomb_count > 0:
		for i in range(bomb_count):
			var bomb_entry = fruit_defs.get("Bomb", null)
			if bomb_entry and bomb_entry.has("scene"):
				var bomb_scene = bomb_entry["scene"]
				var obj = bomb_scene.instantiate()
				var new_gravity = BASE_GRAVITY_SCALE + (loop_count * GRAVITY_INCREMENT_PER_LOOP)
				if obj is RigidBody2D:
					obj.gravity_scale = clampf(new_gravity, BASE_GRAVITY_SCALE, MAX_GRAVITY_SCALE)
		
				if loop_count >= bomb_activates:
					var sprite_node = obj.get_node("Sprite") if obj.has_node("Sprite") else null
					var bomb_texture = sprite_node.texture if sprite_node else null
					obj.set_safe_mode(false)
					obj.life.connect(Callable(self, "dec_life").bind(bomb_texture, "Bomb"))

				if obj.has_method("generate"):
					obj.generate(Vector2(randf_range(800, 1080), 1000))
				else:
					obj.position = Vector2(randf_range(800, 1080), 1000)

				fruits.add_child(obj)

func _disconnect_phrase_signals() -> void:
	for i in range(phrase_fruits.size()):
		var fruit = phrase_fruits[i]
		if fruit and fruit.has_signal("score"):
			var callable = Callable(self, "_on_phrase_fruit_sliced").bind(i)
			if fruit.score.is_connected(callable):
				fruit.score.disconnect(callable)
				
func _get_allowed_targets(fruit_defs: Dictionary) -> Array:
	var fruit_names = fruit_defs.keys()
	var allowed = fruit_names.duplicate()
	allowed.erase("Bomb")
	return allowed

func _shuffle_targets_once(allowed_targets: Array) -> void:
	if shuffled_targets.is_empty():
		shuffled_targets = allowed_targets.duplicate()
		if GameConfig.random_start:
			shuffled_targets.shuffle()


func load_fruit_scenes() -> Dictionary:
	var helper = Helper.new()
	var fruit_defs: Dictionary = {}

	for key in PreLoad.game_scenes.keys():
		var entry: Dictionary = PreLoad.game_scenes[key] as Dictionary  # ensure entry is Dictionary
		if not entry.has("langs"):
			continue

		var langs: Dictionary = {}
		var langs_variant: Variant = entry["langs"]
		
		match typeof(langs_variant):
			TYPE_DICTIONARY:
				langs = langs_variant
			TYPE_ARRAY:
				for i in range(helper.LANGUAGES.size()):
					if i < langs_variant.size():
						langs[helper.LANGUAGES[i]["key"]] = langs_variant[i]

		var scene: PackedScene = entry.get("scene")
		var sound_data = entry.get("sound")  # Could be Array or Dictionary

		# Primary language chunks (safe default [])
		var primary_lang_key: String = helper._lang_to_key(GameConfig.en_ar_tr)
		var primary_chunks: Array = langs.get(primary_lang_key, []) as Array

		# Secondary language chunks (if exists)
		var secondary_chunks: Array = []
		if helper.SECONDARY_MAPPING.has(GameConfig.en_ar_tr):
			var secondary_name: String = helper.SECONDARY_MAPPING[GameConfig.en_ar_tr]
			var secondary_key: String = helper._lang_to_key(secondary_name)
			secondary_chunks = langs.get(secondary_key, []) as Array

		# Add to fruit definitions
		var primary_full_word: String = "".join(primary_chunks)
		var secondary_full_word: String = "".join(secondary_chunks)

		fruit_defs[primary_full_word] = {
			"scene": scene,
			"primary_chunks": primary_chunks,
			"secondary_chunks": secondary_chunks,
			"primary_full_word": primary_full_word,
			"secondary_full_word": secondary_full_word,
			"sound": sound_data
		}

	# Bomb stays separate
	fruit_defs["Bomb"] = {
		"scene": preload("res://scenes/Bomb.tscn"),
		"primary_chunks": ["Bomb"],
		"secondary_chunks": [],
		"primary_full_word": "Bomb",
		"secondary_full_word": "",
		"sound": []
	}

	return fruit_defs


func generate_target_fruit(fruit_defs: Dictionary) -> void:
	var allowed_targets = _get_allowed_targets(fruit_defs)
	var helper = Helper.new()
	if allowed_targets.is_empty():
		var label1 := get_node_or_null("WordNameLabel")
		var label2 := get_node_or_null("WordNameLabel2")
		helper._update_target_label([], false, [], label1, label2)
		return

	_shuffle_targets_once(allowed_targets)

	if phrase and allowed_targets.size() >= 2:
		_generate_phrase_targets(fruit_defs, allowed_targets)
	else:
		_generate_single_target(fruit_defs, allowed_targets)

func _generate_phrase_targets(fruit_defs: Dictionary, allowed_targets: Array) -> void:
	var index1 = target_word_no % shuffled_targets.size()
	var index2 = (index1 + 1) % shuffled_targets.size()
	var name1 = shuffled_targets[index1]
	var name2 = shuffled_targets[index2]
	var obj1 = _spawn_fruit(fruit_defs, name1, Vector2(randf_range(300, 700), 800))
	var obj2 = _spawn_fruit(fruit_defs, name2, Vector2(randf_range(720, 980), 800))
	var helper = Helper.new()

	_disconnect_phrase_signals()

	if obj1 and obj1.has_signal("score"):
		obj1.score.connect(func(sliced_name): _on_phrase_fruit_sliced(0, sliced_name))
	if obj2 and obj2.has_signal("score"):
		obj2.score.connect(func(sliced_name): _on_phrase_fruit_sliced(1, sliced_name))

	phrase_fruits = [obj1, obj2]
	phrase_slice_index = -1
	phrase_slices.clear()
	target_word_name = name1 + " " + name2
	var primary_chunks_to_display = fruit_defs[name1].primary_chunks + fruit_defs[name2].primary_chunks
	var secondary_chunks_to_display = fruit_defs[name1].secondary_chunks + fruit_defs[name2].secondary_chunks
	
	var label1 := get_node_or_null("WordNameLabel")
	var label2 := get_node_or_null("WordNameLabel2")
	Ui._update_target_label(primary_chunks_to_display, true, secondary_chunks_to_display, label1, label2, learn_mode_positions, pos_train)
	
	target_word_no += 2

func _generate_single_target(fruit_defs: Dictionary, allowed_targets: Array) -> void:
	var target_name: String
	var helper = Helper.new()
	
	if GameConfig.training_mode and learn_repeat_count == 0 and target_word_no > 0:
		target_name = shuffled_targets[(target_word_no - 1) % shuffled_targets.size()]
		learn_repeat_count += 1
	else:
		var prev_index: int = target_word_no
		target_name = shuffled_targets[target_word_no % shuffled_targets.size()]
		learn_repeat_count = 0
		target_word_no += 1

		# ✅ LEARN MODE CYCLE INCREMENT (THIS WAS MISSING)
		if GameConfig.learn_mode and target_word_no % shuffled_targets.size() == 0:
			learn_cycle_count += 1
	
	var obj = _spawn_fruit(fruit_defs, target_name, Vector2(randf_range(300, 980), 800))
	if obj and obj.has_signal("score"):
		obj.score.connect(Callable(self, "inc_score"))

	target_word_name = target_name
	var primary_chunks_to_display: Array = []
	var secondary_chunks_to_display: Array = []

	if fruit_defs.has(target_name):
		primary_chunks_to_display = fruit_defs[target_name].get("primary_chunks", [])
		secondary_chunks_to_display = fruit_defs[target_name].get("secondary_chunks", [])
	
	var label1 := get_node_or_null("WordNameLabel")
	var label2 := get_node_or_null("WordNameLabel2")
	Ui._update_target_label(primary_chunks_to_display, true, secondary_chunks_to_display, label1, label2, learn_mode_positions, pos_train)


func _spawn_fruit(fruit_defs: Dictionary, spawn_name: String, spawn_position: Vector2) -> Node:
	var entry = fruit_defs.get(spawn_name)
	if not entry or not entry.has("scene"):
		return null

	var scene: PackedScene = entry["scene"]

	# Instantiate fruit
	var fruit = scene.instantiate()
	var final_spawn_pos = spawn_position

	# Learn mode positions
	if GameConfig.learn_mode and not learn_mode_positions.is_empty():
		final_spawn_pos = learn_mode_positions[learn_mode_pos_index]
		learn_mode_pos_index = (learn_mode_pos_index + 1) % learn_mode_positions.size()
	

	# Assign fruit name
	if "fruit_name" in fruit:
		fruit.fruit_name = entry.get("primary_full_word", spawn_name)

	# Set initial position
	if fruit.has_method("generate"):
		fruit.generate(final_spawn_pos)
	else:
		fruit.position = final_spawn_pos

	# Add to scene **before starting tween**
	fruits.add_child(fruit)

	# --- SPAWN EFFECT ---
	if GameConfig.learn_mode:
		match spawn_effect:
			"pop_in":
				# Ensure starting state: very small
				fruit.scale = start_scale   # e.g., Vector2(0.1, 0.1)

				# Create tween AFTER fruit is in the scene
				var tween = fruit.create_tween()

				# Tween scale from start_scale → normal size (Vector2(1, 1))
				tween.tween_property(fruit, "scale", Vector2(2, 2), pop_duration).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

				tween.play()

			"fade_in":
				fruit.modulate.a = 0.0
				var tween = fruit.create_tween()
				tween.tween_property(fruit, "modulate:a", 1.0, fade_duration).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN)
				tween.play()

			"none":
				fruit.scale = Vector2(1, 1)
				fruit.modulate.a = 1.0

	# Connect life signal if exists
	if fruit.has_signal("life"):
		fruit.life.connect(Callable(self, "dec_life"))

	$GPUParticles2D.global_position = fruit.global_position; $GPUParticles2D.emitting = true
	
	return fruit


func _on_phrase_fruit_sliced(index: int, sliced_name: String):
	var fruit = phrase_fruits[index]
	if not fruit or not ("fruit_name" in fruit):
		return

	# Normalize names for comparison
	sliced_name = sliced_name.strip_edges().capitalize()
	var target_parts = []
	for part in target_word_name.split(" "):
		target_parts.append(part.strip_edges().capitalize())

	if sliced_name in target_parts and not phrase_slices.has(sliced_name):
		# ✅ Correct slice
		phrase_slices.append(sliced_name)

		if phrase_slice_index == -1:
			phrase_slice_index = index
			if fruit.has_method("set_freeze_word"):
				fruit.set_freeze_word(true)
			elif "freeze_word" in fruit:
				fruit.freeze_word = true
		elif phrase_slice_index != index:
			if fruit.has_method("set_freeze_word"):
				fruit.set_freeze_word(true)
			elif "freeze_word" in fruit:
				fruit.freeze_word = true
			
			# Align fruits side by side
			var first_pos = phrase_fruits[phrase_slice_index].global_position
			phrase_fruits[index].global_position = first_pos + Vector2(100, 0)

		# ✅ Completed the phrase
		if phrase_slices.size() == target_parts.size():
			#inc_score(target_word_name, str(first_pos + Vector2(100, 0)))

			# Reset phrase state
			for f in phrase_fruits:
				if f.has_method("set_freeze_word"):
					f.set_freeze_word(false)
				elif "freeze_word" in f:
					f.freeze_word = false
			phrase_slices.clear()
			phrase_slice_index = -1

	else:
		# ❌ Wrong slice → reset combo
		Ui.update_combo_ui(0, combo_label)

		# Find the sliced fruit node safely
		var sliced_node = Helpers.find_sliced_fruit_node(sliced_name, fruits)
		var sliced_texture = null
		if sliced_node and sliced_node.has_node("Sprite0"):
			sliced_texture = sliced_node.get_node("Sprite0").texture

		# Call dec_life with texture and name
		Damage.dec_life(self, sliced_texture, sliced_name, "", combo_label, target_word_name, loop_count, bomb_activates, damage_flash, fruits, missed_count, score)


func inc_score(sliced_name: String, slice_pos: Vector2):
	if lives == 0:
		return
	
	# 🎆 SLICE PARTICLES AT FRUIT POSITION
	$GPUParticles2D.global_position = slice_pos
	$GPUParticles2D.restart()
	$GPUParticles2D.emitting = true

	var clean_sliced_name = sliced_name.strip_edges().capitalize()
	var clean_target_name = target_word_name.strip_edges().capitalize()

	if clean_sliced_name == clean_target_name:
		_try_increment_combo()

		score += 1 * combo_streak
		myscore_label.text = str(score)
		
		var label : Label = $Score_gui
		Ui.show_score_ui(slice_pos, combo_streak,label)
		
		if not GameConfig.learn_mode:
			
			var current_language: String = GameConfig.en_ar_tr
			GameConfig.update_stats(target_word_name, current_language, true)
		
		# --- Reset the timer properly ---
		if timer:
			timer.stop()
			timer.start()

		# Spawn next fruit instantly after slicing the correct one
		if GameConfig.learn_mode:
			# Let the timer handle spawning, just reset it
			await get_tree().create_timer(0.3).timeout
			_on_Generator_timeout()
			Helpers._reset_learn_timer()
		else:
			# Arcade / non-learn mode still spawns immediately
			spawn_next_fruit_delayed()
		
	else:
		combo_streak = 0
		var sliced_node = Helpers.find_sliced_fruit_node(sliced_name, fruits)
		var sliced_texture = null
		if sliced_node and sliced_node.has_node("Sprite0"):
			sliced_texture = sliced_node.get_node("Sprite0").texture
			
		Damage.dec_life(self, sliced_texture, sliced_name, "", combo_label, target_word_name, loop_count, bomb_activates, damage_flash, fruits, missed_count, score)

func _try_increment_combo():
	var now := Time.get_ticks_msec() / 1000.0

	# Combo expired → reset
	if now - last_combo_time > COMBO_TIMEOUT:
		combo_streak = 0

	combo_streak = min(combo_streak + 1, MAX_COMBO)
	last_combo_time = now

	Ui.update_combo_ui(combo_streak, combo_label)


func spawn_next_fruit_delayed(delay := 0.5) -> void:
	if spawn_locked:
		return

	spawn_locked = true

	# 🔒 STOP generator while we manually control spawn
	var gen := get_node_or_null("Generator")
	if gen and gen is Timer:
		gen.stop()

	await get_tree().create_timer(delay).timeout

	if lives <= 0:
		return

	# Manual spawn
	_on_Generator_timeout()

	# 🔁 Restart generator AFTER spawn
	if gen and gen is Timer:
		gen.start()

	spawn_locked = false

func _spawn_after_fail() -> void:
	_on_Generator_timeout()

func _unlock_input() -> void:
	input_locked = false

func _on_Menu_pressed():
	tab_container.visible = true
	$Menu.visible = false

func _on_button_pressed() -> void:
	tab_container.visible = false
	
	GameConfig.save_settings()
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")

func _on_resume_pressed() -> void:
	tab_container.visible = false
	GameConfig.save_settings()
	$Menu.visible = true
