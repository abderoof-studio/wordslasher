extends Resource
class_name ClothingLoader

func load_clothing():
	var clothing = {

		"Bag": {
			"langs": [["Bag"], ["Sak"], ["حقيبة"], ["Kaban"], ["Bolsa"], ["Isikhwama"], ["Isikhwama"]],
			"scene": preload("res://assets/clothing/scenes/Bag.tscn"),
			"sound": {
				"en": ["b", "ag"],
				"af": ["s", "ak"],
				"ar": ["ha", "qi", "ba"],
				"jp": ["ka", "ban"],
				"es": ["bol", "sa"],
				"xh": ["is", "ikh", "wama"],
				"zu": ["is", "ikh", "wama"]
			}
		},

		"Beanie": {
			"langs": [["Beanie"], ["Muts"], ["قبعة"], ["Nitto"], ["Gorro"], ["Imbhulali"], ["Imbhulali"]],
			"scene": preload("res://assets/clothing/scenes/Beanie.tscn"),
			"sound": {
				"en": ["bea", "nie"],
				"af": ["muts"],
				"ar": ["qu", "b'a"],
				"jp": ["ni", "tto"],
				"es": ["go", "rro"],
				"xh": ["im", "bhu", "la", "li"],
				"zu": ["im", "bhu", "la", "li"]
			}
		},

		"Boot": {
			"langs": [["Boot"], ["Stewel"], ["جزمة"], ["Butsu"], ["Bota"], ["Ibhutsi"], ["Ibhutsi"]],
			"scene": preload("res://assets/clothing/scenes/Boot.tscn"),
			"sound": {
				"en": ["b", "oot"],
				"af": ["st", "ewel"],
				"ar": ["jaz", "ma"],
				"jp": ["bu", "tsu"],
				"es": ["bo", "ta"],
				"xh": ["i", "bhu", "tsi"],
				"zu": ["i", "bhu", "tsi"]
			}
		},

		"Bow": {
			"langs": [["Bow"], ["Strik"], ["ربطة"], ["Ribon"], ["Lazo"], ["Umtya"], ["Umtya"]],
			"scene": preload("res://assets/clothing/scenes/Bow.tscn"),
			"sound": {
				"en": ["b", "ow"],
				"af": ["strik"],
				"ar": ["rib", "ta"],
				"jp": ["ri", "bon"],
				"es": ["la", "zo"],
				"xh": ["um", "tya"],
				"zu": ["um", "tya"]
			}
		},

		"Brush": {
			"langs": [["Brush"], ["Borsel"], ["فرشاة"], ["Burashi"], ["Cepillo"], ["Ibrashi"], ["Ibrashi"]],
			"scene": preload("res://assets/clothing/scenes/Brush.tscn"),
			"sound": {
				"en": ["br", "ush"],
				"af": ["bor", "sel"],
				"ar": ["far", "sha"],
				"jp": ["bu", "ra", "shi"],
				"es": ["ce", "pi", "llo"],
				"xh": ["i", "bra", "shi"],
				"zu": ["i", "bra", "shi"]
			}
		},

		"Dress": {
			"langs": [["Dress"], ["Kleed"], ["فستان"], ["Doresu"], ["Vestido"], ["Ingubo"], ["Ingubo"]],
			"scene": preload("res://assets/clothing/scenes/Dress.tscn"),
			"sound": {
				"en": ["dr", "ess"],
				"af": ["kleed"],
				"ar": ["fis", "tan"],
				"jp": ["do", "re", "su"],
				"es": ["ve", "sti", "do"],
				"xh": ["in", "gu", "bo"],
				"zu": ["in", "gu", "bo"]
			}
		},

		"Glasses": {
			"langs": [["Glasses"], ["Bril"], ["نظارة"], ["Megane"], ["Gafas"], ["Iiglasi"], ["Iiglasi"]],
			"scene": preload("res://assets/clothing/scenes/Glasses.tscn"),
			"sound": {
				"en": ["gla", "sses"],
				"af": ["bril"],
				"ar": ["na", "dha", "ra"],
				"jp": ["me", "ga", "ne"],
				"es": ["ga", "fas"],
				"xh": ["ii", "gla", "si"],
				"zu": ["ii", "gla", "si"]
			}
		},

		"Hat": {
			"langs": [["Hat"], ["Hoed"], ["قبعة"], ["Boushi"], ["Sombrero"], ["Ihatshi"], ["Ihatshi"]],
			"scene": preload("res://assets/clothing/scenes/Hat.tscn"),
			"sound": {
				"en": ["h", "at"],
				"af": ["hoed"],
				"ar": ["qu", "ba"],
				"jp": ["bo", "u", "shi"],
				"es": ["so", "mbr", "ero"],
				"xh": ["i", "hat", "shi"],
				"zu": ["i", "hat", "shi"]
			}
		},

		"Jacket": {
			"langs": [["Jacket"], ["Baadjie"], ["سترة"], ["Jaketto"], ["Chaqueta"], ["Ijacketi"], ["Ijacketi"]],
			"scene": preload("res://assets/clothing/scenes/Jacket.tscn"),
			"sound": {
				"en": ["ja", "cket"],
				"af": ["baad", "jie"],
				"ar": ["si", "tra"],
				"jp": ["ja", "ke", "tto"],
				"es": ["cha", "que", "ta"],
				"xh": ["i", "ja", "ke", "ti"],
				"zu": ["i", "ja", "ke", "ti"]
			}
		},

		"Shirt": {
			"langs": [["Shirt"], ["hemp"], ["قميص"], ["Shatsu"], ["Camisa"], ["Ihembe"], ["Ihembe"]],
			"scene": preload("res://assets/clothing/scenes/Shirt.tscn"),
			"sound": {
				"en": ["sh", "irt"],
				"af": ["hemp"],
				"ar": ["qa", "mis"],
				"jp": ["sha", "tsu"],
				"es": ["ca", "mi", "sa"],
				"xh": ["i", "hem", "be"],
				"zu": ["i", "hem", "be"]
			}
		},

		"Shoe": {
			"langs": [["Shoe"], ["Skoen"], ["حذاء"], ["Kutsu"], ["Zapato"], ["Ithayi"], ["Ithayi"]],
			"scene": preload("res://assets/clothing/scenes/Shoe.tscn"),
			"sound": {
				"en": ["sh", "oe"],
				"af": ["skoen"],
				"ar": ["hi", "dha"],
				"jp": ["ku", "tsu"],
				"es": ["za", "pa", "to"],
				"xh": ["i", "tha", "yi"],
				"zu": ["i", "tha", "yi"]
			}
		},

		"Watch": {
			"langs": [["Watch"], ["Horlosie"], ["ساعة"], ["Tokei"], ["Reloj"], ["Iiwotshi"], ["Iiwotshi"]],
			"scene": preload("res://assets/clothing/scenes/Watch.tscn"),
			"sound": {
				"en": ["wa", "tch"],
				"af": ["hor", "lo", "sie"],
				"ar": ["sa", "a"],
				"jp": ["to", "ke", "i"],
				"es": ["re", "loj"],
				"xh": ["ii", "wo", "tshi"],
				"zu": ["ii", "wo", "tshi"]
			}
		}
	}

	return clothing
