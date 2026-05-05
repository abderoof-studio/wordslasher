extends Resource
class_name AnimalsLoader

# Function to load animal assets
func load_animals():
	var animals: Dictionary = {
		"Bird": {"scene": preload("res://assets/animals/scenes/Bird.tscn"), "langs": {}, "sound": {}},
		"Cat": {"scene": preload("res://assets/animals/scenes/Cat.tscn"), "langs": {}, "sound": {}},
		"Cow": {"scene": preload("res://assets/animals/scenes/Cow.tscn"), "langs": {}, "sound": {}},
		"Dog": {"scene": preload("res://assets/animals/scenes/Dog.tscn"), "langs": {}, "sound": {}},
		"Fish": {"scene": preload("res://assets/animals/scenes/Fish.tscn"), "langs": {}, "sound": {}},
		"Horse": {"scene": preload("res://assets/animals/scenes/Horse.tscn"), "langs": {}, "sound": {}},
		"Mouse": {"scene": preload("res://assets/animals/scenes/Mouse.tscn"), "langs": {}, "sound": {}},
		"Rabbit": {"scene": preload("res://assets/animals/scenes/Rabbit.tscn"), "langs": {}, "sound": {}},
		"Sheep": {"scene": preload("res://assets/animals/scenes/Sheep.tscn"), "langs": {}, "sound": {}},
		"Pig": {"scene": preload("res://assets/animals/scenes/Pig.tscn"), "langs": {}, "sound": {}},
		"Frog": {"scene": preload("res://assets/animals/scenes/Frog.tscn"), "langs": {}, "sound": {}},
		"Lion": {"scene": preload("res://assets/animals/scenes/Lion.tscn"), "langs": {}, "sound": {}},
		"Elephant": {"scene": preload("res://assets/animals/scenes/Elephant.tscn"), "langs": {}, "sound": {}},
		"Bear": {"scene": preload("res://assets/animals/scenes/Bear.tscn"), "langs": {}, "sound": {}},
		"Snake": {"scene": preload("res://assets/animals/scenes/Snake.tscn"), "langs": {}, "sound": {}}
	}
	# =========================
	# English
	# =========================
	animals["Bird"]["langs"]["en"]  = ["Bird"]
	animals["Bird"]["sound"]["en"]  = ["b", "ir", "d"]
	
	animals["Cat"]["langs"]["en"]   = ["Ca", "t"]
	animals["Cat"]["sound"]["en"]   = ["ca", "t"]
	
	animals["Cow"]["langs"]["en"]   = ["Cow"]
	animals["Cow"]["sound"]["en"]   = ["ka", "w"]
	
	animals["Dog"]["langs"]["en"]   = ["Do", "g"]
	animals["Dog"]["sound"]["en"]   = ["doh", "g"]
	
	animals["Fish"]["langs"]["en"]  = ["Fish"]
	animals["Fish"]["sound"]["en"]  = ["fi", "sh"]
	
	animals["Horse"]["langs"]["en"] = ["Hor", "se"]
	animals["Horse"]["sound"]["en"] = ["ho", "s"]
	
	animals["Mouse"]["langs"]["en"] = ["M", "ou", "se"]
	animals["Mouse"]["sound"]["en"] = ["m", "ou", "s"]
	
	animals["Rabbit"]["langs"]["en"] = ["Rab", "bit"]
	animals["Rabbit"]["sound"]["en"] = ["ra", "b", "t"]
	
	animals["Sheep"]["langs"]["en"] = ["Sh", "eep"]
	animals["Sheep"]["sound"]["en"] = ["sh", "i", "p"]
	
	animals["Snake"]["langs"]["en"]  = ["Snake"]
	animals["Snake"]["sound"]["en"]  = ["b", "ir", "d"]
	
		# =========================
	# Afrikaans
	# =========================
	animals["Bird"]["langs"]["af"]   = ["Voël"]
	animals["Bird"]["sound"]["af"]   = ["vo", "el"]

	animals["Cat"]["langs"]["af"]    = ["Kat"]
	animals["Cat"]["sound"]["af"]    = ["ka", "t"]

	animals["Cow"]["langs"]["af"]    = ["Bees"]
	animals["Cow"]["sound"]["af"]    = ["be", "s"]

	animals["Dog"]["langs"]["af"]    = ["Hond"]
	animals["Dog"]["sound"]["af"]    = ["hon", "d"]

	animals["Fish"]["langs"]["af"]   = ["Vis"]
	animals["Fish"]["sound"]["af"]   = ["vi", "s"]

	animals["Horse"]["langs"]["af"]  = ["Perd"]
	animals["Horse"]["sound"]["af"]  = ["per", "d"]

	animals["Mouse"]["langs"]["af"]  = ["Muis"]
	animals["Mouse"]["sound"]["af"]  = ["mui", "s"]

	animals["Rabbit"]["langs"]["af"] = ["Kony"]
	animals["Rabbit"]["sound"]["af"] = ["ko", "ni"]

	animals["Sheep"]["langs"]["af"]  = ["Skaap"]
	animals["Sheep"]["sound"]["af"]  = ["ska", "p"]

	# =========================
	# Arabic (Modern Standard)
	# =========================
	animals["Bird"]["langs"]["ar"]   = ["طا", "ئر"]
	animals["Bird"]["sound"]["ar"]   = ["ṭa", "ir"]

	animals["Cat"]["langs"]["ar"]    = ["ق", "ط"]
	animals["Cat"]["sound"]["ar"]    = ["qa", "ṭ"]

	animals["Cow"]["langs"]["ar"]    = ["ب", "ق", "ر", "ة"]
	animals["Cow"]["sound"]["ar"]    = ["ba", "qa", "ra"]

	animals["Dog"]["langs"]["ar"]    = ["ك", "ل", "ب"]
	animals["Dog"]["sound"]["ar"]    = ["ka", "la", "b"]

	animals["Fish"]["langs"]["ar"]   = ["س", "م", "ك"]
	animals["Fish"]["sound"]["ar"]   = ["sa", "ma", "k"]

	animals["Horse"]["langs"]["ar"]  = ["ح", "ص", "ا", "ن"]
	animals["Horse"]["sound"]["ar"]  = ["ḥi", "ṣa", "n"]

	animals["Mouse"]["langs"]["ar"]  = ["ف", "أ", "ر"]
	animals["Mouse"]["sound"]["ar"]  = ["fa", "r"]

	animals["Rabbit"]["langs"]["ar"] = ["أ", "ر", "ن", "ب"]
	animals["Rabbit"]["sound"]["ar"] = ["ar", "na", "b"]

	animals["Sheep"]["langs"]["ar"]  = ["خ", "ر", "و", "ف"]
	animals["Sheep"]["sound"]["ar"]  = ["kha", "ru", "f"]

