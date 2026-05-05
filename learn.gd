# learn.gd
extends Node2D

# NOTE: It's recommended to rename your "Fruits" node in the editor to "ItemsContainer" for clarity.
@onready var items_container = get_node("Fruits") 
@onready var background_sprite = $Background

@onready var myLang_label = $Languages/VBoxContainer/RichTextLabel
@onready var newLang_label = $Languages/VBoxContainer/RichTextLabel2
@onready var newSpeak_label = $Languages/VBoxContainer/RichTextLabel3

@onready var placeholder: Sprite2D = $Languages/image_placeholder

@onready var fruit_label = $FruitNameLabel
@onready var sfx = $Spawn
@onready var slice_sfx = $Spawn2

# IMPORTANT: Ensure you have added an AudioStreamPlayer2D node named "MyLangSfx" to your scene.
@onready var my_lang_sfx = $my_language

var combo_streak: int = 0
var max_combo: int = 0
var score: int = 0
var lives: int = 3
var target_word_name: String = ""
var target_word_no: int = 0
var missed_count: int = 0
var loop_count: int = 0

var shuffled_targets: Array = []
var letter_colors: Array = ['#00e1ff', '#00ff7e', '#00e1ff', '#00ff7e']

# --- Initialization ---
func _ready():
	get_node("Generator").wait_time = 6.0
	_generate_next_item()

# --- Main Game Loop ---
func _generate_next_item():
	if lives <= 0:
		return

	clear_existing_items()
	var item_defs = load_item_definitions()
	generate_floating_image(item_defs)

	loop_count += 1
	get_node("Generator").start()

func _on_Generator_timeout():
	print("⏰ Timeout: Item not sliced. Moving to the next one.")
	_generate_next_item()

# --- Item Spawning and Handling ---
func generate_floating_image(item_defs: Dictionary) -> void:
	var allowed_targets: Array = _get_allowed_targets(item_defs)
	if allowed_targets.is_empty():
		_update_target_label([], false, [])
		return

	_shuffle_targets_once(allowed_targets)

	# Always cycle through the entire list of shuffled items.
	target_word_name = shuffled_targets[target_word_no % shuffled_targets.size()]
	target_word_no += 1
	
	var item_node: Node = _spawn_target_item(item_defs, target_word_name)

	if item_node and item_node.has_signal("score"):
		item_node.score.connect(func(sliced_name: String):
			_on_target_sliced(item_node, sliced_name)
		)
		
	if item_node and item_node.has_signal("life"):
		item_node.life.connect(dec_life)

	var primary_chunks: Array = item_defs.get(target_word_name, {}).get("primary_chunks", [])
	var secondary_chunks: Array = item_defs.get(target_word_name, {}).get("secondary_chunks", [])
	_update_target_label(primary_chunks, true, secondary_chunks)

var _spawn_at_placeholder: bool = true
var _update_first_set: bool = false 

