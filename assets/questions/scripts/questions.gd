func load_questions():
	var questions = {

	"How": {
		"langs": [["How"], ["Hoe"], ["Kayfa"], ["كيف"], ["Dō"], ["どう"], ["Cómo"], ["Kanjani"], ["Kanjani"]],
		"scene": preload("res://assets/questions/scenes/How.tscn"),
		"sound": {
			"en": ["how"],
			"af": ["hoe"],
			"ar": ["kay", "fa"],
			"jp": ["do"],
			"es": ["co", "mo"],
			"xh": ["kan", "ja", "ni"],
			"zu": ["kan", "ja", "ni"]
		}
	},

	"Where": {
		"langs": [["Where"], ["Waar"], ["Ayna"], ["أين"], ["Doko"], ["どこ"], ["Dónde"], ["Kuphi"], ["Kuphi"]],
		"scene": preload("res://assets/questions/scenes/Where.tscn"),
		"sound": {
			"en": ["where"],
			"af": ["waar"],
			"ar": ["ay", "na"],
			"jp": ["do", "ko"],
			"es": ["dón", "de"],
			"xh": ["ku", "phi"],
			"zu": ["ku", "phi"]
		}
	},

	"When": {
		"langs": [["When"], ["Wanneer"], ["Mataa"], ["متى"], ["Itsu"], ["い", "つ"], ["Cuándo"], ["Nini"], ["Nini"]],
		"scene": preload("res://assets/questions/scenes/When.tscn"),
		"sound": {
			"en": ["when"],
			"af": ["wan", "neer"],
			"ar": ["ma", "ta"],
			"jp": ["i", "tsu"],
			"es": ["cuán", "do"],
			"xh": ["ni", "ni"],
			"zu": ["ni", "ni"]
		}
	},

	"What": {
		"langs": [["What"], ["Wat"], ["Ma dha"], ["ما", "ذا"], ["Nani"], ["な", "に"], ["Qué"], ["Yintoni"], ["Yintoni"]],
		"scene": preload("res://assets/questions/scenes/What.tscn"),
		"sound": {
			"en": ["what"],
			"af": ["wat"],
			"ar": ["ma", "dha"],
			"jp": ["na", "ni"],
			"es": ["qué"],
			"xh": ["yin", "to", "ni"],
			"zu": ["yin", "to", "ni"]
		}
	},

	"Who": {
		"langs": [["Who"], ["Wie"], ["Man"], ["من"], ["Dare"], ["だ", "れ"], ["Quién"], ["Ngubani"], ["Ngubani"]],
		"scene": preload("res://assets/questions/scenes/Who.tscn"),
		"sound": {
			"en": ["who"],
			"af": ["wie"],
			"ar": ["man"],
			"jp": ["da", "re"],
			"es": ["qui", "én"],
			"xh": ["ngu", "ba", "ni"],
			"zu": ["ngu", "ba", "ni"]
		}
	},

	"Why": {
		"langs": [["Why"], ["Waarom"], ["Limadha"], ["لماذا"], ["Naze"], ["な", "ぜ"], ["Por", "qué"], ["Kutheni"], ["Kutheni"]],
		"scene": preload("res://assets/questions/scenes/Why.tscn"),
		"sound": {
			"en": ["why"],
			"af": ["waar", "om"],
			"ar": ["li", "ma", "dha"],
			"jp": ["na", "ze"],
			"es": ["por", "qué"],
			"xh": ["ku", "the", "ni"],
			"zu": ["ku", "the", "ni"]
		}
	},

	"Which": {
		"langs": [["Which"], ["Watter"], ["Ayy"], ["أي"], ["Dore"], ["ど", "れ"], ["Cuál"], ["Yeyiphi"], ["Yeyiphi"]],
		"scene": preload("res://assets/questions/scenes/Which.tscn"),
		"sound": {
			"en": ["which"],
			"af": ["wat", "ter"],
			"ar": ["ay", "y"],
			"jp": ["do", "re"],
			"es": ["cuál"],
			"xh": ["ye", "yi", "phi"],
			"zu": ["ye", "yi", "phi"]
		}
	},

	"Whose": {
		"langs": [["Whose"], ["Wie", "se"], ["Li man"], ["لِمن"], ["Dare no"], ["だ", "れ", "の"], ["De", "quién"], ["Ngubani"], ["Ngubani"]],
		"scene": preload("res://assets/questions/scenes/Whose.tscn"),
		"sound": {
			"en": ["whose"],
			"af": ["wie", "se"],
			"ar": ["li", "man"],
			"jp": ["da", "re", "no"],
			"es": ["de", "quién"],
			"xh": ["ngu", "ba", "ni"],
			"zu": ["ngu", "ba", "ni"]
		}
	}
	}

	return questions
