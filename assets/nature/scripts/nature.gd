extends Resource
class_name NatureLoader

# Function to load nature assets
func load_nature():
	var nature = {

		"Cloud": {
			"langs": [["Cloud"], ["Wolk"], ["Sahaba"], ["سحابة"], ["Kumo"], ["く", "も"], ["Nube"], ["Ilifu"], ["Ilifu"]],
			"scene": preload("res://assets/nature/scenes/Cloud.tscn"),
			"sound": {
				"en": ["cloud"],
				"af": ["wolk"],
				"ar": ["sa", "ha", "ba"],
				"jp": ["ku", "mo"],
				"es": ["nu", "be"],
				"xh": ["i", "li", "fu"],
				"zu": ["i", "li", "fu"]
			}
		},

		"Fire": {
			"langs": [["Fire"], ["Vuur"], ["Nar"], ["نار"], ["Hi"], ["ひ"], ["Fuego"], ["Um", "lilo"], ["Um", "lilo"]],
			"scene": preload("res://assets/nature/scenes/Fire.tscn"),
			"sound": {
				"en": ["fire"],
				"af": ["vuur"],
				"ar": ["na", "r"],
				"jp": ["hi"],
				"es": ["fue", "go"],
				"xh": ["um", "li", "lo"],
				"zu": ["um", "li", "lo"]
			}
		},

		"Lightning": {
			"langs": [["Lightning"], ["Weerlig"], ["Barq"], ["برق"], ["Kaminari"], ["か", "み", "な", "り"], ["Relámpago"], ["Umgungundlovu"], ["Umgungundlovu"]],
			"scene": preload("res://assets/nature/scenes/Lightning.tscn"),
			"sound": {
				"en": ["light", "ning"],
				"af": ["weer", "lig"],
				"ar": ["ba", "rq"],
				"jp": ["ka", "mi", "na", "ri"],
				"es": ["re", "lá", "mpa", "go"],
				"xh": ["um", "gun", "gun", "dlo", "vu"],
				"zu": ["um", "gun", "gun", "dlo", "vu"]
			}
		},

		"Moon": {
			"langs": [["Moon"], ["Maan"], ["Qamar"], ["قمر"], ["Tsuki"], ["つ", "き"], ["Luna"], ["Inyanga"], ["Inyanga"]],
			"scene": preload("res://assets/nature/scenes/Moon.tscn"),
			"sound": {
				"en": ["moon"],
				"af": ["maan"],
				"ar": ["qa", "mar"],
				"jp": ["tsu", "ki"],
				"es": ["lu", "na"],
				"xh": ["in", "yan", "ga"],
				"zu": ["in", "yan", "ga"]
			}
		},

		"River": {
			"langs": [["River"], ["Rivier"], ["Nahr"], ["نهر"], ["Kawa"], ["か", "わ"], ["Río"], ["Um", "fula"], ["Um", "fula"]],
			"scene": preload("res://assets/nature/scenes/River.tscn"),
			"sound": {
				"en": ["riv", "er"],
				"af": ["ri", "vier"],
				"ar": ["na", "hr"],
				"jp": ["ka", "wa"],
				"es": ["ri", "o"],
				"xh": ["um", "fu", "la"],
				"zu": ["um", "fu", "la"]
			}
		},

		"Rock": {
			"langs": [["Rock"], ["Rots"], ["Sakhra"], ["صخرة"], ["Ishi"], ["い", "し"], ["Roca"], ["Itshe"], ["Itshe"]],
			"scene": preload("res://assets/nature/scenes/Rock.tscn"),
			"sound": {
				"en": ["rock"],
				"af": ["rots"],
				"ar": ["sakh", "ra"],
				"jp": ["i", "shi"],
				"es": ["ro", "ca"],
				"xh": ["it", "she"],
				"zu": ["it", "she"]
			}
		},

		"Star": {
			"langs": [["Star"], ["Ster"], ["Najma"], ["نجمة"], ["Hoshi"], ["ほ", "し"], ["Estrella"], ["Inkwenkwe"], ["Inkwenkwe"]],
			"scene": preload("res://assets/nature/scenes/Star.tscn"),
			"sound": {
				"en": ["star"],
				"af": ["ster"],
				"ar": ["naj", "ma"],
				"jp": ["ho", "shi"],
				"es": ["es", "tre", "lla"],
				"xh": ["in", "kwe", "nkwe"],
				"zu": ["in", "kwe", "nkwe"]
			}
		},

		"Sun": {
			"langs": [["Sun"], ["Son"], ["Shams"], ["شمس"], ["Taiyō"], ["た", "い", "よ", "う"], ["Sol"], ["Ilanga"], ["Ilanga"]],
			"scene": preload("res://assets/nature/scenes/Sun.tscn"),
			"sound": {
				"en": ["sun"],
				"af": ["son"],
				"ar": ["shams"],
				"jp": ["ta", "i", "yo", "u"],
				"es": ["sol"],
				"xh": ["i", "lan", "ga"],
				"zu": ["i", "lan", "ga"]
			}
		},

		"Tree": {
			"langs": [["Tree"], ["Boom"], ["Shajara"], ["شجرة"], ["Ki"], ["き"], ["Árbol"], ["Umthi"], ["Umthi"]],
			"scene": preload("res://assets/nature/scenes/Tree.tscn"),
			"sound": {
				"en": ["tree"],
				"af": ["boom"],
				"ar": ["sha", "ja", "ra"],
				"jp": ["ki"],
				"es": ["ár", "bol"],
				"xh": ["um", "thi"],
				"zu": ["um", "thi"]
			}
		},

		"Wind": {
			"langs": [["Wind"], ["Wind"], ["Rih"], ["ريح"], ["Kaze"], ["か", "ぜ"], ["Viento"], ["Umoya"], ["Umoya"]],
			"scene": preload("res://assets/nature/scenes/Wind.tscn"),
			"sound": {
				"en": ["wind"],
				"af": ["wind"],
				"ar": ["ri", "h"],
				"jp": ["ka", "ze"],
				"es": ["vien", "to"],
				"xh": ["u", "mo", "ya"],
				"zu": ["u", "mo", "ya"]
			}
		},

		"Mountain": {
			"langs": [["Mountain"], ["Berg"], ["Jabal"], ["جبل"], ["Yama"], ["や", "ま"], ["Montaña"], ["Intaba"], ["Intaba"]],
			"scene": preload("res://assets/nature/scenes/Mountain.tscn"),
			"sound": {
				"en": ["moun", "tain"],
				"af": ["berg"],
				"ar": ["ja", "bal"],
				"jp": ["ya", "ma"],
				"es": ["mon", "ta", "ña"],
				"xh": ["in", "ta", "ba"],
				"zu": ["in", "ta", "ba"]
			}
		},

		"Rain": {
			"langs": [["Rain"], ["Reën"], ["Matar"], ["مطر"], ["Ame"], ["あ", "め"], ["Lluvia"], ["Imvula"], ["Imvula"]],
			"scene": preload("res://assets/nature/scenes/Rain.tscn"),
			"sound": {
				"en": ["rain"],
				"af": ["re", "ën"],
				"ar": ["ma", "tar"],
				"jp": ["a", "me"],
				"es": ["llu", "via"],
				"xh": ["im", "vu", "la"],
				"zu": ["im", "vu", "la"]
			}
		},

		"Leaf": {
			"langs": [["Leaf"], ["Blad"], ["Waraqa"], ["ورقة"], ["Happa"], ["は", "っ", "ぱ"], ["Hoja"], ["Ihlahla"], ["Ihlahla"]],
			"scene": preload("res://assets/nature/scenes/Leaf.tscn"),
			"sound": {
				"en": ["leaf"],
				"af": ["blad"],
				"ar": ["wa", "ra", "qa"],
				"jp": ["ha", "ppa"],
				"es": ["ho", "ja"],
				"xh": ["i", "hla", "hla"],
				"zu": ["i", "hla", "hla"]
			}
		},

		"Branch": {
			"langs": [["Branch"], ["Tak"], ["Ghusn"], ["غصن"], ["Eda"], ["え", "だ"], ["Rama"], ["Igqabi"], ["Igqabi"]],
			"scene": preload("res://assets/nature/scenes/Branch.tscn"),
			"sound": {
				"en": ["branch"],
				"af": ["tak"],
				"ar": ["ghu", "sn"],
				"jp": ["e", "da"],
				"es": ["ra", "ma"],
				"xh": ["ig", "qa", "bi"],
				"zu": ["ig", "qa", "bi"]
			}
		},

		"Grass": {
			"langs": [["Grass"], ["Gras"], ["Ashab"], ["عشب"], ["Kusa"], ["く", "さ"], ["Césped"], ["Utshani"], ["Utshani"]],
			"scene": preload("res://assets/nature/scenes/Grass.tscn"),
			"sound": {
				"en": ["grass"],
				"af": ["gras"],
				"ar": ["a", "shab"],
				"jp": ["ku", "sa"],
				"es": ["ces", "ped"],
				"xh": ["ut", "sha", "ni"],
				"zu": ["ut", "sha", "ni"]
			}
		}
	}

	return nature
