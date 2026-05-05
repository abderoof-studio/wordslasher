# Corrected Main Menu Script
extends Control

@onready var background_sprite = %Background2
@onready var training_button = %TrainingButton
@onready var zen_button = %zen_mode

func _ready():
	# FIX: Removed the call to GameConfig.load_settings().
	# GameConfig is an autoload and handles loading once when the game starts.
	background_sprite.texture = load(GameConfig.background_path)
	update_zen_button()
	$"../anime".play("fade_in")
	await get_tree().create_timer(1.0).timeout
	

# FIX: The local save_settings() function has been completely removed.
# We will now call GameConfig.save_settings() directly.

func _on_Start_pressed():
	await get_tree().create_timer(1.0).timeout
	
	$".".visible = false
	$"../Control2".visible = true
	GameConfig.save_settings()
	
func _on_settings_pressed() -> void:
	await get_tree().create_timer(1.0).timeout
	
	$".".visible = false
	%OptionContainer.visible = true
	
func _on_Exit_pressed():
	await get_tree().create_timer(1.0).timeout
	
	get_tree().quit()

func _on_Back_pressed():
	await get_tree().create_timer(1.0).timeout
	
	$"../Personalize_menu".visible = false
	$"../Control2".visible = false
	
	%Control.visible = true

func _on_personalize_pressed() -> void:
	await get_tree().create_timer(1.0).timeout
	
	%Control.visible = false
	$"../Personalize_menu".visible = true
	
	
func _on_Background1_pressed():
	GameConfig.background_path = "res://assets/bg (1).png"
	
	# Make sure you point to the Sprite2D node, not Node2D
	%Background2.texture = load(GameConfig.background_path) as Texture2D
	GameConfig.save_settings()
	
func _on_Background2_pressed():
	GameConfig.background_path = "res://assets/bg (2).png"
	$"..".texture = load(GameConfig.background_path)
	GameConfig.save_settings()

func _on_Background3_pressed():
	GameConfig.background_path = "res://assets/bg (3).png"
	$"..".texture = load(GameConfig.background_path)
	GameConfig.save_settings()
	
func _on_background_4_pressed() -> void:
	GameConfig.background_path = "res://assets/bgfruitninja.png"
	$"..".texture = load(GameConfig.background_path)
	GameConfig.save_settings()
	
func _on_background_5_pressed() -> void:
	GameConfig.background_path = "res://assets/bg.png"
	$"..".texture = load(GameConfig.background_path)
	GameConfig.save_settings()

func _on_colors_1_pressed() -> void:
	GameConfig.color_theme = "#00b57c"
	GameConfig.save_settings()

func _on_colors_2_pressed() -> void:
	GameConfig.color_theme = "Blue"
	GameConfig.save_settings()

func _on_colors_3_pressed() -> void:
	GameConfig.color_theme = "White"
	GameConfig.save_settings()

func _on_slash_1_pressed() -> void:
	GameConfig.slash_effect = "Slash"
	GameConfig.save_settings()

func _on_slash_2_pressed() -> void:
	GameConfig.slash_effect = "Disappear"
	GameConfig.save_settings()

func _on_slash_3_pressed() -> void:
	GameConfig.slash_effect = "Shrink"
	GameConfig.save_settings()

func _on_stats_pressed() -> void:
	$"../anime".play("stats")
	await get_tree().create_timer(1.0).timeout
	$"../anime".play("fade_out")
	await get_tree().create_timer(1.0).timeout
	get_tree().change_scene_to_file("res://scenes/Stats.tscn")

func _on_return_button_pressed() -> void:
	$"../anime".play("fade_out")
	await get_tree().create_timer(1.0).timeout
	$".".visible = true
	%OptionContainer.visible = false

# --- Button State and Color Logic ---

const COLOR_GINGER := Color("d36b33")
const COLOR_WHITE := Color("ffffff")
const COLOR_GRAY := Color("555555")

func set_button_color(button: Button, color: Color) -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = color
	button.add_theme_stylebox_override("normal", style)

func _on_training_button_pressed():
	GameConfig.training_mode = not GameConfig.training_mode
	GameConfig.save_settings() # FIX: Simplified to use the global save function

func _on_zen_mode_pressed() -> void:
	$"../anime".play("fade_out")
	await get_tree().create_timer(1.0).timeout
	GameConfig.zen_mode = not GameConfig.zen_mode
	update_zen_button()
	GameConfig.save_settings() # FIX: Changed from non-existent function to the correct one
	$"../anime".play("fade_out")
	await get_tree().create_timer(1.0).timeout
func update_zen_button() -> void:
	if GameConfig.zen_mode:
		zen_button.text = "Zen"
	else:
		zen_button.text = "Normal"

func _on_button_pressed() -> void:
	$"../anime".play("fade_out")
	await get_tree().create_timer(1.0).timeout
	var butt = $"../../Button"
	butt.visible = false


func _on_play_pressed() -> void:
	$"../anime".play("fade_out")
	await get_tree().create_timer(1.0).timeout
	GameConfig.learn_mode = false
	GameConfig.save_settings()
	
	get_tree().change_scene_to_file("res://scenes/play_train.tscn")

func _on_write_pressed() -> void:
	$"../anime".play("fade_out")
	await get_tree().create_timer(1.0).timeout
	GameConfig.train_mode = "write"
	GameConfig.learn_mode = true
	GameConfig.save_settings()
	
	get_tree().change_scene_to_file("res://scenes/play_train.tscn")

func _on_read_pressed() -> void:
	$"../anime".play("fade_out")
	await get_tree().create_timer(1.0).timeout
	GameConfig.train_mode = "read"
	GameConfig.learn_mode = true
	GameConfig.save_settings()
	
	get_tree().change_scene_to_file("res://scenes/play_train.tscn")

func _on_sound_pressed() -> void:
	$"../anime".play("fade_out")
	await get_tree().create_timer(1.0).timeout
	GameConfig.train_mode = "sound"
	GameConfig.learn_mode = true
	GameConfig.save_settings()
	
	get_tree().change_scene_to_file("res://scenes/play_train.tscn")


func _on_learn_pressed() -> void:
	$"../anime".play("fade_out")
	await get_tree().create_timer(1.0).timeout
	GameConfig.train_mode = "train"
	GameConfig.learn_mode = true
	GameConfig.save_settings()
	
	if is_inside_tree():
		get_tree().change_scene_to_file("res://scenes/play_train.tscn")
