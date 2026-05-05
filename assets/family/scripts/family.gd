extends Node

# Function to load family words and their scenes/sounds
func load_family():
	var family = {
		"Father": {
			"langs": [["Father"], ["Vader"], ["أب"], ["Otōsan"], ["Padre"], ["Ubawo"], ["Ubaba"]],
			"scene": preload("res://assets/family/scenes/Father.tscn"),
			"sound": {
				"en": ["fa", "ther"],
				"af": ["va", "der"],
				"ar": ["ab"],
				"jp": ["o", "tō", "san"],
				"es": ["pa", "dre"],
				"xh": ["u", "ba", "wo"],
				"zu": ["u", "ba", "ba"]
			}
		},
		"Mother": {
			"langs": [["Mother"], ["Moeder"], ["أم"], ["Okāsan"], ["Madre"], ["Umama"], ["Umama"]],
			"scene": preload("res://assets/family/scenes/Mother.tscn"),
			"sound": {
				"en": ["mo", "ther"],
				"af": ["moe", "der"],
				"ar": ["umm"],
				"jp": ["o", "kā", "san"],
				"es": ["ma", "dre"],
				"xh": ["u", "ma", "ma"],
				"zu": ["u", "ma", "ma"]
			}
		},
		"Brother": {
			"langs": [["Brother"], ["Broer"], ["أخ"], ["Oniisan"], ["Hermano"], ["Umfowethu"], ["Umfowethu"]],
			"scene": preload("res://assets/family/scenes/Brother.tscn"),
			"sound": {
				"en": ["bro", "ther"],
				"af": ["broer"],
				"ar": ["akh"],
				"jp": ["o", "nii", "san"],
				"es": ["her", "ma", "no"],
				"xh": ["um", "fo", "we", "thu"],
				"zu": ["um", "fo", "we", "thu"]
			}
		},
		"Sister": {
			"langs": [["Sister"], ["Suster"], ["أخت"], ["Oneesan"], ["Hermana"], ["Usisi"], ["Usisi"]],
			"scene": preload("res://assets/family/scenes/Sister.tscn"),
			"sound": {
				"en": ["sis", "ter"],
				"af": ["sus", "ter"],
				"ar": ["ukht"],
				"jp": ["o", "nee", "san"],
				"es": ["her", "ma", "na"],
				"xh": ["u", "si", "si"],
				"zu": ["u", "si", "si"]
			}
		},
		"Son": {
			"langs": [["Son"], ["Seun"], ["ابن"], ["Musuko"], ["Hijo"], ["Indodana"], ["Indodana"]],
			"scene": preload("res://assets/family/scenes/Son.tscn"),
			"sound": {
				"en": ["son"],
				"af": ["seun"],
				"ar": ["ibn"],
				"jp": ["mu", "su", "ko"],
				"es": ["hi", "jo"],
				"xh": ["in", "do", "da", "na"],
				"zu": ["in", "do", "da", "na"]
			}
		},
		"Daughter": {
			"langs": [["Daughter"], ["Dogter"], ["ابنة"], ["Musume"], ["Hija"], ["Indodakazi"], ["Indodakazi"]],
			"scene": preload("res://assets/family/scenes/Daughter.tscn"),
			"sound": {
				"en": ["dau", "ghter"],
				"af": ["dog", "ter"],
				"ar": ["ibnah"],
				"jp": ["mu", "su", "me"],
				"es": ["hi", "ja"],
				"xh": ["in", "do", "da", "ka", "zi"],
				"zu": ["in", "do", "da", "ka", "zi"]
			}
		},
		"Uncle": {
			"langs": [["Uncle"], ["Oom"], ["عم"], ["Ojisan"], ["Tío"], ["Umkhulu"], ["Umkhulu"]],
			"scene": preload("res://assets/family/scenes/Uncle.tscn"),
			"sound": {
				"en": ["un", "cle"],
				"af": ["oom"],
				"ar": ["amm"],
				"jp": ["o", "ji", "san"],
				"es": ["tí", "o"],
				"xh": ["um", "khu", "lu"],
				"zu": ["um", "khu", "lu"]
			}
		},
		"Aunt": {
			"langs": [["Aunt"], ["Tante"], ["عمة"], ["Obasan"], ["Tía"], ["Ugogo"], ["Ugogo"]],
			"scene": preload("res://assets/family/scenes/Aunt.tscn"),
			"sound": {
				"en": ["aunt"],
				"af": ["tan", "te"],
				"ar": ["ammah"],
				"jp": ["o", "ba", "san"],
				"es": ["tí", "a"],
				"xh": ["u", "go", "go"],
				"zu": ["u", "go", "go"]
			}
		},
		"Nephew": {
			"langs": [["Nephew"], ["Neef"], ["ابن الأخ"], ["Oi"], ["Sobrino"], ["Umzala"], ["Umzala"]],
			"scene": preload("res://assets/family/scenes/Nephew.tscn"),
			"sound": {
				"en": ["nep", "hew"],
				"af": ["neef"],
				"ar": ["ibn", "al", "akh"],
				"jp": ["oi"],
				"es": ["so", "bri", "no"],
				"xh": ["um", "za", "la"],
				"zu": ["um", "za", "la"]
			}
		},
		"Niece": {
			"langs": [["Niece"], ["Niggie"], ["ابنة الأخ"], ["Mei"], ["Sobrina"], ["Umzala"], ["Umzala"]],
			"scene": preload("res://assets/family/scenes/Niece.tscn"),
			"sound": {
				"en": ["niece"],
				"af": ["nig", "gie"],
				"ar": ["ibnat", "al", "akh"],
				"jp": ["mei"],
				"es": ["so", "bri", "na"],
				"xh": ["um", "za", "la"],
				"zu": ["um", "za", "la"]
			}
		},
		
			"Grandfather": {
				"langs": [["Grandfather"], ["Oupa"], ["جد"], ["Ojiisan"], ["Abuelo"], ["Ugogo"], ["Ugogo"]],
				"scene": preload("res://assets/family/scenes/Grandfather.tscn"),
				"sound": {
					"en": ["grand", "fa", "ther"],
					"af": ["ou", "pa"],
					"ar": ["jadd"],
					"jp": ["o", "jii", "san"],
					"es": ["a", "bue", "lo"],
					"xh": ["u", "go", "go"],
					"zu": ["u", "go", "go"]
				}
			},

			"Grandmother": {
				"langs": [["Grandmother"], ["Ouma"], ["جدة"], ["Obaasan"], ["Abuela"], ["Ugogo"], ["Ugogo"]],
				"scene": preload("res://assets/family/scenes/Grandmother.tscn"),
				"sound": {
					"en": ["grand", "mo", "ther"],
					"af": ["ou", "ma"],
					"ar": ["jaddah"],
					"jp": ["o", "bā", "san"],
					"es": ["a", "bue", "la"],
					"xh": ["u", "go", "go"],
					"zu": ["u", "go", "go"]
				}
			},

			"Cousin": {
				"langs": [["Cousin"], ["Neef"], ["ابن عم"], ["Itoko"], ["Primo"], ["Umzala"], ["Umzala"]],
				"scene": preload("res://assets/family/scenes/Cousin.tscn"),
				"sound": {
					"en": ["cous", "in"],
					"af": ["neef"],
					"ar": ["ibn", "amm"],
					"jp": ["i", "to", "ko"],
					"es": ["pri", "mo"],
					"xh": ["um", "za", "la"],
					"zu": ["um", "za", "la"]
				}
			},

			"First Cousin": {
				"langs": [["First", "Cousin"], ["Eerste Neef"], ["ابن عم أول"], ["Itoko"], ["Primo"], ["Umzala"], ["Umzala"]],
				"scene": preload("res://assets/family/scenes/FirstCousin.tscn"),
				"sound": {
					"en": ["first", "cous", "in"],
					"af": ["eer", "ste", "neef"],
					"ar": ["ibn", "amm", "awwal"],
					"jp": ["i", "to", "ko"],
					"es": ["pri", "mo", "her", "ma", "no"],
					"xh": ["um", "za", "la"],
					"zu": ["um", "za", "la"]
				}
			},

			"Second Cousin": {
				"langs": [["Second", "Cousin"], ["Tweede Neef"], ["ابن عم ثاني"], ["Hatoko"], ["Primo"], ["Umzala"], ["Umzala"]],
				"scene": preload("res://assets/family/scenes/SecondCousin.tscn"),
				"sound": {
					"en": ["sec", "ond", "cous", "in"],
					"af": ["twee", "de", "neef"],
					"ar": ["ibn", "amm", "thani"],
					"jp": ["ha", "to", "ko"],
					"es": ["pri", "mo", "se", "gun", "do"],
					"xh": ["um", "za", "la"],
					"zu": ["um", "za", "la"]
				}
			},

			"Father-in-law": {
				"langs": [["Father", "in", "law"], ["Skoonvader"], ["حمو"], ["Giri no chichi"], ["Suegro"], ["Umalume"], ["Umalume"]],
				"scene": preload("res://assets/family/scenes/FatherInLaw.tscn"),
				"sound": {
					"en": ["fa", "ther", "in", "law"],
					"af": ["skoon", "va", "der"],
					"ar": ["hamu"],
					"jp": ["gi", "ri", "no", "chi", "chi"],
					"es": ["sue", "gro"],
					"xh": ["u", "ma", "lu", "me"],
					"zu": ["u", "ma", "lu", "me"]
				}
			},

			"Mother-in-law": {
				"langs": [["Mother", "in", "law"], ["Skoontjie"], ["حمات"], ["Giri no haha"], ["Suegra"], ["Ugogo"], ["Ugogo"]],
				"scene": preload("res://assets/family/scenes/MotherInLaw.tscn"),
				"sound": {
					"en": ["mo", "ther", "in", "law"],
					"af": ["skoon", "tjie"],
					"ar": ["hamah"],
					"jp": ["gi", "ri", "no", "ha", "ha"],
					"es": ["sue", "gra"],
					"xh": ["u", "go", "go"],
					"zu": ["u", "go", "go"]
				}
			},

			"Brother-in-law": {
				"langs": [["Brother", "in", "law"], ["Swaer"], ["صهر"], ["Giri no ani"], ["Cuñado"], ["Umalume"], ["Umalume"]],
				"scene": preload("res://assets/family/scenes/BrotherInLaw.tscn"),
				"sound": {
					"en": ["bro", "ther", "in", "law"],
					"af": ["swaer"],
					"ar": ["sihr"],
					"jp": ["gi", "ri", "no", "a", "ni"],
					"es": ["cu", "ña", "do"],
					"xh": ["u", "ma", "lu", "me"],
					"zu": ["u", "ma", "lu", "me"]
				}
			},

			"Sister-in-law": {
				"langs": [["Sister", "in", "law"], ["Skoon-suster"], ["سلفة"], ["Giri no ane"], ["Cuñada"], ["Udadewethu"], ["Udadewethu"]],
				"scene": preload("res://assets/family/scenes/SisterInLaw.tscn"),
				"sound": {
					"en": ["sis", "ter", "in", "law"],
					"af": ["skoon", "sus", "ter"],
					"ar": ["sulfa"],
					"jp": ["gi", "ri", "no", "a", "ne"],
					"es": ["cu", "ña", "da"],
					"xh": ["u", "da", "de", "we", "thu"],
					"zu": ["u", "da", "de", "we", "thu"]
				}
			}
		}

	return family
