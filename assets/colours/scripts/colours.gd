extends Resource
class_name ColorsLoader

func load_colours():
	var colours = {
		"Blue": {
			"langs": [["Blue"], ["Blou"], ["أزرق"], ["Ao"], ["Azul"], ["Luhlaza"], ["Luhlaza"]],
			"scene": preload("res://assets/colours/scenes/Blue.tscn"),
			"sound": {
				"en": ["b", "lue"],
				"af": ["bl", "ou"],
				"ar": ["az", "raq"],
				"jp": ["a", "o"],
				"es": ["a", "zul"],
				"xh": ["lu", "hla", "za"],
				"zu": ["lu", "hla", "za"]
			}
		},
		"Black": {
			"langs": [["Black"], ["Swart"], ["أسود"], ["Kuro"], ["Negro"], ["Mnyama"], ["Mnyama"]],
			"scene": preload("res://assets/colours/scenes/Black.tscn"),
			"sound": {
				"en": ["bl", "ack"],
				"af": ["swart"],
				"ar": ["as", "wad"],
				"jp": ["ku", "ro"],
				"es": ["ne", "gro"],
				"xh": ["m", "nya", "ma"],
				"zu": ["m", "nya", "ma"]
			}
		},
		"Green": {
			"langs": [["Green"], ["Groen"], ["أخضر"], ["Midori"], ["Verde"], ["Luhlaza"], ["Luhlaza"]],
			"scene": preload("res://assets/colours/scenes/Green.tscn"),
			"sound": {
				"en": ["gr", "een"],
				"af": ["groen"],
				"ar": ["akh", "dar"],
				"jp": ["mi", "do", "ri"],
				"es": ["ver", "de"],
				"xh": ["lu", "hla", "za"],
				"zu": ["lu", "hla", "za"]
			}
		},
		"Pink": {
			"langs": [["Pink"], ["Pienk"], ["وردي"], ["Pinku"], ["Rosa"], ["Mpinki"], ["Mpinki"]],
			"scene": preload("res://assets/colours/scenes/Pink.tscn"),
			"sound": {
				"en": ["p", "ink"],
				"af": ["pienk"],
				"ar": ["war", "di"],
				"jp": ["pi", "n", "ku"],
				"es": ["ro", "sa"],
				"xh": ["mpin", "ki"],
				"zu": ["mpin", "ki"]
			}
		},
		"Red": {
			"langs": [["Red"], ["Rooi"], ["أحمر"], ["Aka"], ["Rojo"], ["Bomvu"], ["Bomvu"]],
			"scene": preload("res://assets/colours/scenes/Red.tscn"),
			"sound": {
				"en": ["r", "ed"],
				"af": ["rooi"],
				"ar": ["ah", "mar"],
				"jp": ["a", "ka"],
				"es": ["ro", "jo"],
				"xh": ["bom", "vu"],
				"zu": ["bom", "vu"]
			}
		},
		"Orange": {
			"langs": [["Orange"], ["Oranje"], ["برتقالی"], ["Orenji"], ["Naranja"], ["Orenji"], ["Orenji"]],
			"scene": preload("res://assets/colours/scenes/Orange.tscn"),
			"sound": {
				"en": ["or", "ange"],
				"af": ["or", "an", "je"],
				"ar": ["bur", "tuqa", "li"],
				"jp": ["o", "re", "n", "ji"],
				"es": ["na", "ran", "ja"],
				"xh": ["o", "ren", "ji"],
				"zu": ["o", "ren", "ji"]
			}
		},
		"Brown": {
			"langs": [["Brown"], ["Bruin"], ["بني"], ["Chairo"], ["Marrón"], ["Brawuni"], ["Brawuni"]],
			"scene": preload("res://assets/colours/scenes/Brown.tscn"),
			"sound": {
				"en": ["br", "own"],
				"af": ["bruin"],
				"ar": ["bun", "ni"],
				"jp": ["cha", "i", "ro"],
				"es": ["mar", "rón"],
				"xh": ["bra", "wu", "ni"],
				"zu": ["bra", "wu", "ni"]
			}
		},
		"White": {
			"langs": [["White"], ["Wit"], ["أبيض"], ["Shiro"], ["Blanco"], ["Mhlophe"], ["Mhlophe"]],
			"scene": preload("res://assets/colours/scenes/White.tscn"),
			"sound": {
				"en": ["wh", "ite"],
				"af": ["wit"],
				"ar": ["ab", "yaḍ"],
				"jp": ["shi", "ro"],
				"es": ["blan", "co"],
				"xh": ["m", "hlo", "phe"],
				"zu": ["m", "hlo", "phe"]
			}
		},
		"Yellow": {
			"langs": [["Yellow"], ["Geel"], ["أصفر"], ["Kiiro"], ["Amarillo"], ["Mpofu"], ["Mpofu"]],
			"scene": preload("res://assets/colours/scenes/Yellow.tscn"),
			"sound": {
				"en": ["yel", "low"],
				"af": ["geel"],
				"ar": ["aṣ", "far"],
				"jp": ["ki", "i", "ro"],
				"es": ["ama", "ri", "llo"],
				"xh": ["mpo", "fu"],
				"zu": ["mpo", "fu"]
			}
		},
		"Grey": {
			"langs": [["Grey"], ["Grys"], ["رمادي"], ["Haiiro"], ["Gris"], ["Mpunga"], ["Mpunga"]],
			"scene": preload("res://assets/colours/scenes/Grey.tscn"),
			"sound": {
				"en": ["gr", "ey"],
				"af": ["grys"],
				"ar": ["ra", "ma", "di"],
				"jp": ["ha", "i", "i", "ro"],
				"es": ["gris"],
				"xh": ["mpu", "nga"],
				"zu": ["mpu", "nga"]
			}
		},
		"Purple": {
			"langs": [["Purple"], ["Pers"], ["بنفسجي"], ["Murasaki"], ["Morado"], ["Mpunga"], ["Mpunga"]],
			"scene": preload("res://assets/colours/scenes/Purple.tscn"),
			"sound": {
				"en": ["pur", "ple"],
				"af": ["pers"],
				"ar": ["ba","naf","sa","ji"],
				"jp": ["mu","ra","sa","ki"],
				"es": ["mo","ra","do"],
				"xh": ["mpu", "nga"],
				"zu": ["mpu", "nga"]
			}
		}
	}
	return colours
