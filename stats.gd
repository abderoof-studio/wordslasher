extends Control

@onready var language_selector := $"../LanguageSelector"
@onready var language_label := $Language_label
@onready var stats_list := $ScrollContainer/StatsList
@onready var words_template := $ScrollContainer/StatsList/Words

func _ready() -> void:
	# Connect to the language selector's signal.
	# This ensures the display updates when the language changes.
	if language_selector:
		language_selector.language_changed.connect(_on_language_changed)
	
	# Update the display for the currently selected language on load.
	update_display(GameConfig.en_ar_tr)

# This is the corrected function for displaying all word stats.
func update_display(lang: String) -> void:
	# Update the main language title label
	language_label.text = lang.capitalize()

	# Clear any old stat rows (except the template)
	for child in stats_list.get_children():
		if child != words_template:
			child.queue_free()
	words_template.visible = false

	# 1. Get the processed data from GameConfig using the helper function.
	var stats_summary = GameConfig.load_stats_for_language(lang)
	var word_details = stats_summary["word_details"]

	if word_details.is_empty():
		print("⚠️ No word stats to display for language:", lang)
		return

	# 2. Loop through each word and create a row for it.
	for word_name in word_details:
		var details = word_details[word_name]
		
		# Create a new row by duplicating the template
		var row = words_template.duplicate()
		row.visible = true
		
		# 3. Populate the new row with the specific word's stats.
		row.get_node("Word").text = word_name.capitalize()
		row.get_node("Hits").text = str(details.get("hits", 0))
		row.get_node("Miss").text = str(details.get("misses", 0))
		row.get_node("Percentage").text = "%.1f%%" % details.get("accuracy", 0.0)

		# Add the populated row to the list
		stats_list.add_child(row)

# This function runs when the language_changed signal is received.
func _on_language_changed(new_lang: String) -> void:
	print("🔄 Stats display received new language:", new_lang)
	update_display(new_lang)

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")
