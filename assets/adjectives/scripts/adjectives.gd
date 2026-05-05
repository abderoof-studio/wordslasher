extends Node

# Function to load adjective words and their scenes/sounds
func load_adjectives():
	var adjectives = {
		"Big": {
			"langs": [["Big"], ["كبير"], ["Kabir"], ["おおきい"], ["Ōkii"], ["Grande"]],
			"scene": preload("res://assets/adjectives/scenes/Big.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Big.wav",
				"res://assets/adjectives/sound/Big Ara.WAV",
				"res://assets/adjectives/sound/Big Jp.WAV",
				"res://assets/adjectives/sound/Big Spa.WAV"
			]
		},

		"Small": {
			"langs": [["Small"], ["صغير"], ["Saghir"], ["ちいさい"], ["Chiisai"], ["Pequeño"]],
			"scene": preload("res://assets/adjectives/scenes/Small.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Small.wav",
				"res://assets/adjectives/sound/Small Ara.WAV",
				"res://assets/adjectives/sound/Small Jp.WAV",
				"res://assets/adjectives/sound/Small Spa.WAV"
			]
		},

		"Fast": {
			"langs": [["Fast"], ["سريع"], ["Sari‘"], ["はやい"], ["Hayai"], ["Rápido"]],
			"scene": preload("res://assets/adjectives/scenes/Fast.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Fast.wav",
				"res://assets/adjectives/sound/Fast Ara.WAV",
				"res://assets/adjectives/sound/Fast Jp.WAV",
				"res://assets/adjectives/sound/Fast Spa.WAV"
			]
		},

		"Slow": {
			"langs": [["Slow"], ["بطيء"], ["Bati’"], ["おそい"], ["Osoi"], ["Lento"]],
			"scene": preload("res://assets/adjectives/scenes/Slow.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Slow.wav",
				"res://assets/adjectives/sound/Slow Ara.WAV",
				"res://assets/adjectives/sound/Slow Jp.WAV",
				"res://assets/adjectives/sound/Slow Spa.WAV"
			]
		},

		"Hot": {
			"langs": [["Hot"], ["حار"], ["Har"], ["あつい"], ["Atsui"], ["Caliente"]],
			"scene": preload("res://assets/adjectives/scenes/Hot.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Hot.wav",
				"res://assets/adjectives/sound/Hot Ara.WAV",
				"res://assets/adjectives/sound/Hot Jp.WAV",
				"res://assets/adjectives/sound/Hot Spa.WAV"
			]
		},

		"Cold": {
			"langs": [["Cold"], ["بارد"], ["Barid"], ["つめたい"], ["Tsumetai"], ["Frío"]],
			"scene": preload("res://assets/adjectives/scenes/Cold.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Cold.wav",
				"res://assets/adjectives/sound/Cold Ara.WAV",
				"res://assets/adjectives/sound/Cold Jp.WAV",
				"res://assets/adjectives/sound/Cold Spa.WAV"
			]
		},

		"Clean": {
			"langs": [["Clean"], ["نظيف"], ["Nadhif"], ["きれい"], ["Kirei"], ["Limpio"]],
			"scene": preload("res://assets/adjectives/scenes/Clean.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Clean.wav",
				"res://assets/adjectives/sound/Clean Ara.WAV",
				"res://assets/adjectives/sound/Clean Jp.WAV",
				"res://assets/adjectives/sound/Clean Spa.WAV"
			]
		},

		"Dirty": {
			"langs": [["Dirty"], ["متسخ"], ["Mutasikh"], ["きたない"], ["Kitanai"], ["Sucio"]],
			"scene": preload("res://assets/adjectives/scenes/Dirty.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Dirty.wav",
				"res://assets/adjectives/sound/Dirty Ara.WAV",
				"res://assets/adjectives/sound/Dirty Jp.WAV",
				"res://assets/adjectives/sound/Dirty Spa.WAV"
			]
		},
		"Short": {
			"langs": [["Short"], ["قصير"], ["Qasir"], ["みじかい"], ["Mijikai"], ["Corto"]],
			"scene": preload("res://assets/adjectives/scenes/Short.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Short.wav",
				"res://assets/adjectives/sound/Short Ara.WAV",
				"res://assets/adjectives/sound/Short Jp.WAV",
				"res://assets/adjectives/sound/Short Spa.WAV"
			]
		},

		"Tall": {
			"langs": [["Tall"], ["طويل"], ["Tawil"], ["せがたかい"], ["Segatakai"], ["Alto"]],
			"scene": preload("res://assets/adjectives/scenes/Tall.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Tall.wav",
				"res://assets/adjectives/sound/Tall Ara.WAV",
				"res://assets/adjectives/sound/Tall Jp.WAV",
				"res://assets/adjectives/sound/Tall Spa.WAV"
			]
		},

		"Heavy": {
			"langs": [["Heavy"], ["ثقيل"], ["Thaqil"], ["おもい"], ["Omoi"], ["Pesado"]],
			"scene": preload("res://assets/adjectives/scenes/Heavy.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Heavy.wav",
				"res://assets/adjectives/sound/Heavy Ara.WAV",
				"res://assets/adjectives/sound/Heavy Jp.WAV",
				"res://assets/adjectives/sound/Heavy Spa.WAV"
			]
		},

		"Light": {
			"langs": [["Light"], ["خفيف"], ["Khafif"], ["かるい"], ["Karui"], ["Ligero"]],
			"scene": preload("res://assets/adjectives/scenes/Light.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Light.wav",
				"res://assets/adjectives/sound/Light Ara.WAV",
				"res://assets/adjectives/sound/Light Jp.WAV",
				"res://assets/adjectives/sound/Light Spa.WAV"
			]
		},

		"Hard": {
			"langs": [["Hard"], ["صعب"], ["Sa‘b"], ["かたい"], ["Katai"], ["Duro"]],
			"scene": preload("res://assets/adjectives/scenes/Hard.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Hard.wav",
				"res://assets/adjectives/sound/Hard Ara.WAV",
				"res://assets/adjectives/sound/Hard Jp.WAV",
				"res://assets/adjectives/sound/Hard Spa.WAV"
			]
		},

		"Soft": {
			"langs": [["Soft"], ["ناعم"], ["Na‘im"], ["やわらかい"], ["Yawarakai"], ["Suave"]],
			"scene": preload("res://assets/adjectives/scenes/Soft.tscn"),
			"sound": [
				"res://assets/adjectives/sound/Soft.wav",
				"res://assets/adjectives/sound/Soft Ara.WAV",
				"res://assets/adjectives/sound/Soft Jp.WAV",
				"res://assets/adjectives/sound/Soft Spa.WAV"
			]
		}
	}
	
	return adjectives