# =========================
# Arabic Transliteration
# =========================
	animals["Bird"]["langs"]["tr"]   = ["Ta", "ir"]
	animals["Bird"]["sound"]["tr"]   = ["ta", "ir"]

	animals["Cat"]["langs"]["tr"]    = ["Q", "it"]
	animals["Cat"]["sound"]["tr"]    = ["q", "it"]

	animals["Cow"]["langs"]["tr"]    = ["Ba", "qa", "ra"]
	animals["Cow"]["sound"]["tr"]    = ["ba", "qa", "ra"]

	animals["Dog"]["langs"]["tr"]    = ["Kal", "b"]
	animals["Dog"]["sound"]["tr"]    = ["kal", "b"]

	animals["Fish"]["langs"]["tr"]   = ["Sam", "ak"]
	animals["Fish"]["sound"]["tr"]   = ["sam", "ak"]

	animals["Horse"]["langs"]["tr"]  = ["His", "san"]
	animals["Horse"]["sound"]["tr"]  = ["his", "san"]

	animals["Mouse"]["langs"]["tr"]  = ["Fa", "r"]
	animals["Mouse"]["sound"]["tr"]  = ["fa", "r"]

	animals["Rabbit"]["langs"]["tr"] = ["Arnab"]
	animals["Rabbit"]["sound"]["tr"] = ["ar", "nab"]

	animals["Sheep"]["langs"]["tr"]  = ["Kharuf"]
	animals["Sheep"]["sound"]["tr"]  = ["kha", "ruf"]

	# =========================
	# Japanese Katakana
	# =========================
	animals["Bird"]["langs"]["kat"]  = ["ト", "リ"]
	animals["Bird"]["sound"]["kat"]  = ["to", "ri"]

	animals["Cat"]["langs"]["kat"]   = ["ネ", "コ"]
	animals["Cat"]["sound"]["kat"]   = ["ne", "ko"]

	animals["Cow"]["langs"]["kat"]   = ["ウ", "シ"]
	animals["Cow"]["sound"]["kat"]   = ["u", "shi"]

	animals["Dog"]["langs"]["kat"]   = ["イ", "ヌ"]
	animals["Dog"]["sound"]["kat"]   = ["i", "nu"]

	animals["Fish"]["langs"]["kat"]  = ["サ", "カ", "ナ"]
	animals["Fish"]["sound"]["kat"]  = ["sa", "ka", "na"]

	animals["Horse"]["langs"]["kat"] = ["ウ", "マ"]
	animals["Horse"]["sound"]["kat"] = ["u", "ma"]

	animals["Mouse"]["langs"]["kat"] = ["ネ", "ズ", "ミ"]
	animals["Mouse"]["sound"]["kat"] = ["ne", "zu", "mi"]

	animals["Rabbit"]["langs"]["kat"] = ["ウ", "サ", "ギ"]
	animals["Rabbit"]["sound"]["kat"] = ["u", "sa", "gi"]

	animals["Sheep"]["langs"]["kat"] = ["ヒ", "ツ", "ジ"]
	animals["Sheep"]["sound"]["kat"] = ["hi", "tsu", "ji"]


	# =========================
	# Japanese (Hiragana)
	# =========================
	animals["Bird"]["langs"]["hir"]  = ["と", "り"]
	animals["Bird"]["sound"]["hir"]  = ["to", "ri"]

	animals["Cat"]["langs"]["hir"]   = ["ね", "こ"]
	animals["Cat"]["sound"]["hir"]   = ["ne", "ko"]

	animals["Cow"]["langs"]["hir"]   = ["う", "し"]
	animals["Cow"]["sound"]["hir"]   = ["u", "shi"]

	animals["Dog"]["langs"]["hir"]   = ["い", "ぬ"]
	animals["Dog"]["sound"]["hir"]   = ["i", "nu"]

	animals["Fish"]["langs"]["hir"]  = ["さ", "か", "な"]
	animals["Fish"]["sound"]["hir"]  = ["sa", "ka", "na"]

	animals["Horse"]["langs"]["hir"] = ["う", "ま"]
	animals["Horse"]["sound"]["hir"] = ["u", "ma"]

	animals["Mouse"]["langs"]["hir"] = ["ね", "ず", "み"]
	animals["Mouse"]["sound"]["hir"] = ["ne", "zu", "mi"]

	animals["Rabbit"]["langs"]["hir"] = ["う", "さ", "ぎ"]
	animals["Rabbit"]["sound"]["hir"] = ["u", "sa", "gi"]

	animals["Sheep"]["langs"]["hir"] = ["ひ", "つ", "じ"]
	animals["Sheep"]["sound"]["hir"] = ["hi", "tsu", "ji"]
	
	return animals
