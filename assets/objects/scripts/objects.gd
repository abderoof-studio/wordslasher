extends Resource
class_name ObjectsLoader

func load_objects() -> Dictionary:
	var objects: Dictionary = {
		"Chair": {
			"scene": preload("res://assets/objects/scenes/chair.tscn"),
			"langs": {},
			"sound": {}
		},
		"Pillow": {
			"scene": preload("res://assets/objects/scenes/pillow.tscn"),
			"langs": {},
			"sound": {}
		},
		"Couch": {
			"scene": preload("res://assets/objects/scenes/couch.tscn"),
			"langs": {},
			"sound": {}
		},
		"Rug": {
			"scene": preload("res://assets/objects/scenes/rug.tscn"),
			"langs": {},
			"sound": {}
		},
		"Lamp": {
			"scene": preload("res://assets/objects/scenes/lamp.tscn"),
			"langs": {},
			"sound": {}
		},
		"Alarm": {
			"scene": preload("res://assets/objects/scenes/alarm.tscn"),
			"langs": {},
			"sound": {}
		},
		"Knitting": {
			"scene": preload("res://assets/objects/scenes/knitting.tscn"),
			"langs": {},
			"sound": {}
		},
		"Mirror": {
			"scene": preload("res://assets/objects/scenes/mirror.tscn"),
			"langs": {},
			"sound": {}
		},
		"Desk": {
			"scene": preload("res://assets/objects/scenes/desk.tscn"),
			"langs": {},
			"sound": {}
		},
		"Shelf": {
			"scene": preload("res://assets/objects/scenes/shelf.tscn"),
			"langs": {},
			"sound": {}
		}
	}

	# =========================
	# English
	# =========================
	objects["Chair"]["langs"]["en"]  = ["Chair"]
	objects["Chair"]["sound"]["en"]  = ["chair"]

	objects["Pillow"]["langs"]["en"] = ["Pil", "low"]
	objects["Pillow"]["sound"]["en"] = ["pil", "lo"]

	objects["Couch"]["langs"]["en"]  = ["Couch"]
	objects["Couch"]["sound"]["en"]  = ["couch"]

	objects["Rug"]["langs"]["en"]    = ["Rug"]
	objects["Rug"]["sound"]["en"]    = ["rug"]

	objects["Lamp"]["langs"]["en"]   = ["Lamp"]
	objects["Lamp"]["sound"]["en"]   = ["lamp"]
	
	objects["Alarm"]["langs"]["en"]    = ["A", "larm"]
	objects["Alarm"]["sound"]["en"]    = ["a", "larm"]

	objects["Knitting"]["langs"]["en"] = ["Knit", "ting"]
	objects["Knitting"]["sound"]["en"] = ["nit", "ting"]

	objects["Mirror"]["langs"]["en"]   = ["Mir", "ror"]
	objects["Mirror"]["sound"]["en"]   = ["mir", "ror"]

	objects["Desk"]["langs"]["en"]     = ["Desk"]
	objects["Desk"]["sound"]["en"]     = ["desk"]

	objects["Shelf"]["langs"]["en"]    = ["Shelf"]
	objects["Shelf"]["sound"]["en"]    = ["shelf"]


	# =========================
	# Afrikaans
	# =========================
	objects["Chair"]["langs"]["af"]  = ["Stoel"]
	objects["Chair"]["sound"]["af"]  = ["stoel"]

	objects["Pillow"]["langs"]["af"] = ["Kus", "sing"]
	objects["Pillow"]["sound"]["af"] = ["kus", "sing"]

	objects["Couch"]["langs"]["af"]  = ["Rus", "bank"]
	objects["Couch"]["sound"]["af"]  = ["rus", "bank"]

	objects["Rug"]["langs"]["af"]    = ["Mat"]
	objects["Rug"]["sound"]["af"]    = ["mat"]

	objects["Lamp"]["langs"]["af"]   = ["Lamp"]
	objects["Lamp"]["sound"]["af"]   = ["lamp"]
	
	objects["Alarm"]["langs"]["af"]    = ["Alarm"]
	objects["Alarm"]["sound"]["af"]    = ["a", "larm"]

	objects["Knitting"]["langs"]["af"] = ["Brei", "werk"]
	objects["Knitting"]["sound"]["af"] = ["brei", "werk"]

	objects["Mirror"]["langs"]["af"]   = ["Spie", "ël"]
	objects["Mirror"]["sound"]["af"]   = ["spie", "el"]

	objects["Desk"]["langs"]["af"]     = ["Tafel"]
	objects["Desk"]["sound"]["af"]     = ["ta", "fel"]

	objects["Shelf"]["langs"]["af"]    = ["Rak"]
	objects["Shelf"]["sound"]["af"]    = ["rak"]

	# =========================
	# Arabic (MSA)
	# =========================
	objects["Chair"]["langs"]["ar"]  = ["ك", "ر", "س", "ي"]
	objects["Chair"]["sound"]["ar"]  = ["kur", "si"]

	objects["Pillow"]["langs"]["ar"] = ["و", "س", "ا", "د", "ة"]
	objects["Pillow"]["sound"]["ar"] = ["wi", "sa", "da"]

	objects["Couch"]["langs"]["ar"]  = ["أ", "ر", "ي", "ك", "ة"]
	objects["Couch"]["sound"]["ar"]  = ["a", "ri", "ka"]

	objects["Rug"]["langs"]["ar"]    = ["س", "ج", "ا", "د", "ة"]
	objects["Rug"]["sound"]["ar"]    = ["sa", "ja", "da"]

	objects["Lamp"]["langs"]["ar"]   = ["م", "ص", "ب", "ا", "ح"]
	objects["Lamp"]["sound"]["ar"]   = ["mis", "bah"]
	
	objects["Alarm"]["langs"]["ar"]    = ["م", "ن", "ب", "ه"]
	objects["Alarm"]["sound"]["ar"]    = ["mun", "bah"]

	objects["Knitting"]["langs"]["ar"] = ["ح", "ي", "ا", "ك", "ة"]
	objects["Knitting"]["sound"]["ar"] = ["hi", "ya", "ka"]

	objects["Mirror"]["langs"]["ar"]   = ["م", "ر", "آ", "ة"]
	objects["Mirror"]["sound"]["ar"]   = ["mir", "ah"]

	objects["Desk"]["langs"]["ar"]     = ["م", "ك", "ت", "ب"]
	objects["Desk"]["sound"]["ar"]     = ["mak", "tab"]

	objects["Shelf"]["langs"]["ar"]    = ["ر", "ف"]
	objects["Shelf"]["sound"]["ar"]    = ["raf"]

	# =========================
	# Arabic Transliteration
	# =========================
	objects["Chair"]["langs"]["tr"]  = ["Kur", "si"]
	objects["Chair"]["sound"]["tr"]  = ["kur", "si"]

	objects["Pillow"]["langs"]["tr"] = ["Wi", "sa", "da"]
	objects["Pillow"]["sound"]["tr"] = ["wi", "sa", "da"]

	objects["Couch"]["langs"]["tr"]  = ["A", "ri", "ka"]
	objects["Couch"]["sound"]["tr"]  = ["a", "ri", "ka"]

	objects["Rug"]["langs"]["tr"]    = ["Sa", "ja", "da"]
	objects["Rug"]["sound"]["tr"]    = ["sa", "ja", "da"]

	objects["Lamp"]["langs"]["tr"]   = ["Mis", "bah"]
	objects["Lamp"]["sound"]["tr"]   = ["mis", "bah"]
	
	objects["Alarm"]["langs"]["tr"]    = ["Mun", "bah"]
	objects["Alarm"]["sound"]["tr"]    = ["mun", "bah"]

	objects["Knitting"]["langs"]["tr"] = ["Hi", "ya", "ka"]
	objects["Knitting"]["sound"]["tr"] = ["hi", "ya", "ka"]

	objects["Mirror"]["langs"]["tr"]   = ["Mir", "ah"]
	objects["Mirror"]["sound"]["tr"]   = ["mir", "ah"]

	objects["Desk"]["langs"]["tr"]     = ["Mak", "tab"]
	objects["Desk"]["sound"]["tr"]     = ["mak", "tab"]

	objects["Shelf"]["langs"]["tr"]    = ["Raf"]
	objects["Shelf"]["sound"]["tr"]    = ["raf"]

	# =========================
	# Japanese Katakana
	# =========================
	objects["Chair"]["langs"]["kat"]  = ["チ", "ェ", "ア"]
	objects["Chair"]["sound"]["kat"]  = ["che", "a"]

	objects["Pillow"]["langs"]["kat"] = ["マ", "ク", "ラ"]
	objects["Pillow"]["sound"]["kat"] = ["ma", "ku", "ra"]

	objects["Couch"]["langs"]["kat"]  = ["ソ", "フ", "ァ"]
	objects["Couch"]["sound"]["kat"]  = ["so", "fa"]

	objects["Rug"]["langs"]["kat"]    = ["ラ", "グ"]
	objects["Rug"]["sound"]["kat"]    = ["ra", "gu"]

	objects["Lamp"]["langs"]["kat"]   = ["ラ", "ン", "プ"]
	objects["Lamp"]["sound"]["kat"]   = ["ran", "pu"]
	
	objects["Alarm"]["langs"]["kat"]    = ["ア", "ラ", "ー", "ム"]
	objects["Alarm"]["sound"]["kat"]    = ["a", "ra", "mu"]

	objects["Knitting"]["langs"]["kat"] = ["ア", "ミ", "モ", "ノ"]
	objects["Knitting"]["sound"]["kat"] = ["a", "mi", "mo", "no"]

	objects["Mirror"]["langs"]["kat"]   = ["ミ", "ラ", "ー"]
	objects["Mirror"]["sound"]["kat"]   = ["mi", "ra"]

	objects["Desk"]["langs"]["kat"]     = ["ツ", "ク", "エ"]
	objects["Desk"]["sound"]["kat"]     = ["tsu", "ku", "e"]

	objects["Shelf"]["langs"]["kat"]    = ["タ", "ナ"]
	objects["Shelf"]["sound"]["kat"]    = ["ta", "na"]

	# =========================
	# Japanese Hiragana
	# =========================
	objects["Chair"]["langs"]["hir"]  = ["ち", "ぇ", "あ"]
	objects["Chair"]["sound"]["hir"]  = ["che", "a"]

	objects["Pillow"]["langs"]["hir"] = ["ま", "く", "ら"]
	objects["Pillow"]["sound"]["hir"] = ["ma", "ku", "ra"]

	objects["Couch"]["langs"]["hir"]  = ["そ", "ふ", "ぁ"]
	objects["Couch"]["sound"]["hir"]  = ["so", "fa"]

	objects["Rug"]["langs"]["hir"]    = ["ら", "ぐ"]
	objects["Rug"]["sound"]["hir"]    = ["ra", "gu"]

	objects["Lamp"]["langs"]["hir"]   = ["ら", "ん", "ぷ"]
	objects["Lamp"]["sound"]["hir"]   = ["ran", "pu"]
	
	objects["Alarm"]["langs"]["hir"]    = ["あ", "ら", "ー", "む"]
	objects["Alarm"]["sound"]["hir"]    = ["a", "ra", "mu"]

	objects["Knitting"]["langs"]["hir"] = ["あ", "み", "も", "の"]
	objects["Knitting"]["sound"]["hir"] = ["a", "mi", "mo", "no"]

	objects["Mirror"]["langs"]["hir"]   = ["み", "ら", "ー"]
	objects["Mirror"]["sound"]["hir"]   = ["mi", "ra"]

	objects["Desk"]["langs"]["hir"]     = ["つ", "く", "え"]
	objects["Desk"]["sound"]["hir"]     = ["tsu", "ku", "e"]

	objects["Shelf"]["langs"]["hir"]    = ["た", "な"]
	objects["Shelf"]["sound"]["hir"]    = ["ta", "na"]

	return objects
