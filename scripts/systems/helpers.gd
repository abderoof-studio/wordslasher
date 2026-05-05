extends Node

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
const COMBO_TIMEOUT := 1.5  # seconds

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

const BASE_GRAVITY_SCALE = 0.35
const GRAVITY_INCREMENT_PER_LOOP = 0.005
const MAX_GRAVITY_SCALE = 2.5

var input_locked := false
var spawn_locked := false

# Configurable variables at the top of your script
var spawn_effect: String = "pop_in"  # Options: "pop_in", "fade_in", "none"
var pop_duration: float = 1.0        # duration for pop/scale animation
var fade_duration: float = 0.5       # duration for fade-in
var start_scale: Vector2 = Vector2(0.1, 0.1)  # starting scale for pop

var cached_fruit_defs: Dictionary = {}

# Language definitions (ordered!)
const LANGUAGES = [
	{"name": "English", "key": "en"},
	{"name": "Afrikaans", "key": "af"},
	{"name": "Arabic", "key": "ar"},
	{"name": "Transliteration", "key": "tr"}, # shares key with Arabic
	{"name": "Mandarin", "key": "ma"},
	{"name": "汉字(Hanzi)", "key": "ch"},
	{"name": "French", "key": "fr"},
	{"name": "German", "key": "ge"},
	{"name": "Hindi", "key": "hi"},
	{"name": "Italian", "key": "it"},
	{"name": "Japanese", "key": "jp"},
	{"name": "Hiragana", "key": "hir"}, # shares key with Japanese
	{"name": "Korean", "key": "ko"},
	{"name": "Portuguese", "key": "po"},
	{"name": "Spanish", "key": "es"},
	{"name": "Xhosa", "key": "xh"},
	{"name": "Zulu", "key": "zu"}
]

# Define this once, outside the function
const SECONDARY_MAPPING = {
	"Arabic": "Transliteration",
	"Transliteration": "Arabic",
	"Mandarin":"汉字(Hanzi)",
	"汉字(Hanzi)": "Mandarin",
	"Japanese": "Hiragana",
	"Hiragana": "Japanese"
}

var letter_colors: Array = [
	'#00e1ff',
	'#00ff7e',
	'#00e1ff',
	'#00ff7e',
]

# --- Helper: language name -> index
func _get_language_index(lang_name: String) -> int:
	for i in range(LANGUAGES.size()):
		if LANGUAGES[i]["name"] == lang_name:
			return i
	return 0

# --- Helper: language name -> sound key
func _lang_to_key(lang_name: String) -> String:
	for lang in LANGUAGES:
		if lang["name"] == lang_name:
			return lang["key"]
	return "en"

# --- Helper: language name -> sound index (for array-based sounds)
func _get_sound_index(lang_name: String) -> int:
	return _get_language_index(lang_name) if _get_language_index(lang_name) < 16 else 0

func _colorize_text(chunks: Array) -> String:
	var result = ""
	for i in range(chunks.size()):
		var chunk = chunks[i]
		var color = letter_colors[i % letter_colors.size()]
		result += "[color=" + color + "]" + chunk + "[/color]"
	return result

func find_sliced_fruit_node(sliced_name: String, fruits) -> Node:
	for child in fruits.get_children():
		if "fruit_name" in child and child.fruit_name == sliced_name:
			return child
	
	return null
	
func _reset_learn_timer():
	if not GameConfig.learn_mode:
		return

	if timer:
		timer.stop()
		timer.start() # uses existing wait_time (8s)
