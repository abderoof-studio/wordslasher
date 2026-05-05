extends Node2D

@onready var fruits = get_node("Fruits")
@onready var background_sprite = $Background
@onready var myLang_label = $Languages/VBoxContainer/RichTextLabel
@onready var newLang_label = $Languages/VBoxContainer/RichTextLabel2
@onready var newSpeak_label = $Languages/VBoxContainer/RichTextLabel3
@onready var myLang2_label = $FruitNameLabel2 as Label

@onready var speaker1: Sprite2D = $SpeakerIcon
@onready var speaker2: Sprite2D = $SpeakerIcon2

@onready var sfx = $Spawn
# IMPORTANT: Ensure you have added an AudioStreamPlayer2D node named "MyLanguageSfx" to your scene.
@onready var my_lang_sfx = $my_language
@onready var audio_stitcher := AudioStitcher.new()

@onready var  tab_container = $TabContainer
@onready var damage_flash: ColorRect = $Background/DamageFlash

@onready var spawn_particles: GPUParticles2D = $Background/GreenParticles
@onready var circle_particles: GPUParticles2D = $Background/CircleParticles
@onready var triangle_particles: GPUParticles2D = $Background/triangle_particles

var combo_streak: int = 0
var max_combo: int = 0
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
const MAX_GRAVITY_SCALE = 2.5

var spawn_locked := false
var input_locked := false

var combo_label = get_node_or_null("MissedFruits/Combo")
var target_fruit_node: Node = null  # ← tracks the actual fruit in write mode

var spawn_effect: String = "pop_in"  # Options: "pop_in", "fade_in", "none"
var pop_duration: float = 1.0        # duration for pop/scale animation
var fade_duration: float = 0.5       # duration for fade-in
var start_scale: Vector2 = Vector2(0.1, 0.1)  # starting scale for pop

var letter_colors: Array = [
	'#00e1ff',
	'#00ff7e',
	'#00e1ff',
	'#00ff7e',
]

func _ready():
	background_sprite.texture = load(GameConfig.background_path)
	add_child(audio_stitcher)
	$swayPlay.play("sway")
	GameConfig.en_ar_tr = "Arabic"

	if GameConfig.learn_mode:
		get_node("Generator").stop()
		call_deferred("_on_Generator_timeout")
		
		# --- ADD THIS: automatic fruit timer in learn mode ---
		timer.wait_time = 4.0  # change to whatever interval you want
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
		Vector2(size.x * 0.50, size.y * 0.22),
		Vector2(size.x * 0.87, size.y * 0.22),

		# --- Middle row (NEW) ---
		Vector2(size.x * 0.24, size.y * 0.46),
		Vector2(size.x * 0.50, size.y * 0.46),
		Vector2(size.x * 0.87, size.y * 0.46),

		# --- Bottom row ---
		Vector2(size.x * 0.24, size.y * 0.70),
		Vector2(size.x * 0.50, size.y * 0.70),
		Vector2(size.x * 0.87, size.y * 0.70),
	]
	
func clear_existing_fruits():
	for child in fruits.get_children():
		child.queue_free()

func _on_Generator_timeout():
	if lives <= 0:
		return

	clear_existing_fruits()
	phrase_slices.clear()
	var fruit_defs = load_fruit_scenes()
	
	if not GameConfig.learn_mode:
		generate_random_fruits(fruit_defs)
	else:
		_generate_learn_mode_randoms(fruit_defs, target_word_name)

	generate_target_fruit(fruit_defs)

	if GameConfig.learn_mode:
		get_node("Generator").stop()

	loop_count += 1

func _unfreeze_all_fruits() -> void:
	#print("Unfreeze called, fruit count:", fruits.get_child_count())
	for child in fruits.get_children():
		if child.has_method("unfreeze"):
			#print("→ unfreezing", child.name)
			child.unfreeze()