func _spawn_target_item(item_defs: Dictionary, item_name: String) -> Node:
	print("--- Spawning item: '", item_name, "' ---")

	if not item_defs.has(item_name):
		return null

	var entry: Dictionary = item_defs[item_name]
	var scene: PackedScene = entry.get("scene")
	if scene == null:
		return null
	
	# --- DUAL-SOUND LOGIC ---
	var all_sound_paths: Array = entry.get("sound_paths", [])
	if not all_sound_paths.is_empty():
		# 1. Play the primary (en_ar_tr) sound immediately
		var primary_sound_index = _get_language_index(GameConfig.en_ar_tr)
		if primary_sound_index < all_sound_paths.size():
			var primary_sound_path = all_sound_paths[primary_sound_index]
			if not primary_sound_path.is_empty():
				var loaded_sound = load(primary_sound_path)
				if loaded_sound is AudioStream:
					sfx.stream = loaded_sound
					sfx.play()
					print("Playing primary sound: ", primary_sound_path)

		# 2. Schedule the secondary (my_language) sound to play after a delay
		if GameConfig.my_language != "" and GameConfig.my_language != GameConfig.en_ar_tr:
			var my_lang_index = _get_language_index(GameConfig.my_language)
			if my_lang_index < all_sound_paths.size():
				var my_lang_sound_path = all_sound_paths[my_lang_index]
				if not my_lang_sound_path.is_empty():
					# Create a timer to play the sound after a delay
					var timer = Timer.new()
					timer.wait_time = 2.0
					timer.one_shot = true
					# Connect the timeout signal to a lambda function that plays the sound
					timer.timeout.connect(func():
						var sound = load(my_lang_sound_path)
						if sound is AudioStream:
							my_lang_sfx.stream = sound
							my_lang_sfx.play()
							print("Playing my_language sound after delay: ", my_lang_sound_path)
					)
					add_child(timer) # Add timer to the scene tree to make it run
					timer.start()

	# --- INSTANTIATE AND CONFIGURE ITEM ---
	var item_instance: Node = scene.instantiate()
	
	if "fruit_name" in item_instance:
		item_instance.fruit_name = entry.get("primary", item_name)
	
	item_instance.scale = Vector2(3, 3)
	
	# --- TOGGLE THE FLAG FOR THE NEXT UI UPDATE ---
	# We simply flip the switch. _update_target_label will use this new state.
	_update_first_set = not _update_first_set
	
	# --- ALTERNATE SPAWN LOCATION (Unchanged) ---
	var spawn_position: Vector2
	if _spawn_at_placeholder:
		spawn_position = placeholder.global_position
	else:
		spawn_position = placeholder.global_position + Vector2(200, 0)
			
	item_instance.global_position = spawn_position
	_spawn_at_placeholder = not _spawn_at_placeholder
	
	# --- RESUME ORIGINAL LOGIC ---
	if item_instance.has_method("freeze"):
		item_instance.freeze()

	if "is_training_mode" in item_instance:
		item_instance.is_training_mode = true

	items_container.add_child(item_instance)
	return item_instance

func clear_existing_items():
	for child in items_container.get_children():
		child.queue_free()

# --- Data Loading ---
func load_item_definitions() -> Dictionary:
	var item_defs: Dictionary = {}

	for key in PreLoad.game_scenes:
		var entry = PreLoad.game_scenes[key]
		if typeof(entry) != TYPE_DICTIONARY or not entry.has("langs"):
			continue

		var langs: Array = entry["langs"]
		var scene: PackedScene = entry.get("scene")
		# MODIFIED: Keep the full array of sound paths
		var sound_paths: Array = entry.get("sound", [])

		var index: int = _get_language_index(GameConfig.en_ar_tr)
		var second_index: int = -1
		match GameConfig.en_ar_tr:
			"Arabic": second_index = 2
			"Transliteration": second_index = 1
			"Japanese": second_index = 4
			"Hiragana": second_index = 3

		var display_chunks: Array = langs[index] if index < langs.size() else langs[0]
		var display_name: String = "".join(display_chunks)
		
		var secondary_chunks: Array = []
		if second_index != -1 and second_index < langs.size():
			secondary_chunks = langs[second_index]
		var secondary_name: String = "".join(secondary_chunks)

		item_defs[display_name] = {
			"scene": scene,
			"primary_chunks": display_chunks,
			"secondary_chunks": secondary_chunks,
			"primary": display_name,
			"secondary": secondary_name,
			"sound_paths": sound_paths # MODIFIED: Store the whole array
		}

	item_defs["Bomb"] = {
		"scene": preload("res://scenes/Bomb.tscn"), 
		"primary": "Bomb", 
		"secondary": "", 
		"sound_paths": [] # Added for consistency
	}
	return item_defs

# --- Player Actions & Scoring ---
func _on_target_sliced(item: Node, sliced_name: String):
	get_node("Generator").stop()
	
	if slice_sfx:
		slice_sfx.play()

	if sliced_name.strip_edges().capitalize() == target_word_name.strip_edges().capitalize():
		inc_score(sliced_name)
	else:
		reset_combo()

	if item and item.has_method("unfreeze"):
		item.unfreeze()
		
	await get_tree().create_timer(2.0).timeout
	_generate_next_item()

func inc_score(sliced_item_name: String):
	if lives == 0: return
	score += 1
	combo_streak += 1
	max_combo = max(max_combo, combo_streak)
	get_node("Control/Label").text = str(score)
	_ensure_item_stat_exists(sliced_item_name)
	update_combo_ui()

