extends Resource
class_name ShapesLoader

# Function to load shape assets
func load_shapes():
	var shapes = {
		"Circle": {
			"langs": [["Circle"], ["دَ", "ائِ", "رَة"], ["Da", "ʾi", "ra"], ["ま", "る"], ["Ma", "ru"], ["Cír", "cu", "lo"]],
			"scene": preload("res://assets/shapes/scenes/Circle.tscn"),
			"sound": [
				"res://assets/shapes/sound/Circle.WAV",
				"res://assets/shapes/sound/Circle Ara.WAV",
				"res://assets/shapes/sound/Circle Jpn.WAV",
				"res://assets/shapes/sound/Circle Spa.WAV"
			]
		},
		"Square": {
			"langs": [["Square"], ["مُرَ", "بَّع"], ["Mu", "rab", "baʿ"], ["し", "か", "く"], ["Shi", "ka", "ku"], ["Cua", "dra", "do"]],
			"scene": preload("res://assets/shapes/scenes/Square.tscn"),
			"sound": [
				"res://assets/shapes/sound/Square.WAV",
				"res://assets/shapes/sound/Square Ara.WAV",
				"res://assets/shapes/sound/Square Jpn.WAV",
				"res://assets/shapes/sound/Square Spa.WAV"
			]
		},
		"Triangle": {
			"langs": [["Triangle"], ["مُثَ", "لَّث"], ["Mu", "thal", "lath"], ["さ", "ん", "か", "く"], ["San", "ka", "ku"], ["Trián", "gu", "lo"]],
			"scene": preload("res://assets/shapes/scenes/Triangle.tscn"),
			"sound": [
				"res://assets/shapes/sound/Triangle.WAV",
				"res://assets/shapes/sound/Triangle Ara.WAV",
				"res://assets/shapes/sound/Triangle Jpn.WAV",
				"res://assets/shapes/sound/Triangle Spa.WAV"
			]
		},
		"Rectangle": {
			"langs": [["Rectangle"], ["مُسْ", "تَ", "طِيل"], ["Mus", "ta", "ṭil"], ["ちょ", "う", "ほ", "う", "け", "い"], ["Chō", "hō", "kei"], ["Rec", "tán", "gu", "lo"]],
			"scene": preload("res://assets/shapes/scenes/Rectangle.tscn"),
			"sound": [
				"res://assets/shapes/sound/Rectangle.WAV",
				"res://assets/shapes/sound/Rectangle Ara.WAV",
				"res://assets/shapes/sound/Rectangle Jpn.WAV",
				"res://assets/shapes/sound/Rectangle Spa.WAV"
			]
		},
		"Oval": {
			"langs": [["Oval"], ["بَيْ", "ضَ", "وِي"], ["Bay", "ḍa", "wi"], ["た", "ま", "ご", "が", "た"], ["Ta", "ma", "go", "ga", "ta"], ["Ó", "va", "lo"]],
			"scene": preload("res://assets/shapes/scenes/Oval.tscn"),
			"sound": [
				"res://assets/shapes/sound/Oval.WAV",
				"res://assets/shapes/sound/Oval Ara.WAV",
				"res://assets/shapes/sound/Oval Jpn.WAV",
				"res://assets/shapes/sound/Oval Spa.WAV"
			]
		},
		"Star": {
			"langs": [["Star"], ["نَ", "جْ", "مَة"], ["Naj", "ma"], ["ほ", "し"], ["Ho", "shi"], ["Es", "tre", "lla"]],
			"scene": preload("res://assets/shapes/scenes/Star.tscn"),
			"sound": [
				"res://assets/shapes/sound/Star.WAV",
				"res://assets/shapes/sound/Star Ara.WAV",
				"res://assets/shapes/sound/Star Jpn.WAV",
				"res://assets/shapes/sound/Star Spa.WAV"
			]
		},
		"Heart": {
			"langs": [["Heart"], ["قَ", "لْ", "ب"], ["Qalb"], ["は", "ー", "と"], ["Hā", "to"], ["Co", "ra", "zón"]],
			"scene": preload("res://assets/shapes/scenes/Heart.tscn"),
			"sound": [
				"res://assets/shapes/sound/Heart.WAV",
				"res://assets/shapes/sound/Heart Ara.WAV",
				"res://assets/shapes/sound/Heart Jpn.WAV",
				"res://assets/shapes/sound/Heart Spa.WAV"
			]
		},
		"Diamond": {
			"langs": [["Diamond"], ["مُعَيَّ", "ن"], ["Mu", "ʿay", "yan"], ["ひ", "し", "が", "た"], ["Hi", "shi", "ga", "ta"], ["Ro", "mbo"]],
			"scene": preload("res://assets/shapes/scenes/Diamond.tscn"),
			"sound": [
				"res://assets/shapes/sound/Diamond.WAV",
				"res://assets/shapes/sound/Diamond Ara.WAV",
				"res://assets/shapes/sound/Diamond Jpn.WAV",
				"res://assets/shapes/sound/Diamond Spa.WAV"
			]
		},
		"Pentagon": {
			"langs": [["Pentagon"], ["خُ", "مَ", "اسِي"], ["Khu", "ma", "si"], ["ご", "か", "く"], ["Go", "ka", "ku"], ["Penta", "gó", "no"]],
			"scene": preload("res://assets/shapes/scenes/Pentagon.tscn"),
			"sound": [
				"res://assets/shapes/sound/Pentagon.WAV",
				"res://assets/shapes/sound/Pentagon Ara.WAV",
				"res://assets/shapes/sound/Pentagon Jpn.WAV",
				"res://assets/shapes/sound/Pentagon Spa.WAV"
			]
		},
		"Hexagon": {
			"langs": [["Hexagon"], ["سُ", "دَ", "اسِي"], ["Su", "da", "si"], ["ろっ", "か", "く"], ["Rok", "ka", "ku"], ["Hexá", "go", "no"]],
			"scene": preload("res://assets/shapes/scenes/Hexagon.tscn"),
			"sound": [
				"res://assets/shapes/sound/Hexagon.WAV",
				"res://assets/shapes/sound/Hexagon Ara.WAV",
				"res://assets/shapes/sound/Hexagon Jpn.WAV",
				"res://assets/shapes/sound/Hexagon Spa.WAV"
			]
		},
		"Octagon": {
			"langs": [["Octagon"], ["ثُ", "مَ", "انِي"], ["Thu", "ma", "ni"], ["はっ", "か", "く"], ["Hak", "ka", "ku"], ["Octá", "go", "no"]],
			"scene": preload("res://assets/shapes/scenes/Octagon.tscn"),
			"sound": [
				"res://assets/shapes/sound/Octagon.WAV",
				"res://assets/shapes/sound/Octagon Ara.WAV",
				"res://assets/shapes/sound/Octagon Jpn.WAV",
				"res://assets/shapes/sound/Octagon Spa.WAV"
			]
		},
	}
	return shapes