func _generate_learn_mode_randoms(
	fruit_defs: Dictionary,
	exclude_target
) -> void:

	if learn_cycle_count < 1:
		return

	_unfreeze_all_fruits()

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

		# ✅ CAPTURE THE FRUIT
		var fruit := _spawn_fruit(fruit_defs, random_name, pos)
		if fruit == null:
			continue

		# ✍️ ATTACH RANDOM WORD
		if  GameConfig.train_mode == "write":
			if fruit.has_method("attach_word"):
				var def = fruit_defs.get(random_name)
				if def:
					var chunks: Array = def.get("primary_chunks", [])
					fruit.attach_word(chunks, fruit.letter_colors)

			# 👻 HIDE FRUIT SPRITES (THIS FRUIT ONLY)
			if fruit.has_node("Sprite0"):
				fruit.get_node("Sprite0").visible = false
			if fruit.has_node("Sprite1"):
				fruit.get_node("Sprite1").visible = false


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
					# Correct: use the fruit node itself when the signal fires
					obj.score.connect(func(sliced_name, fruit_obj=obj):
						inc_score(sliced_name, fruit_obj.global_position))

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

func spawn_write_word(primary_chunks: Array, secondary_chunks: Array = []):
	# Load word scene
	var word_scene: PackedScene = preload("res://scenes/word.tscn")
	var word_obj = word_scene.instantiate()

	# Spawn in the middle (same place labels were)
	var center := get_viewport().get_visible_rect().size / 2
	word_obj.global_position = center

	# Setup text + colors
	word_obj.setup(primary_chunks, letter_colors)

	# Optional: store full word for slice comparison
	word_obj.word = "".join(primary_chunks)

	# Add to same container as fruits
	fruits.add_child(word_obj)

func _spawn_fruit(fruit_defs: Dictionary, spawn_name: String, spawn_position: Vector2) -> Node:
	var entry = fruit_defs.get(spawn_name)
	if not entry or not entry.has("scene"):
		return null

	var scene: PackedScene = entry["scene"]
	var sound_data = entry.get("sound") # ← NOT TYPED

	# 🔊 AUDIO (Dictionary-based)
	if GameConfig.train_mode in ["train", "sound"] and sound_data is Dictionary:
		speaker1.visible = true
		var primary_lang_key := Helpers._lang_to_key(GameConfig.en_ar_tr)
		if sound_data.has(primary_lang_key):
			_start_audio_async(sound_data[primary_lang_key])

		if GameConfig.my_language != "" and GameConfig.my_language != GameConfig.en_ar_tr:
			var second_lang_key := Helpers._lang_to_key(GameConfig.my_language)
			if sound_data.has(second_lang_key):
				var timer := Timer.new()
				timer.wait_time = 2.0
				timer.one_shot = true
				timer.timeout.connect(func():
					audio_stitcher.play_phonemes(sound_data[second_lang_key])
				)
				add_child(timer)
				timer.start()

	elif sound_data is Array:
		var index := Helpers._get_sound_index(GameConfig.en_ar_tr)
		if index < sound_data.size():
			var sound = load(sound_data[index])
			if sound is AudioStream:
				sfx.stream = sound
				sfx.play()

	var fruit = scene.instantiate()
	var final_spawn_pos = spawn_position

	if GameConfig.train_mode == "write":
		fruit.gravity_scale = 0.25
		fruit.linear_damp = 0.6
		fruit.angular_velocity = 0
		fruit.lock_rotation = true

	var anim_player := fruit.find_child("AnimationPlayer", true, false)
	if anim_player and anim_player.has_animation("idle"):
		anim_player.play("idle")

	if GameConfig.learn_mode and not learn_mode_positions.is_empty():
		final_spawn_pos = learn_mode_positions[learn_mode_pos_index]
		learn_mode_pos_index = (learn_mode_pos_index + 1) % learn_mode_positions.size()

	if "fruit_name" in fruit:
		fruit.fruit_name = entry.get("primary_full_word", spawn_name)

	if fruit.has_method("generate"):
		fruit.generate(final_spawn_pos)
	else:
		fruit.position = final_spawn_pos

	# --- SPAWN EFFECT ---
	if GameConfig.learn_mode:
		match spawn_effect:
			"pop_in":
				# Ensure starting state: very small
				fruit.scale = start_scale   # e.g., Vector2(0.1, 0.1)

				# Create tween AFTER fruit is in the scene
				var tween = fruit.create_tween()

				# Tween scale from start_scale → normal size (Vector2(1, 1))
				tween.tween_property(fruit, "scale", Vector2(1, 1), pop_duration).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)

				tween.play()

			"fade_in":
				fruit.modulate.a = 0.0
				var tween = fruit.create_tween()
				tween.tween_property(fruit, "modulate:a", 1.0, fade_duration).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN)
				tween.play()

			"none":
				fruit.scale = Vector2(1, 1)
				fruit.modulate.a = 1.0

	if fruit.has_signal("life"):
		fruit.life.connect(Callable(self, "dec_life"))

	fruits.add_child(fruit)
	fruit._change_sprite_color()
	
	if learn_cycle_count > 1:
		_unfreeze_all_fruits()
	return fruit