func dec_life(missed_texture, missed_item_name: String, extra_name: String = ""):
	if GameConfig.zen_mode:
		_generate_next_item()
		return

	var current_item_name = extra_name if extra_name != "" else missed_item_name
	var is_target = current_item_name == target_word_name
	var is_bomb = current_item_name == "Bomb"
	
	var apply_penalty = true
	if loop_count <= 1: apply_penalty = false
	elif loop_count <= 20 and not is_target: apply_penalty = false

	if apply_penalty:
		lives -= 1
		_ensure_item_stat_exists(current_item_name)

		if missed_count < 3:
			var icon_node = get_node_or_null("MissedFruits/Icon" + str(missed_count))
			if icon_node:
				if missed_texture:
					icon_node.texture = missed_texture
				elif is_bomb:
					icon_node.texture = load("res://assets/icons/bomb_icon.png")
				else:
					icon_node.texture = load("res://assets/icons/missed_target_icon.png")
				icon_node.visible = true
				missed_count += 1
		
		print("💔 Missed item: ", current_item_name, " | Lives left: ", lives)

	if lives <= 0:
		get_node("InputProcessor").gameOver = true
		get_node("GameOverScreen").start()
	else:
		_generate_next_item()

func reset_combo():
	combo_streak = 0
	update_combo_ui()

# --- UI and Helper Functions ---
func _update_target_label(primary_chunks: Array, update_visible: bool, secondary_chunks: Array) -> void:
	# --- Prepare all the text content first ---
	var display_text_primary = _colorize_text(primary_chunks)
	var display_text_secondary = _colorize_text(secondary_chunks)
	var my_lang_display_text = ""
	if GameConfig.my_language != "" and GameConfig.my_language != GameConfig.en_ar_tr:
		my_lang_display_text = _get_my_language_translation("".join(primary_chunks))

	# --- Decide which set of labels to show ---
	if _update_first_set:
		# SHOW and UPDATE the first set of labels		
		myLang_label.text = my_lang_display_text
		newLang_label.bbcode_enabled = true
		newLang_label.text = display_text_primary
		newSpeak_label.bbcode_enabled = true
		newSpeak_label.text = display_text_secondary
		
		# HIDE the second set to prevent issues

	else:
		# SHOW and UPDATE the second set of labels
		myLang_label.text = my_lang_display_text
		newLang_label.bbcode_enabled = true
		newLang_label.text = display_text_primary
		newSpeak_label.bbcode_enabled = true
		newSpeak_label.text = display_text_secondary

func _colorize_text(chunks: Array) -> String:
	var result: String = ""
	for i in range(chunks.size()):
		result += "[color=" + letter_colors[i % letter_colors.size()] + "]" + chunks[i] + "[/color]"
	return result

func _ensure_item_stat_exists(item_name: String) -> void:
	if not GameConfig.word_stats.has(item_name):
		GameConfig.word_stats[item_name] = {"hit": 0, "miss": 0}

func _get_allowed_targets(item_defs: Dictionary) -> Array:
	var item_names = item_defs.keys()
	item_names.erase("Bomb")
	return item_names

func _shuffle_targets_once(allowed_targets: Array):
	if shuffled_targets.is_empty():
		shuffled_targets = allowed_targets.duplicate()
		if GameConfig.random_start:
			shuffled_targets.shuffle()

func update_combo_ui():
	var combo_label = get_node_or_null("MissedFruits/Combo")
	if combo_label is Label:
		combo_label.visible = combo_streak > 1
		if combo_label.visible:
			combo_label.text = "Combo x%d" % combo_streak

func find_item_node(item_name: String) -> Node:
	for child in items_container.get_children():
		if "fruit_name" in child and child.fruit_name == item_name:
			return child
	return null

# NEW HELPER FUNCTION: To get the correct index for a given language name.
func _get_language_index(lang_name: String) -> int:
	match lang_name:
		"English": return 0
		"Arabic": return 1
		"Transliteration": return 2
		"Japanese": return 3
		"Hiragana": return 4
		"Spanish": return 5
	return 0 # Default to English if not found

func _get_my_language_translation(target_word: String) -> String:
	for key in PreLoad.game_scenes.keys():
		var entry = PreLoad.game_scenes[key]
		if entry.has("langs"):
			var langs: Array = entry["langs"]
			for lang_chunks in langs:
				if "".join(lang_chunks) == target_word:
					# Use the new helper function here as well
					var lang_index := _get_language_index(GameConfig.my_language)
					if lang_index < langs.size():
						return "".join(langs[lang_index])
	return ""

func _on_Menu_pressed():
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")
