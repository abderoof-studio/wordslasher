extends Control

# ===============================
# NODES
# ===============================
@onready var search_bar: LineEdit = $SearchBar
@onready var button_list: VBoxContainer = $"Button List"    # VBox containing rows
@onready var row_template: FlowContainer = $"Button List/FlowContainer"

@onready var left_button : Button = $LeftButton
@onready var right_button : Button = $RightButton
@onready var lesson_no : Label = $Label
@onready var fade_overlay: ColorRect = $"../Background2/ColorRect"
@onready var zen_button : Button = %zen_mode
@onready var background_sprite = %Background2

var backgrounds := [
	preload("res://assets/bg.png"),
	preload("res://assets/bg (1).png"),
	preload("res://assets/bg (2).png"),
	preload("res://assets/bg (3).png"),
	preload("res://assets/bg (5).png"),
]

# ===============================
# DATA
# ===============================
var categories: Array = []
var all_sets: Array = []          # all combinations of sets
var visible_start_index := 0      # which page we are on
const BUTTONS_PER_PAGE := 3       # 3 buttons per page
var current_bg_index := 0

# ===============================
# READY
# ===============================
func _ready():
	GameConfig.en_ar_tr = "Arabic"
	search_bar.text_changed.connect(_on_search_text_changed)

	_load_categories()
	_build_all_sets()
	_generate_page()

# ===============================
# LOAD DATA
# ===============================
func _load_categories():
	categories = PreLoad.LOADERS.keys()
	categories.sort()

# ===============================
# BUILD ALL SETS
# ===============================
func _build_all_sets():
	all_sets.clear()
	for c in categories:
		all_sets.append([c])

	for i in range(categories.size()):
		for j in range(i + 1, categories.size()):
			all_sets.append([categories[i], categories[j]])

	for i in range(categories.size()):
		for j in range(i + 1, categories.size()):
			for k in range(j + 1, categories.size()):
				all_sets.append([categories[i], categories[j], categories[k]])

# ===============================
# GENERATE BUTTONS FOR CURRENT PAGE
# ===============================
func _generate_page():
	if row_template == null:
		push_error("row_template missing!")
		return
	
	# Get the FlowContainer inside row_template
	if row_template == null:
		push_error("FlowContainer missing inside row_template!")
		return
	
	# Remove old buttons
	for child in row_template.get_children():
		child.queue_free()
	
	var start := visible_start_index
	var end : int = min(start + BUTTONS_PER_PAGE, all_sets.size())

	for i in range(start, end):
		var sets = all_sets[i]
		var btn = Button.new()
		btn.text = _label_from_set(sets)
		btn.name = "btn_" + _key_from_set(sets)
		btn.focus_mode = Control.FOCUS_NONE
		btn.pressed.connect(_on_button_pressed.bind(sets))
		row_template.add_child(btn)  # ✅ add to FlowContainer, not row_template

	# Update arrows
	left_button.disabled = visible_start_index <= 0
	right_button.disabled = visible_start_index + BUTTONS_PER_PAGE >= all_sets.size()

# ===============================
# LEFT / RIGHT BUTTONS
# ===============================
func _on_left_button_pressed():
	visible_start_index = max(0, visible_start_index - BUTTONS_PER_PAGE)
	_generate_page()
	set_lesson_number(visible_start_index)
	

func _on_right_button_pressed():
	visible_start_index = min(all_sets.size() - BUTTONS_PER_PAGE, visible_start_index + BUTTONS_PER_PAGE)
	_generate_page()
	set_lesson_number(visible_start_index)

func set_lesson_number(i: int):
	if lesson_no:  # check it's not null
		lesson_no.text = "Lesson: " + str(i/3)
	else:
		push_error("LessonNo Label node not found!")

# ===============================
# BUTTON INTERACTION
# ===============================
func _on_button_pressed(sets: Array):
	GameConfig.random_start = false

	if sets.size() == 1:
		PreLoad.game_scenes = PreLoad.load_single(sets[0])
	else:
		PreLoad.load_sets(sets)
	start_game()


func start_game():
	var scene := "res://scenes/Game.tscn"
	if GameConfig.training_mode:
		scene = "res://scenes/Learn.tscn"
	get_tree().change_scene_to_file(scene)


# ===============================
# SEARCH BAR FILTER
# ===============================
func _on_search_text_changed(text: String):
	var query := text.to_lower()
	
	# Filter all sets to only matching
	var filtered_sets := []
	for s in all_sets:
		var label = _label_from_set(s).to_lower()
		if query == "" or label.find(query) != -1:
			filtered_sets.append(s)
	
	# Reset index
	visible_start_index = 0
	all_sets = filtered_sets
	_generate_page()


# ===============================
# HELPERS
# ===============================
func _label_from_set(sets: Array) -> String:
	var parts := []
	for s in sets:
		parts.append(s.capitalize())
	return " + ".join(parts)

func _key_from_set(sets: Array) -> String:
	return "_".join(sets)


# ===============================
# BACK BUTTON
# ===============================
func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")


func _on_zen_mode_pressed() -> void:
	if GameConfig.zen_mode:
		zen_button.text = "Zen"
	else:
		zen_button.text = "Normal"