func _start_audio_async(phonemes: Array) -> void:
	speaker1.visible = false
	speaker2.visible = true

	audio_stitcher.play_phonemes(phonemes)

	# Create a one-shot timer
	var t = Timer.new()
	t.one_shot = true
	t.wait_time = 1.0  # how long you want to wait
	add_child(t)
	t.start()

	# Await the timer's timeout signal
	await t.timeout

	speaker1.visible = true
	speaker2.visible = false

	# Clean up the timer
	t.queue_free()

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

func _disconnect_phrase_signals() -> void:
	for i in range(phrase_fruits.size()):
		var fruit = phrase_fruits[i]
		if fruit and fruit.has_signal("score"):
			var callable = Callable(self, "_on_phrase_fruit_sliced").bind(i)
			if fruit.score.is_connected(callable):
				fruit.score.disconnect(callable)

func load_fruit_scenes() -> Dictionary:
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
				for i in range(Helpers.LANGUAGES.size()):
					if i < langs_variant.size():
						langs[Helpers.LANGUAGES[i]["key"]] = langs_variant[i]

		var scene: PackedScene = entry.get("scene")
		var sound_data = entry.get("sound")  # Could be Array or Dictionary

		# Primary language chunks (safe default [])
		var primary_lang_key: String = Helpers._lang_to_key(GameConfig.en_ar_tr)
		var primary_chunks: Array = langs.get(primary_lang_key, []) as Array

		# Secondary language chunks (if exists)
		var secondary_chunks: Array = []
		if Helpers.SECONDARY_MAPPING.has(GameConfig.en_ar_tr):
			var secondary_name: String = Helpers.SECONDARY_MAPPING[GameConfig.en_ar_tr]
			var secondary_key: String = Helpers._lang_to_key(secondary_name)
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
	if allowed_targets.is_empty():
		_update_target_label([], false, [])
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
	_update_target_label(primary_chunks_to_display, true, secondary_chunks_to_display)
	target_word_no += 2

func _generate_single_target(fruit_defs: Dictionary, allowed_targets: Array) -> void:
	var target_name: String
	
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
		obj.score.connect(func(sliced_name):inc_score(sliced_name, obj.global_position))

	target_word_name = target_name
	var primary_chunks_to_display: Array = []
	var secondary_chunks_to_display: Array = []

	if fruit_defs.has(target_name):
		primary_chunks_to_display = fruit_defs[target_name].get("primary_chunks", [])
		secondary_chunks_to_display = fruit_defs[target_name].get("secondary_chunks", [])
	
	if GameConfig.train_mode == "write":
		var fruit = _spawn_fruit(
			fruit_defs,
			target_name,
			learn_mode_positions[learn_mode_pos_index]
		)
		
		if fruit and fruit.has_method("attach_word"):
			fruit.attach_word(primary_chunks_to_display, letter_colors)
			target_fruit_node = fruit
			
		learn_mode_pos_index = (learn_mode_pos_index + 1) % learn_mode_positions.size()
		return
		
	_update_target_label(primary_chunks_to_display, true, secondary_chunks_to_display)

