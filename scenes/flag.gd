extends Control

@export var languages := [
	{"name": "English", "locale": "en", "flag": preload("res://assets/English.jpg")},
	{"name": "Japanese", "locale": "ja", "flag": preload("res://assets/Japan.jpg")},
	{"name": "Spanish", "locale": "es", "flag": preload("res://assets/Spain.jpg")},
	{"name": "Arabic", "locale": "ara", "flag": preload("res://assets/Saudi.jpg")},
]

@onready var flag_area: Area2D = $FlagArea
@onready var flag_sprite: Sprite2D = $FlagArea/FlagSprite
@onready var language_label: Label = $Label
@onready var left_button: Button = $Button
@onready var right_button: Button = $Button2

var current_index: int = 0

func _ready() -> void:
	update_ui()
	left_button.pressed.connect(_on_left_pressed)
	right_button.pressed.connect(_on_right_pressed)
	
	if flag_area:
		flag_area.input_event.connect(_on_flag_input)
		flag_area.mouse_entered.connect(_on_flag_mouse_entered)
		flag_area.mouse_exited.connect(_on_flag_mouse_exited)

func _on_left_pressed() -> void:
	current_index = (current_index - 1 + languages.size()) % languages.size()
	update_ui()

func _on_right_pressed() -> void:
	current_index = (current_index + 1) % languages.size()
	update_ui()

func update_ui() -> void:
	var data = languages[current_index]
	flag_sprite.texture = data["flag"]
	language_label.text = data["name"]

func _on_flag_input(viewport, event, shape_idx) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_apply_selected_language()

func _on_flag_mouse_entered() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_flag_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)

func _apply_selected_language() -> void:
	var data = languages[current_index]
	var locale = data["locale"]

	# Save language choice globally (if using GameConfig)
	if Engine.has_singleton("GameConfig"):
		GameConfig.my_language = data["name"]

	# Set game locale in TranslationServer
	TranslationServer.set_locale(locale)
	print("Language selected: %s (%s)" % [data["name"], locale])

	# Optionally reload or return to menu
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")
