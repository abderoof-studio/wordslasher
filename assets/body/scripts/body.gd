extends Node

func load_body():
	var body := {
		"Head": {"scene": preload("res://assets/body/scenes/Head.tscn"), "langs": {}, "sound": {}},
		"Eye": {"scene": preload("res://assets/body/scenes/Eye.tscn"), "langs": {}, "sound": {}},
		"Ear": {"scene": preload("res://assets/body/scenes/Ear.tscn"), "langs": {}, "sound": {}},
		"Mouth": {"scene": preload("res://assets/body/scenes/Mouth.tscn"), "langs": {}, "sound": {}},
		"Teeth": {"scene": preload("res://assets/body/scenes/Teeth.tscn"), "langs": {}, "sound": {}},
		"Tongue": {"scene": preload("res://assets/body/scenes/Tongue.tscn"), "langs": {}, "sound": {}},
		"Neck": {"scene": preload("res://assets/body/scenes/Neck.tscn"), "langs": {}, "sound": {}},
		"Nose": {"scene": preload("res://assets/body/scenes/Nose.tscn"), "langs": {}, "sound": {}},
		"Shoulder": {"scene": preload("res://assets/body/scenes/Shoulder.tscn"), "langs": {}, "sound": {}},
		"Arm": {"scene": preload("res://assets/body/scenes/Arm.tscn"), "langs": {}, "sound": {}},
		"Hand": {"scene": preload("res://assets/body/scenes/Hand.tscn"), "langs": {}, "sound": {}},
		"Finger": {"scene": preload("res://assets/body/scenes/Finger.tscn"), "langs": {}, "sound": {}},
		"Leg": {"scene": preload("res://assets/body/scenes/Leg.tscn"), "langs": {}, "sound": {}},
		"Foot": {"scene": preload("res://assets/body/scenes/Foot.tscn"), "langs": {}, "sound": {}},
		"Stomach": {"scene": preload("res://assets/body/scenes/Stomach.tscn"), "langs": {}, "sound": {}},
		"Back": {"scene": preload("res://assets/body/scenes/Back.tscn"), "langs": {}, "sound": {}},
		"Heart": {"scene": preload("res://assets/body/scenes/Heart.tscn"), "langs": {}, "sound": {}},
		"Toe": {"scene": preload("res://assets/body/scenes/Toe.tscn"), "langs": {}, "sound": {}}
	}
	# =========================
	# English
	# =========================
	body["Head"]["langs"]["en"]      = ["He", "ad"]
	body["Head"]["sound"]["en"]      = ["h", "e", "ad"]

	body["Eye"]["langs"]["en"]       = ["Eye"]
	body["Eye"]["sound"]["en"]       = ["e", "ye"]

	body["Ear"]["langs"]["en"]       = ["Ear"]
	body["Ear"]["sound"]["en"]       = ["e", "ar"]

	body["Nose"]["langs"]["en"]      = ["No", "se"]
	body["Nose"]["sound"]["en"]      = ["n", "o", "se"]

	body["Mouth"]["langs"]["en"]     = ["Mou", "th"]
	body["Mouth"]["sound"]["en"]     = ["m", "ou", "th"]

	body["Hand"]["langs"]["en"]      = ["Hand"]
	body["Hand"]["sound"]["en"]      = ["h", "and"]

	body["Foot"]["langs"]["en"]      = ["Foot"]
	body["Foot"]["sound"]["en"]      = ["f", "oo", "t"]

	body["Arm"]["langs"]["en"]       = ["Arm"]
	body["Arm"]["sound"]["en"]       = ["a", "rm"]

	body["Leg"]["langs"]["en"]       = ["Leg"]
	body["Leg"]["sound"]["en"]       = ["l", "eg"]

	body["Back"]["langs"]["en"]      = ["Back"]
	body["Back"]["sound"]["en"]      = ["b", "ack"]

	body["Shoulder"]["langs"]["en"]  = ["Shoul", "der"]
	body["Shoulder"]["sound"]["en"]  = ["sh", "oul", "der"]

	# =========================
	# Afrikaans
	# =========================
	body["Head"]["langs"]["af"]      = ["Hoof"]
	body["Head"]["sound"]["af"]      = ["ho", "of"]

	body["Eye"]["langs"]["af"]       = ["Oog"]
	body["Eye"]["sound"]["af"]       = ["oo", "g"]

	body["Ear"]["langs"]["af"]       = ["Oor"]
	body["Ear"]["sound"]["af"]       = ["oo", "r"]

	body["Nose"]["langs"]["af"]      = ["Neus"]
	body["Nose"]["sound"]["af"]      = ["ne", "us"]

	body["Mouth"]["langs"]["af"]     = ["Mond"]
	body["Mouth"]["sound"]["af"]     = ["mo", "nd"]

	body["Hand"]["langs"]["af"]      = ["Hand"]
	body["Hand"]["sound"]["af"]      = ["h", "and"]

	body["Foot"]["langs"]["af"]      = ["Voet"]
	body["Foot"]["sound"]["af"]      = ["vo", "et"]

	body["Arm"]["langs"]["af"]       = ["Arm"]
	body["Arm"]["sound"]["af"]       = ["a", "rm"]

	body["Leg"]["langs"]["af"]       = ["Been"]
	body["Leg"]["sound"]["af"]       = ["be", "en"]

	body["Back"]["langs"]["af"]      = ["Rug"]
	body["Back"]["sound"]["af"]      = ["ru", "g"]

	body["Shoulder"]["langs"]["af"]  = ["Skouer"]
	body["Shoulder"]["sound"]["af"]  = ["sko", "uer"]

	# =========================
	# Arabic (Modern Standard)
	# =========================
	body["Head"]["langs"]["ar"]      = ["ر", "أ", "س"]
	body["Head"]["sound"]["ar"]      = ["ra", "s"]

	body["Eye"]["langs"]["ar"]       = ["ع", "ي", "ن"]
	body["Eye"]["sound"]["ar"]       = ["ʿa", "y", "n"]

	body["Ear"]["langs"]["ar"]       = ["أ", "ذ", "ن"]
	body["Ear"]["sound"]["ar"]       = ["a", "dh", "n"]

	body["Nose"]["langs"]["ar"]      = ["أ", "ن", "ف"]
	body["Nose"]["sound"]["ar"]      = ["a", "n", "f"]

	body["Mouth"]["langs"]["ar"]     = ["ف", "م"]
	body["Mouth"]["sound"]["ar"]     = ["fu", "m"]

	body["Hand"]["langs"]["ar"]      = ["ي", "د"]
	body["Hand"]["sound"]["ar"]      = ["y", "ad"]

	body["Foot"]["langs"]["ar"]      = ["ق", "د", "م"]
	body["Foot"]["sound"]["ar"]      = ["qa", "d", "am"]

	body["Arm"]["langs"]["ar"]       = ["ذ", "ر"]
	body["Arm"]["sound"]["ar"]       = ["dh", "ir"]

	body["Leg"]["langs"]["ar"]       = ["ر", "ج", "ل"]
	body["Leg"]["sound"]["ar"]       = ["ra", "jl"]

	body["Back"]["langs"]["ar"]      = ["ظ", "ه", "ر"]
	body["Back"]["sound"]["ar"]      = ["za", "har"]

	body["Shoulder"]["langs"]["ar"]  = ["ك", "ت", "ف"]
	body["Shoulder"]["sound"]["ar"]  = ["ka", "tf"]

	# =========================
	# Arabic Transliteration
	# =========================
	body["Head"]["langs"]["tr"]      = ["Ras"]
	body["Head"]["sound"]["tr"]      = ["ra", "s"]

	body["Eye"]["langs"]["tr"]       = ["Ayn"]
	body["Eye"]["sound"]["tr"]       = ["ay", "n"]

	body["Ear"]["langs"]["tr"]       = ["Udhun"]
	body["Ear"]["sound"]["tr"]       = ["ud", "hun"]

	body["Nose"]["langs"]["tr"]      = ["Anf"]
	body["Nose"]["sound"]["tr"]      = ["an", "f"]

	body["Mouth"]["langs"]["tr"]     = ["Fam"]
	body["Mouth"]["sound"]["tr"]     = ["fa", "m"]

	body["Hand"]["langs"]["tr"]      = ["Yad"]
	body["Hand"]["sound"]["tr"]      = ["ya", "d"]

	body["Foot"]["langs"]["tr"]      = ["Qadam"]
	body["Foot"]["sound"]["tr"]      = ["qa", "dam"]

	body["Arm"]["langs"]["tr"]       = ["Dhir"]
	body["Arm"]["sound"]["tr"]       = ["dh", "ir"]

	body["Leg"]["langs"]["tr"]       = ["Rijl"]
	body["Leg"]["sound"]["tr"]       = ["ri", "jl"]

	body["Back"]["langs"]["tr"]      = ["Zahr"]
	body["Back"]["sound"]["tr"]      = ["za", "hr"]

	body["Shoulder"]["langs"]["tr"]  = ["Katf"]
	body["Shoulder"]["sound"]["tr"]  = ["kat", "f"]

	# =========================
	# Japanese Katakana
	# =========================
	body["Head"]["langs"]["kat"]     = ["ア", "タ", "マ"]
	body["Head"]["sound"]["kat"]     = ["a", "ta", "ma"]

	body["Eye"]["langs"]["kat"]      = ["メ", ""]
	body["Eye"]["sound"]["kat"]      = ["me"]

	body["Ear"]["langs"]["kat"]      = ["ミ", "ミ"]
	body["Ear"]["sound"]["kat"]      = ["mi", "mi"]

	body["Nose"]["langs"]["kat"]     = ["ハ", "ナ"]
	body["Nose"]["sound"]["kat"]     = ["ha", "na"]

	body["Mouth"]["langs"]["kat"]    = ["ク", "チ"]
	body["Mouth"]["sound"]["kat"]    = ["ku", "chi"]

	body["Hand"]["langs"]["kat"]     = ["テ", ""]
	body["Hand"]["sound"]["kat"]     = ["te"]

	body["Foot"]["langs"]["kat"]     = ["ア", "シ"]
	body["Foot"]["sound"]["kat"]     = ["a", "shi"]

	body["Arm"]["langs"]["kat"]      = ["ウ", "デ"]
	body["Arm"]["sound"]["kat"]      = ["u", "de"]

	body["Leg"]["langs"]["kat"]      = ["ア", "シ"]
	body["Leg"]["sound"]["kat"]      = ["a", "shi"]

	body["Back"]["langs"]["kat"]     = ["セ", "ナ", "カ"]
	body["Back"]["sound"]["kat"]     = ["se", "na", "ka"]

	body["Shoulder"]["langs"]["kat"] = ["カ", "タ", ""]
	body["Shoulder"]["sound"]["kat"] = ["ka", "ta"]

	# =========================
	# Japanese Hiragana
	# =========================
	body["Head"]["langs"]["hir"]     = ["あ", "た", "ま"]
	body["Head"]["sound"]["hir"]     = ["a", "ta", "ma"]

	body["Eye"]["langs"]["hir"]      = ["め"]
	body["Eye"]["sound"]["hir"]      = ["me"]

	body["Ear"]["langs"]["hir"]      = ["み", "み"]
	body["Ear"]["sound"]["hir"]      = ["mi", "mi"]

	body["Nose"]["langs"]["hir"]     = ["は", "な"]
	body["Nose"]["sound"]["hir"]     = ["ha", "na"]

	body["Mouth"]["langs"]["hir"]    = ["く", "ち"]
	body["Mouth"]["sound"]["hir"]    = ["ku", "chi"]

	body["Hand"]["langs"]["hir"]     = ["て"]
	body["Hand"]["sound"]["hir"]     = ["te"]

	body["Foot"]["langs"]["hir"]     = ["あ", "し"]
	body["Foot"]["sound"]["hir"]     = ["a", "shi"]

	body["Arm"]["langs"]["hir"]      = ["う", "で"]
	body["Arm"]["sound"]["hir"]      = ["u", "de"]

	body["Leg"]["langs"]["hir"]      = ["あ", "し"]
	body["Leg"]["sound"]["hir"]      = ["a", "shi"]

	body["Back"]["langs"]["hir"]     = ["せ", "な", "か"]
	body["Back"]["sound"]["hir"]     = ["se", "na", "ka"]

	body["Shoulder"]["langs"]["hir"] = ["か", "た"]
	body["Shoulder"]["sound"]["hir"] = ["ka", "ta"]
	
	return body
