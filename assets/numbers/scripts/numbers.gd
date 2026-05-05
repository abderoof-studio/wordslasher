extends Resource
class_name MyNumbersLoader

# Preload all number resources
var langs = {
	"english": load("res://assets/numbers/scripts/numbers_eng.gd").new(),
	"arabic": load("res://assets/numbers/scripts/numbers_ar.gd").new(),
	# Future: "japanese": load("res://scripts/numbers/numbers_jp.gd").new()
}

var numbers_dict: Dictionary = {}

# Languages that require transliteration
var languages_with_translit: Array = ["arabic", "japanese", "chinese", "korean"]

func load_numbers() -> Dictionary:
	numbers_dict.clear()
	
	for i in range(1, 11):
		var key = str(i)
		var langs_array: Array = []
		var sounds_array: Array = []
		
		# Build langs and sounds arrays in "load_animals" style
		for lang_name in ["english", "arabic"]:
			var lang_res = langs[lang_name]
			
			# LANGS
			if lang_res.names.has(key):
				var name_entry = lang_res.names[key]
				if lang_name in languages_with_translit and name_entry.size() > 1:
					# [native1, native2, translit1, translit2]
					if name_entry.size() == 4:
						langs_array.append([name_entry[0], name_entry[1]])       # native
						langs_array.append([name_entry[2], name_entry[3]])       # transliteration
					elif name_entry.size() == 2:
						langs_array.append([name_entry[0], name_entry[1]])       # native
						langs_array.append([name_entry[0], name_entry[1]])       # fallback transliteration same as native
				else:
					langs_array.append([name_entry[0]])
			else:
				langs_array.append([])
			
			# SOUNDS
			if lang_res.sounds.has(key):
				sounds_array.append(lang_res.sounds[key])
			else:
				sounds_array.append("")
		
		# FUTURE: add Japanese, etc.
		
		# Load scene
		var scene_path = "res://assets/numbers/scenes/%s.tscn" % key
		var scene: PackedScene = null
		if ResourceLoader.exists(scene_path):
			scene = load(scene_path)
		
		# Combine into dict like animals
		numbers_dict[key] = {
			"langs": langs_array,
			"sound": sounds_array,
			"scene": scene
		}
	
	return numbers_dict

# Return a word array for a number and language index
func get_word(number: int, lang_index: int) -> Array:
	var key = str(number)
	if numbers_dict.has(key) and lang_index >= 0 and lang_index < numbers_dict[key]["langs"].size():
		return numbers_dict[key]["langs"][lang_index]
	return []

func get_sound(number: int, lang_index: int) -> String:
	var key = str(number)
	if numbers_dict.has(key) and lang_index >= 0 and lang_index < numbers_dict[key]["sound"].size():
		return numbers_dict[key]["sound"][lang_index]
	return ""

func get_scene(number: int) -> PackedScene:
	var key = str(number)
	if numbers_dict.has(key):
		return numbers_dict[key]["scene"]
	return null
