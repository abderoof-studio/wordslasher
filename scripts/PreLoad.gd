extends Node

var game_scenes: Dictionary = {}
var LOADERS: Dictionary = {}
var loader_instances: Dictionary = {}

func _ready():
	_auto_build_loaders()

func _auto_build_loaders():
	LOADERS.clear()
	loader_instances.clear()

	var dir := DirAccess.open("res://assets")
	if dir == null:
		push_error("Assets folder not found")
		return

	dir.list_dir_begin()
	var folder := dir.get_next()

	while folder != "":
		if dir.current_is_dir() and not folder.begins_with("."):
			var script_path := "res://assets/%s/scripts/%s.gd" % [folder, folder]

			if ResourceLoader.exists(script_path):
				var script = load(script_path)
				LOADERS[folder] = script
				loader_instances[folder] = script.new() # ✅ THIS WAS MISSING
			else:
				push_warning("Missing loader: " + script_path)

		folder = dir.get_next()

	dir.list_dir_end()

# --- MAIN LOAD ENTRY ---
func load_sets(sets: Array) -> void:
	clear_loaded_content()
	var combined_scenes = {}

	# 1️⃣ Load each individual set
	var all_results: Dictionary = {}
	for set_name in sets:
		var loader = loader_instances.get(set_name)  # ← HERE
		if loader and loader.has_method("load_" + set_name):  # ← check method exists
			var result = loader.call("load_" + set_name)       # ← call the loader method
			if result is Dictionary:
				all_results[set_name] = result
				combined_scenes.merge(result)
		else:
			push_error("Missing or invalid loader for: " + set_name)

	# 2️⃣ Generate combined sets (pairwise combinations)
	if sets.size() > 1:
		for i in range(sets.size()):
			for j in range(i + 1, sets.size()):
				var setA = sets[i]
				var setB = sets[j]
				if all_results.has(setA) and all_results.has(setB):
					var combo = _combine_sets(setA, all_results[setA], setB, all_results[setB])
					combined_scenes.merge(combo)

	# 3️⃣ Shuffle & store
	var keys = combined_scenes.keys()
	keys.shuffle()

	game_scenes.clear()
	for k in keys:
		game_scenes[k] = combined_scenes[k]


func load_single(set_name: String) -> Dictionary:
	var loader = loader_instances.get(set_name)  # ← HERE
	if loader and loader.has_method("load_" + set_name):  # ← check method
		return loader.call("load_" + set_name)  # ← call loader method
	push_error("Unknown single loader: " + set_name)
	return {}


func clear_loaded_content():
	game_scenes.clear()


# --- COMBINATION HELPER ---
func _combine_sets(nameA: String, setA: Dictionary, nameB: String, setB: Dictionary) -> Dictionary:
	var combined: Dictionary = {}

	for keyA in setA.keys():
		for keyB in setB.keys():
			var combo_key = "%s_%s_%s_%s" % [nameA, keyA, nameB, keyB]

			var displayA = setA[keyA]["langs"][0][0]
			var displayB = setB[keyB]["langs"][0][0]

			var combo_value = {
				"name": "%s + %s" % [displayA, displayB],
				"scene": setA[keyA]["scene"], # ✅ keep first scene
				"category_combo": [nameA, nameB],
				"itemA": setA[keyA],
				"itemB": setB[keyB],
			}

			combined[combo_key] = combo_value

	return combined
