extends Node2D

func _ready():
	await get_tree().process_frame  # ensures everything is ready

	print("page loader...")
	if GameConfig.home_language_selected:
		print("page loader... true")
		get_tree().change_scene_to_file("res://scenes/Menu.tscn")
	else:
		print("page loader... false")
		get_tree().change_scene_to_file("res://scenes/language_select.tscn")
