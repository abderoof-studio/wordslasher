extends Resource
class_name EmotionLoader

# Function to load emotion assets
func load_emotions():
	var emotions = {
		"Happy": {
			"langs": [["Happy"], ["Gelukkig"], ["سعيد"], ["Ureshii"], ["Feliz"], ["Uvuyekile"], ["Jabulile"]],
			"scene": preload("res://assets/emotions/scenes/Happy.tscn"),
			"sound": {
				"en": ["hap", "py"],
				"af": ["ge", "luk", "kig"],
				"ar": ["sa", "ʿid"],
				"jp": ["u", "re", "shi", "i"],
				"es": ["fe", "liz"],
				"xh": ["u", "vu", "ye", "ki", "le"],
				"zu": ["ja", "bu", "li", "le"]
			}
		},
		"Sad": {
			"langs": [["Sad"], ["Hartseer"], ["حزين"], ["Kanashii"], ["Triste"], ["Dukile"], ["Dabukile"]],
			"scene": preload("res://assets/emotions/scenes/Sad.tscn"),
			"sound": {
				"en": ["s", "ad"],
				"af": ["hart", "seer"],
				"ar": ["ha", "zin"],
				"jp": ["ka", "na", "shi", "i"],
				"es": ["tris", "te"],
				"xh": ["du", "ki", "le"],
				"zu": ["da", "bu", "ki", "le"]
			}
		},
		"Angry": {
			"langs": [["Angry"], ["Kwaad"], ["غضبان"], ["Okotteiru"], ["Enojado"], ["Casukile"], ["Casukile"]],
			"scene": preload("res://assets/emotions/scenes/Angry.tscn"),
			"sound": {
				"en": ["an", "gry"],
				"af": ["kwaad"],
				"ar": ["gha", "ḍ", "ban"],
				"jp": ["o", "ko", "tte", "i", "ru"],
				"es": ["e", "no", "ja", "do"],
				"xh": ["ca", "su", "ki", "le"],
				"zu": ["ca", "su", "ki", "le"]
			}
		},
		"Surprised": {
			"langs": [["Surprised"], ["Verrassing"], ["مندهش"], ["Odoroita"], ["Sorprendido"], ["Mangalekile"], ["Mangalekile"]],
			"scene": preload("res://assets/emotions/scenes/Surprised.tscn"),
			"sound": {
				"en": ["sur", "prised"],
				"af": ["ver", "ras", "sing"],
				"ar": ["mun", "da", "hish"],
				"jp": ["o", "do", "roi", "ta"],
				"es": ["sor", "pren", "di", "do"],
				"xh": ["ma", "nga", "le", "ki", "le"],
				"zu": ["ma", "nga", "le", "ki", "le"]
			}
		},
		"Scared": {
			"langs": [["Scared"], ["Bang"], ["خائف"], ["Kowai"], ["Asustado"], ["Soyikile"], ["Soyikile"]],
			"scene": preload("res://assets/emotions/scenes/Scared.tscn"),
			"sound": {
				"en": ["sc", "ared"],
				"af": ["bang"],
				"ar": ["kha", "ʾi", "f"],
				"jp": ["ko", "wa", "i"],
				"es": ["a", "sus", "ta", "do"],
				"xh": ["so", "yi", "ki", "le"],
				"zu": ["so", "yi", "ki", "le"]
			}
		},
		"Tired": {
			"langs": [["Tired"], ["Moeg"], ["تعبان"], ["Tsukareta"], ["Cansado"], ["Dikhatshisiwe"], ["Dikhatshisiwe"]],
			"scene": preload("res://assets/emotions/scenes/Tired.tscn"),
			"sound": {
				"en": ["ti", "red"],
				"af": ["moeg"],
				"ar": ["ta", "ʿ", "ban"],
				"jp": ["tsu", "ka", "re", "ta"],
				"es": ["can", "sa", "do"],
				"xh": ["di", "khat", "shi", "si", "we"],
				"zu": ["di", "khat", "shi", "si", "we"]
			}
		},
		"Excited": {
			"langs": [["Excited"], ["Opgewonde"], ["متحمس"], ["Wakuwaku"], ["Emocionado"], ["Jabule"], ["Jabule"]],
			"scene": preload("res://assets/emotions/scenes/Excited.tscn"),
			"sound": {
				"en": ["ex", "cit", "ed"],
				"af": ["op", "ge", "won", "de"],
				"ar": ["mu", "ta", "ḥam", "mis"],
				"jp": ["wa", "ku", "wa", "ku"],
				"es": ["e", "mo", "cio", "na", "do"],
				"xh": ["ja", "bu", "le"],
				"zu": ["ja", "bu", "le"]
			}
		},
		"Calm": {
			"langs": [["Calm"], ["Kalm"], ["هادئ"], ["Odayaka"], ["Calmo"], ["Thule"], ["Thule"]],
			"scene": preload("res://assets/emotions/scenes/Calm.tscn"),
			"sound": {
				"en": ["c", "alm"],
				"af": ["kalm"],
				"ar": ["ha", "diʾ"],
				"jp": ["o", "da", "ya", "ka"],
				"es": ["cal", "mo"],
				"xh": ["thu", "le"],
				"zu": ["thu", "le"]
			}
		},
		"Confused": {
			"langs": [["Confused"], ["Verward"], ["مربك"], ["Mayotteiru"], ["Confundido"], ["Didekile"], ["Didekile"]],
			"scene": preload("res://assets/emotions/scenes/Confused.tscn"),
			"sound": {
				"en": ["con", "fused"],
				"af": ["ver", "ward"],
				"ar": ["mur", "ta", "bik"],
				"jp": ["ma", "yo", "tte", "i", "ru"],
				"es": ["con", "fun", "di", "do"],
				"xh": ["di", "de", "ki", "le"],
				"zu": ["di", "de", "ki", "le"]
			}
		},
		"Bored": {
			"langs": [["Bored"], ["Verveeld"], ["ملان"], ["Taikutsu"], ["Aburrido"], ["Dikhatshisiwe"], ["Dikhatshisiwe"]],
			"scene": preload("res://assets/emotions/scenes/Bored.tscn"),
			"sound": {
				"en": ["bored"],
				"af": ["ver", "veeld"],
				"ar": ["ma", "lan"],
				"jp": ["tai", "ku", "tsu"],
				"es": ["a", "bur", "ri", "do"],
				"xh": ["di", "khat", "shi", "si", "we"],
				"zu": ["di", "khat", "shi", "si", "we"]
			}
		},
		"Proud": {
			"langs": [["Proud"], ["Trots"], ["فخور"], ["Hokorashii"], ["Orgulloso"], ["Zikhululekile"], ["Zikhululekile"]],
			"scene": preload("res://assets/emotions/scenes/Proud.tscn"),
			"sound": {
				"en": ["proud"],
				"af": ["trots"],
				"ar": ["fa", "khur"],
				"jp": ["ho", "ko", "ra", "shi", "i"],
				"es": ["or", "gu", "llo", "so"],
				"xh": ["zi", "khu", "lu", "le", "ku", "le"],
				"zu": ["zi", "khu", "lu", "le", "ku", "le"]
			}
		},
		"Embarrassed": {
			"langs": [["Embarrassed"], ["Verlore"], ["محرج"], ["Hazukashii"], ["Avergonzado"], ["Zithwele"], ["Zithwele"]],
			"scene": preload("res://assets/emotions/scenes/Embarrassed.tscn"),
			"sound": {
				"en": ["em", "bar", "rassed"],
				"af": ["ver", "lo", "re"],
				"ar": ["mu", "ḥ", "raj"],
				"jp": ["ha", "zu", "ka", "shi", "i"],
				"es": ["a", "ver", "gon", "za", "do"],
				"xh": ["zi", "thwe", "le"],
				"zu": ["zi", "thwe", "le"]
			}
		}
	}
	return emotions