func get_write_spawn_position() -> Vector2:
	return get_viewport().get_visible_rect().size / 2

func _update_target_label(primary_chunks: Array, update_visible: bool, secondary_chunks: Array) -> void:
	# A single guard clause to handle cases where labels are not found.
	if GameConfig.train_mode in ["train", "read"]:
		if not is_instance_valid(newLang_label) or not is_instance_valid(newSpeak_label) or not is_instance_valid(myLang_label) or not is_instance_valid(myLang2_label):
			var fallback_label = get_node_or_null("WordNameLabel")
			if fallback_label:
				fallback_label.visible = update_visible
				if fallback_label is RichTextLabel:
					fallback_label.bbcode_enabled = true
					fallback_label.text = _colorize_text(primary_chunks)
				else:
					fallback_label.text = "".join(primary_chunks)
			if secondary_chunks:
				var fallback_label2 = get_node_or_null("WordNameLabel2")
				if fallback_label2:
					fallback_label2.visible = update_visible
					if fallback_label2 is RichTextLabel:
						fallback_label2.bbcode_enabled = true
						fallback_label2.text = _colorize_text(secondary_chunks)
					else:
						fallback_label2.text = "".join(secondary_chunks)
				return
				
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

func _colorize_text(chunks: Array) -> String:
	var result = ""
	for i in range(chunks.size()):
		var chunk = chunks[i]
		var color = letter_colors[i % letter_colors.size()]
		result += "[color=" + color + "]" + chunk + "[/color]"
	return result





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
			inc_score(target_word_name, fruit.global_position)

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

func inc_score(sliced_name: String, slice_pos: Vector2 = Vector2.ZERO):
	if lives == 0:
		return
	
	if slice_pos != Vector2.ZERO:
		triangle_particles.global_position = slice_pos
		triangle_particles.restart()
		triangle_particles.emitting = true
		
		spawn_particles.global_position = slice_pos
		spawn_particles.restart()
		spawn_particles.emitting = true
		
		circle_particles.global_position = slice_pos
		circle_particles.restart()
		circle_particles.emitting = true
		
		
	
	var clean_sliced_name = sliced_name.strip_edges().capitalize()
	var clean_target_name = target_word_name.strip_edges().capitalize()
	
	var sliced_node = Helpers.find_sliced_fruit_node(sliced_name, fruits)

	if clean_sliced_name == clean_target_name or sliced_node == target_fruit_node:
		score += 1
		combo_streak += 1
		if combo_streak > max_combo:
			max_combo = combo_streak
		
		get_node("Control/Label").text = str(score)
		Ui.update_combo_ui(combo_streak, combo_label)

		if not GameConfig.learn_mode:
			var current_language: String = GameConfig.en_ar_tr
			GameConfig.update_stats(target_word_name, current_language, true)
		
		# --- Reset the timer properly ---
		if timer:
			timer.stop()
			timer.wait_time = 4.0  # optional if you want to ensure 4 sec
			timer.start()

		# Spawn next fruit instantly after slicing the correct one
		spawn_next_fruit_delayed()
		
	else:
		var sliced_texture = null
		if sliced_node and sliced_node.has_node("Sprite0"):
			sliced_texture = sliced_node.get_node("Sprite0").texture
			
		Damage.dec_life(self, sliced_texture, sliced_name, "", combo_label, target_word_name, loop_count, bomb_activates, damage_flash, fruits, missed_count, score)
			
func _on_Menu_pressed():
	tab_container.visible = true
	$resume.visible = true
	$home.visible = true
	$Menu.visible = false

func _on_button_pressed() -> void:
	tab_container.visible = false
	$resume.visible = false
	$home.visible = false
	
	GameConfig.save_settings()
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")

func _on_resume_pressed() -> void:
	tab_container.visible = false
	$resume.visible = false
	$home.visible = false
	
	$Menu.visible = true
	GameConfig.save_settings()

func _on_home_pressed() -> void:
	tab_container.visible = false
	$home.visible = false
	
	GameConfig.save_settings()
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")
