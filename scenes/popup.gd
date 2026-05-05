extends Control
#
signal language_changed(new_language: String)

@onready var selector_button := $Selector

@onready var vbox := $Selector/group1
#@onready var buttons := vbox.get_children()

# Map main button names to their optional nested boxes
var nested_boxes := {}  # empty dictionary

func _ready():
	#vbox.visible = false
#
	 #Assign nested boxes now that nodes exist
	#nested_boxes["Arabic"] = $VBoxContainer.get_node_or_null("ArabicBox")
	#nested_boxes["Japanese"] = $VBoxContainer.get_node_or_null("JapBox")
	#nested_boxes["Chinese"] = $VBoxContainer.get_node_or_null("ChineseBox")
	#nested_boxes["Korean"] = $VBoxContainer.get_node_or_null("KoreanBox")
	#nested_boxes["Zulu"] = $VBoxContainer.get_node_or_null("ZuluBox")
#
	## Hide all nested boxes initially
	#for box in nested_boxes.values():
		#if box:
			#box.visible = false
			#for btn in box.get_children():
				#btn.pressed.connect(Callable(self, "_on_nested_option_pressed").bind(box, btn.text))

	# Connect main buttons
	#for btn in vbox.get_children():
		## Skip nested boxes themselves
		#if btn in nested_boxes.values():
			#continue
		#btn.pressed.connect(Callable(self, "_on_main_button_pressed").bind(btn))

	# Toggle main dropdown
	selector_button.pressed.connect(_on_selector_pressed)

	# --- LOAD SAVED LANGUAGE ---
	var config := ConfigFile.new()
	if config.load("user://settings.cfg") == OK:
		var saved_lang = config.get_value("settings", "language", "English")
		_set_language(saved_lang)
	else:
		# No saved settings, use current default
		_set_language(GameConfig.en_ar_tr)
		
# Main button pressed
func _on_main_button_pressed(btn: Button) -> void:
	# If this button has a nested box
	if nested_boxes.has(btn.name):
		# Hide the main button and show only its nested box
		btn.visible = false
		_show_only_nested_box(nested_boxes[btn.name])
	else:
		_set_language(btn.text)
		_hide_all_nested_boxes()
		_restore_all_main_buttons()

# Nested box option pressed
func _on_nested_option_pressed(box: Control, option: String) -> void:
	# Hide all nested boxes
	_hide_all_nested_boxes()
	# Restore the main button associated with this box
	for name in nested_boxes.keys():
		if name:
			if nested_boxes[name] == box:
				var main_btn = vbox.get_node(name)
				if main_btn:
					main_btn.visible = true
				break
	_set_language(option)

# Show only this nested box, hide all others
func _show_only_nested_box(box_to_show: Control) -> void:
	for box in nested_boxes.values():
		if box:
			box.visible = box == box_to_show

# Hide all nested boxes
func _hide_all_nested_boxes() -> void:
	for box in nested_boxes.values():
		if box:
			box.visible = false

# Restore all main buttons (in case some were hidden)
func _restore_all_main_buttons() -> void:
	for name in nested_boxes.keys():
		var main_btn = vbox.get_node(name)
		if main_btn:
			main_btn.visible = true

func _set_language(lang: String) -> void:
	GameConfig.en_ar_tr = lang
	print("✅ Language set to:", lang)

	# --- SAVE LANGUAGE TO CONFIG ---
	var config := ConfigFile.new()
	# Load existing settings if they exist; ignore error if file does not exist
	config.load("user://settings.cfg") 

	# Set the language value
	config.set_value("settings", "language", lang)
	# Save the file (creates it if missing)
	var err = config.save("user://settings.cfg")
	if err != OK:
		push_error("Failed to save language settings: %d" % err)

	# --- UPDATE UI ---
	update_selector_text(lang)
 

	# Emit signal for other nodes to respond
	emit_signal("language_changed", lang)

func update_selector_text(lang: String) -> void:
	selector_button.text = "Language: " + lang.substr(0, 3)


func _on_selector_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/language_selector.tscn")

func _on_home_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")
