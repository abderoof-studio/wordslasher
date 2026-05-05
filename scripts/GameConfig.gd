# GameConfig.gd
# This script should be set as an Autoload (Singleton) in Project > Project Settings.
extends Node

## ------------------------------------------------------------------
## 						  VARIABLES
## ------------------------------------------------------------------

#region Variables

var home_language_selected: bool = true
# -- General Settings
var my_language: String = "English"
var en_ar_tr: String = "English"
var background_path: String = "res://assets/bg (3).png"
var color_theme: String = "#00b57c"
var slash_effect: String = "Shrink"
var training_mode: bool = false
var zen_mode: bool = false
var phrase_mode: bool = false
var random_start: bool = false
var normalize_flag: bool = true

# -- Audio Settings (in decibels)
var master_volume_db: float = 0.0
var music_volume_db: float = 0.0
var sfx_volume_db: float = 0.0
var splash_volume_db: float = 0.0

# -- Player Progress & Stats
var word_stats: Dictionary = {} # The only stats dictionary
var ginger_level: int = 1
var ginger_exp: int = 0
var exp_to_next_level: int = 100
var base_exp: int = 100
var exp_growth_factor: float = 1.5
var just_leveled_up: bool = false

# Add the new signal declaration here
signal level_up(level: int)
signal exp_changed

# ✅ ADD THIS LINE
var learn_mode: bool = true
var train_mode: String = "train"

#endregion

## ------------------------------------------------------------------
## 					  CORE & GAMEPLAY LOGIC
## ------------------------------------------------------------------

#region Core Logic

func _ready() -> void:
	print("GameConfig loading...")
	load_settings()

# In GameConfig.gd, replace your add_exp function with this one.

# In GameConfig.gd, add this new function.

func _process_level_changes() -> bool:
	"Handles both leveling up and de-leveling. Returns true if a level change occurred."
	var level_changed = false

	# --- LEVEL UP LOGIC ---
	# This 'while' loop handles gaining one or more levels.
	while ginger_exp >= exp_to_next_level:
		level_changed = true
		ginger_exp -= exp_to_next_level
		ginger_level += 1
		# Recalculate XP needed for the new, higher level.
		exp_to_next_level = int(round(base_exp * pow(exp_growth_factor, ginger_level - 1)))
	
	# --- DE-LEVELING LOGIC ---
	# This 'while' loop handles losing one or more levels.
	while ginger_exp < 0:
		# Can't de-level below Level 1.
		if ginger_level <= 1:
			ginger_exp = 0 # Reset XP to 0 if it goes negative at level 1.
			break

		level_changed = true
		ginger_level -= 1
		# Get the XP requirement for the level we are dropping down TO.
		var previous_level_xp_req = int(round(base_exp * pow(exp_growth_factor, ginger_level - 1)))
		# Add that requirement back to the negative XP.
		# e.g., -50 XP becomes -50 + 150 = 100 XP for the new, lower level.
		ginger_exp += previous_level_xp_req
		# Update the "exp_to_next_level" to match the new, lower level.
		exp_to_next_level = previous_level_xp_req
		
	return level_changed

func add_exp(amount: int) -> void:
	ginger_exp += amount
	
	# Call the new unified processor to handle all level changes.
	var did_level_change = _process_level_changes()
	
	if did_level_change:
		just_leveled_up = true
		emit_signal("level_up", ginger_level)
	
	# Save all changes and notify the UI to update.
	save_settings()
	emit_signal("exp_changed")
	
# The function now requires a 'category_name'
# This function no longer requires a 'category_name'.
func update_stats(word_name: String, language_name: String, is_hit: bool) -> void:
	# 1. Ensure the language dictionary exists
	if not word_stats.has(language_name):
		word_stats[language_name] = {}

	# 2. Ensure the word entry exists
	if not word_stats[language_name].has(word_name):
		word_stats[language_name][word_name] = {} # Create an empty dictionary first

	# Get a direct reference to the word's data
	var word_data: Dictionary = word_stats[language_name][word_name]

	# 3. DEFENSIVE CHECK: Ensure both keys exist, initializing them if not.
	# This is the key change that fixes the bug with old save files.
	if not word_data.has("hits"):
		word_data["hits"] = 0
	if not word_data.has("misses"):
		word_data["misses"] = 0

	# 4. Now, it's safe to increment the values
	if is_hit:
		word_data["hits"] += 1
	else:
		word_data["misses"] += 1
	
	save_settings()

	
#endregion

## ------------------------------------------------------------------
## 					  SAVE & LOAD SYSTEM
## ------------------------------------------------------------------

#region Save & Load

