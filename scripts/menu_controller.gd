# Attach this script to the root node of your settings menu scene.
extends Control

# Get references to sliders AND their labels
@onready var general_sound_slider = %General_HScrollBar
@onready var general_label = %General_HScrollBar.get_node("Scroll_Label")

@onready var music_sound_slider = %Music_HScrollBar
@onready var music_label = %Music_HScrollBar.get_node("Scroll_Label")

@onready var sfx_sound_slider = %SFX_HScrollBar
@onready var sfx_label = %SFX_HScrollBar.get_node("Scroll_Label")

@onready var splash_sound_slider = %Splash_HScrollBar
@onready var splash_label = %Splash_HScrollBar.get_node("Scroll_Label")

@onready var  res_opButton = %Resolution_Optionbutton
var full_screen: bool = true

@onready var all_sprites := get_tree().get_nodes_in_group("colorable_sprites")
@onready var color_blind_shader := preload("res://assets/color_blind_shader.gdshader")


func _ready():
	GameConfig.load_settings()
	# GameConfig loads settings automatically when the game starts.
	# No need to call GameConfig.load_settings() here.

	# --- 1. Initialize Sliders AND Labels ---
	# Set the sliders' initial positions from the loaded config.
	general_sound_slider.value = GameConfig.db_to_percentage(GameConfig.master_volume_db)
	music_sound_slider.value = GameConfig.db_to_percentage(GameConfig.music_volume_db)
	sfx_sound_slider.value = GameConfig.db_to_percentage(GameConfig.sfx_volume_db)
	splash_sound_slider.value = GameConfig.db_to_percentage(GameConfig.splash_volume_db)

	# FIX: Manually update the label text on load.
	general_label.text = str(roundi(general_sound_slider.value)) + "%"
	music_label.text = str(roundi(music_sound_slider.value)) + "%"
	sfx_label.text = str(roundi(sfx_sound_slider.value)) + "%"
	splash_label.text = str(roundi(splash_sound_slider.value)) + "%"

	# --- 2. Connect Signals ---
	general_sound_slider.value_changed.connect(_on_volume_changed.bind("Master"))
	music_sound_slider.value_changed.connect(_on_volume_changed.bind("Music"))
	sfx_sound_slider.value_changed.connect(_on_volume_changed.bind("SFX"))
	splash_sound_slider.value_changed.connect(_on_volume_changed.bind("Splash"))

	# FIX: Connect the save button's 'pressed' signal to the save function.
	# Ensure you have a Button node named %SaveButton in your scene.
	# If not, you can connect it via the editor's Node->Signals panel.
	if has_node("%SaveButton"):
		%SaveButton.pressed.connect(_on_save_button_pressed)
	else:
		print("⚠️ SaveButton not found. Settings will not be saved.")


func _on_volume_changed(value: float, bus_name: String):
	# This function was already correct.
	var volume_db: float = GameConfig.percentage_to_db(value)

	match bus_name:
		"Master": GameConfig.master_volume_db = volume_db
		"Music": GameConfig.music_volume_db = volume_db
		"SFX": GameConfig.sfx_volume_db = volume_db
		"Splash": GameConfig.splash_volume_db = volume_db

	GameConfig.set_bus_volume(bus_name, volume_db)


func _on_save_button_pressed():
	GameConfig.save_settings()
	print("💾 Settings have been saved by button press.")
	# You could add code here to close the settings menu.


func _on_resolution_optionbutton_item_selected(index: int) -> void:
	var text = res_opButton.get_item_text(index)  # e.g. "1920x1080"
	
	# Split text into width and height
	var parts = text.split("x")
	if parts.size() != 2:
		print("Invalid resolution format:", text)
		return
	
	var new_size = Vector2i(parts[0].to_int(), parts[1].to_int())
	
	if full_screen:
		# Switch to windowed first to allow resize
		DisplayServer.window_set_mode(DisplayServer.WindowMode.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_size(new_size)
		DisplayServer.window_set_mode(DisplayServer.WindowMode.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WindowMode.WINDOW_MODE_WINDOWED)
		DisplayServer.window_set_size(new_size)
	
	# Optional: center window
	var screen_size = DisplayServer.screen_get_size()
	var pos = (screen_size - new_size) / 2
	DisplayServer.window_set_position(pos)
	
	print("Resolution changed to:", new_size)

func _on_window_mode_optionbutton_item_selected(index: int) -> void:
	var mode

	match index:
		0:
			mode = DisplayServer.WindowMode.WINDOW_MODE_WINDOWED
			print("Window mode set to Windowed")
		1:
			mode = DisplayServer.WindowMode.WINDOW_MODE_FULLSCREEN
			print("Window mode set to Fullscreen")
		2:
			mode = DisplayServer.WindowMode.WINDOW_MODE_MINIMIZED
			print("Window mode set to Minimized")
		3:
			mode = DisplayServer.WindowMode.WINDOW_MODE_MAXIMIZED
			print("Window mode set to Maximized")
		4:
			mode = DisplayServer.WindowMode.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
			print("Window mode set to Exclusive Fullscreen")

	# Apply the window mode
	DisplayServer.window_set_mode(mode)

	# Set full_screen flag: true only for fullscreen modes, false otherwise
	full_screen = mode in [
		DisplayServer.WindowMode.WINDOW_MODE_FULLSCREEN,
		DisplayServer.WindowMode.WINDOW_MODE_EXCLUSIVE_FULLSCREEN
	]


func _on_color_blind_option_button_item_selected(index: int) -> void:
	var enabled := index == 1

	for sprite in all_sprites:
		# Ensure sprite has a ShaderMaterial
		if not sprite.material or sprite.material == null:
			sprite.material = ShaderMaterial.new()
			sprite.material.shader = color_blind_shader
		sprite.material.set_shader_parameter("color_blind_mode", enabled)


func _on_vsync_option_button_item_selected(index: int) -> void:
	# index 0 = Off, index 1 = On
	if index == 1:
		# Enable V‑Sync
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_ENABLED)
	else:
		# Disable V‑Sync
		DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
