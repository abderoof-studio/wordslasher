extends Resource
class_name FruitsLoader

func load_fruits():
	var fruits = {
		# Example: Apply the same array-of-chunks structure here
		"Apple": {
			"langs": [["Ap", "ple"], ["تفاح"], ["Tuffah"], ["り", "ん", "ご"], ["Ap", "ple"], ["Ap", "ple"]],
			"scene": preload("res://assets/fruits/scenes/Apple.tscn"),
			"sound": [
				"res://assets/fruit/sound/Apple.wav",
				"res://assets/fruit/sound/Apple Ara.WAV",
				"res://assets/fruit/sound/Apple.WAV",
				"res://assets/fruit/sound/Apple Jp.WAV",
				"res://assets/fruit/sound/Apple Romaji.WAV"
			]
		},
		
		"Cherry": {
			"langs": [["Cher", "ry"], ["كرز"], ["Karaz"], ["さ", "く", "ら", "ん", "ぼ"], ["Che", "rry"], ["Che", "rry"]],
			"scene": preload("res://assets/fruits/scenes/Cherry.tscn"),
			"sound": [
				"res://assets/fruit/sound/Cherry.wav",
				"res://assets/fruit/sound/Cherry Ara.WAV",
				"res://assets/fruit/sound/Cherry.WAV",
				"res://assets/fruit/sound/Cherry Jp.WAV",
				"res://assets/fruit/sound/Cherry Romaji.WAV"
			]
		},
		"Fig": {
			"langs": [["Fig"], ["تين"], ["Teen"], ["い", "ち", "じ", "く"], ["Fig"], ["Fig"]],
			"scene": preload("res://assets/fruits/scenes/Fig.tscn"),
			"sound": [
				"res://assets/fruit/sound/Fig.wav",
				"res://assets/fruit/sound/Fig Ara.WAV",
				"res://assets/fruit/sound/Fig.WAV",
				"res://assets/fruit/sound/Fig Jp.WAV",
				"res://assets/fruit/sound/Fig Romaji.WAV"
			]
		},
		"Mango": {
			"langs": [["Man", "go"], ["مانجو"], ["Manju"], ["マ", "ン", "ゴ", "ー"], ["Man", "go"], ["Man", "go"]],
			"scene": preload("res://assets/fruits/scenes/Mango.tscn"),
			"sound": [
				"res://assets/fruit/sound/Mango.wav",
				"res://assets/fruit/sound/Mango Ara.WAV",
				"res://assets/fruit/sound/Mango.WAV",
				"res://assets/fruit/sound/Mango Jp.WAV",
				"res://assets/fruit/sound/Mango Romaji.WAV"
			]
		},
		"Papaya": {
			"langs": [["Pa", "pa", "ya"], ["بابايا"], ["Babaya"], ["パ", "パ", "イ", "ヤ"], ["Pa", "pa", "ya"], ["Pa", "pa", "ya"]],
			"scene": preload("res://assets/fruits/scenes/Papaya.tscn"),
			"sound": [
				"res://assets/fruit/sound/Papaya.wav",
				"res://assets/fruit/sound/Papaya Ara.WAV",
				"res://assets/fruit/sound/Papaya.WAV",
				"res://assets/fruit/sound/Papaya Jp.WAV",
				"res://assets/fruit/sound/Papaya Romaji.WAV"
			]
		},
		"Peach": {
			"langs": [["Peach"], ["خوخ"], ["Khokh"], ["も", "も"], ["Peach"], ["Peach"]],
			"scene": preload("res://assets/fruits/scenes/Peach.tscn"),
			"sound": [
				"res://assets/fruit/sound/Peach.wav",
				"res://assets/fruit/sound/Peach Ara.WAV",
				"res://assets/fruit/sound/Peach.WAV",
				"res://assets/fruit/sound/Peach Jp.WAV",
				"res://assets/fruit/sound/Peach Romaji.WAV"
			]
		},
		"Plum": {
			"langs": [["Plum"], ["برقوق"], ["Barquq"], ["す", "も", "も"], ["Plum"], ["Plum"]],
			"scene": preload("res://assets/fruits/scenes/Plum.tscn"),
			"sound": [
				"res://assets/fruit/sound/Plum.wav",
				"res://assets/fruit/sound/Plum Ara.WAV",
				"res://assets/fruit/sound/Plum.WAV",
				"res://assets/fruit/sound/Plum Jp.WAV",
				"res://assets/fruit/sound/Plum Romaji.WAV"
			]
		},
		"Pomegranate": {
			"langs": [["Pom", "e", "gran", "ate"], ["رمان"], ["Rumman"], ["ざ", "く", "ろ"], ["Pom", "e", "gran", "ate"], ["Pom", "e", "gran", "ate"]],
			"scene": preload("res://assets/fruits/scenes/Pomegranate.tscn"),
			"sound": [
				"res://assets/fruit/sound/Pomegranate.wav",
				"res://assets/fruit/sound/Pomegranate Ara.WAV",
				"res://assets/fruit/sound/Pomegranate.WAV",
				"res://assets/fruit/sound/Pomegranate Jp.WAV",
				"res://assets/fruit/sound/Pomegranate Romaji.WAV"
			]
		},
		"Strawberry": {
			"langs": [["Straw", "ber", "ry"], ["فراولة"], ["Farawla"], ["い", "ち", "ご"], ["Straw", "ber", "ry"], ["Straw", "ber", "ry"]],
			"scene": preload("res://assets/fruits/scenes/Strawberry.tscn"),
			"sound": [
				"res://assets/fruit/sound/Strawberry.wav",
				"res://assets/fruit/sound/Strawberry Ara.WAV",
				"res://assets/fruit/sound/Strawberry.WAV",
				"res://assets/fruit/sound/Strawberry Jp.WAV",
				"res://assets/fruit/sound/Strawberry Romaji.WAV"
			]
		},
		"Banana": {
			"langs": [["Ba", "na", "na"], ["موز"], ["Mawz"], ["バ", "ナ", "ナ"], ["Ba", "na", "na"], ["Ba", "na", "na"]], 
			"scene": preload("res://assets/fruits/scenes/Banana.tscn"),
			"sound": ["res://assets/fruit/sound/Banana.wav", "res://assets/fruit/sound/Banana Ara.WAV", "res://assets/fruit/sound/Banana Ara.WAV", "res://assets/fruit/sound/Banana Jp.WAV", "res://assets/fruit/sound/Banana Jp.WAV"]
			},
		"Orange": {
			"langs": [["O", "range"], ["بر", "تقا", "ل"], ["Bur", "tu", "qal"], ["オ", "レ", "ン", "ジ"], ["O", "ren", "ji"], ["Na", "ran", "ja"]], 
			"scene": preload("res://assets/fruits/scenes/Orange.tscn"),
			"sound": ["res://assets/fruit/sound/Orange.wav", "res://assets/fruit/sound/Orange Ara.WAV", "res://assets/fruit/sound/Orange Ara.WAV", "res://assets/fruit/sound/Orange Jp.WAV", "res://assets/fruit/sound/Orange Jp.WAV"]
			},
		"Pineapple": {
			"langs": [["Pine", "ap", "ple"], ["أنا", "ناس"], ["A", "na", "nas"], ["パ", "イ", "ナ", "ッ", "プ", "ル"], ["Pa", "i", "nap", "pu", "ru"], ["Pi", "ña"]], 
			"scene": preload("res://assets/fruits/scenes/Pineapple.tscn"),
			"sound": ["res://assets/fruit/sound/Banana.wav", "res://assets/fruit/sound/Banana Ara.WAV", "res://assets/fruit/sound/Banana Ara.WAV", "res://assets/fruit/sound/Banana Jp.WAV", "res://assets/fruit/sound/Pineapple Jp.WAV"]
			},
		"Watermelon": {
			"langs": [["Wa", "ter", "me", "lon"], ["بطيخ"], ["Bat", "tiikh"], ["す", "い", "か"], ["Su", "i", "ka"], ["San", "día"]], 
			"scene": preload("res://assets/fruits/scenes/Watermelon.tscn"),
			"sound": ["res://assets/fruit/sound/Watermelon.wav", "res://assets/fruit/sound/Watermelon Ara.WAV", "res://assets/fruit/sound/Watermelon Ara.WAV", "res://assets/fruit/sound/Watermelon Jp.WAV", "res://assets/fruit/sound/Watermelon Jp.WAV"]
			},
		"Pear": {
			"langs": [["Pear"], ["كم", "ثرى"], ["Kum", "ma", "thra"], ["な", "し"], ["Na", "shi"], ["Pe", "ra"]], 
			"scene": preload("res://assets/fruits/scenes/Pear.tscn"),
			"sound": ["res://assets/fruit/sound/Pear.wav", "res://assets/fruit/sound/Pear Ara.WAV", "res://assets/fruit/sound/Pear Ara.WAV", "res://assets/fruit/sound/Pear Jp.WAV", "res://assets/fruit/sound/Pear Jp.WAV"]
			},
		"Lemon": {
			"langs": [["Le", "mon"], ["لي", "مون"], ["Lay", "mun"], ["レ", "モ", "ン"], ["Re", "mon"], ["Li", "món"]], 
			"scene": preload("res://assets/fruits/scenes/Lemon.tscn"),
			"sound": ["res://assets/fruit/sound/Lemon.wav", "res://assets/fruit/sound/Lemon Ara.WAV", "res://assets/fruit/sound/Lemon Ara.WAV", "res://assets/fruit/sound/Lemon Jp.WAV", "res://assets/fruit/sound/Lemon Jp.WAV"]
			},
	}
	return fruits