func save_settings() -> void:
	var config := ConfigFile.new()
	config.load("user://settings.cfg")

	# Save General Settings
	config.set_value("settings", "language", en_ar_tr)
	config.set_value("settings", "color_theme", color_theme)
	config.set_value("settings", "background", background_path)
	config.set_value("settings", "slash_effect", slash_effect)
	config.set_value("settings", "training_mode", training_mode)
	config.set_value("settings", "zen_mode", zen_mode)

	# Save Audio Settings
	config.set_value("audio", "master_volume_db", master_volume_db)
	config.set_value("audio", "music_volume_db", music_volume_db)
	config.set_value("audio", "sfx_volume_db", sfx_volume_db)
	config.set_value("audio", "splash_volume_db", splash_volume_db)

	# Save Player Progress & Stats
	config.set_value("progress", "ginger_level", ginger_level)
	config.set_value("progress", "ginger_exp", ginger_exp)
	config.set_value("player_stats", "word_stats", word_stats)

	var err: Error = config.save("user://settings.cfg")
	if err == OK:
		print("💾 All settings and progress saved.")
	else:
		print("🔥 Error saving settings: ", err)

func load_settings() -> void:
	var config := ConfigFile.new()
	if config.load("user://settings.cfg") != OK:
		print("⚠️ Settings file not found, using defaults.")
		apply_all_audio_settings()
		return

	# Load General Settings
	en_ar_tr = config.get_value("settings", "language", "English")
	color_theme = config.get_value("settings", "color_theme", "#00b57c")
	background_path = config.get_value("settings", "background", "res://assets/bg (3).png")
	slash_effect = config.get_value("settings", "slash_effect", "Shrink")
	training_mode = config.get_value("settings", "training_mode", false)
	zen_mode = config.get_value("settings", "zen_mode", false)

	# Load Audio Settings
	master_volume_db = config.get_value("audio", "master_volume_db", 0.0)
	music_volume_db = config.get_value("audio", "music_volume_db", 0.0)
	sfx_volume_db = config.get_value("audio", "sfx_volume_db", 0.0)
	splash_volume_db = config.get_value("audio", "splash_volume_db", 0.0)
	apply_all_audio_settings()

	# Load Player Progress & Stats
	ginger_level = config.get_value("progress", "ginger_level", 1)
	ginger_exp = config.get_value("progress", "ginger_exp", 0)
	var loaded_stats = config.get_value("player_stats", "word_stats", {})
	word_stats = loaded_stats if typeof(loaded_stats) == TYPE_DICTIONARY else {}

#endregion

## ------------------------------------------------------------------
## 						  HELPER FUNCTIONS
## ------------------------------------------------------------------

#region Helpers

func clear_word_stats() -> void:
	word_stats = {}
	save_settings()
	print("🗑️ Cleared all word stats.")

func get_exp_progress_percent() -> float:
	return float(ginger_exp) / float(exp_to_next_level) if exp_to_next_level > 0 else 0.0

func load_stats_for_language(language_name: String) -> Dictionary:
	if not word_stats.has(language_name):
		return {"total_hits": 0, "total_misses": 0, "overall_accuracy": 0.0, "word_details": {}}
	
	var lang_data: Dictionary = word_stats[language_name]
	var total_hits: int = 0
	var total_misses: int = 0
	var word_details: Dictionary = {}

	for word_name in lang_data:
		var stats: Dictionary = lang_data[word_name]
		var hits: int = stats.get("hits", 0)
		var misses: int = stats.get("misses", 0)
		total_hits += hits
		total_misses += misses
		
		var word_total: int = hits + misses
		var word_accuracy: float = 0.0
		if word_total > 0:
			word_accuracy = (float(hits) / word_total) * 100.0
		word_details[word_name] = {"hits": hits, "misses": misses, "accuracy": word_accuracy}
	
	var overall_total: int = total_hits + total_misses
	var overall_accuracy: float = 0.0
	if overall_total > 0:
		overall_accuracy = (float(total_hits) / overall_total) * 100.0
	
	return {
		"total_hits": total_hits, "total_misses": total_misses, 
		"overall_accuracy": overall_accuracy, "word_details": word_details
	}
	
func apply_all_audio_settings() -> void:
	set_bus_volume("Master", master_volume_db)
	set_bus_volume("Music", music_volume_db)
	set_bus_volume("SFX", sfx_volume_db)
	set_bus_volume("Splash", splash_volume_db)

func set_bus_volume(bus_name: String, volume_db: float) -> void:
	var bus_idx: int = AudioServer.get_bus_index(bus_name)
	if bus_idx != -1:
		AudioServer.set_bus_volume_db(bus_idx, volume_db)
	else:
		print("⚠️ Audio bus not found: ", bus_name)

func percentage_to_db(percentage: float) -> float:
	if percentage <= 0: return -80.0
	return linear_to_db(pow(percentage / 100.0, 2))

func db_to_percentage(db: float) -> float:
	if db <= -79.0: return 0.0
	return pow(db_to_linear(db), 0.5) * 100.0

#endregion
