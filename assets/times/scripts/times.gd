extends Resource
class_name TimesLoader

# Function to load time-related assets
func load_times():
	var times = {
		"Day": {
			"langs": [["Day"], ["نَ", "هار"], ["Na", "har"], ["ひ", "る"], ["Hi", "ru"], ["Dí", "a"]],
			"scene": preload("res://assets/times/scenes/Day.tscn"),
			"sound": [
				"res://assets/times/sound/Day.WAV",
				"res://assets/times/sound/Day Ara.WAV",
				"res://assets/times/sound/Day Jpn.WAV",
				"res://assets/times/sound/Day Romaji.WAV",
				"res://assets/times/sound/Day Spa.WAV"
			]
		},
		"Night": {
			"langs": [["Night"], ["لَ", "يْ", "ل"], ["Lay", "l"], ["よ", "る"], ["Yo", "ru"], ["No", "che"]],
			"scene": preload("res://assets/times/scenes/Night.tscn"),
			"sound": [
				"res://assets/times/sound/Night.WAV",
				"res://assets/times/sound/Night Ara.WAV",
				"res://assets/times/sound/Night Jpn.WAV",
				"res://assets/times/sound/Night Romaji.WAV",
				"res://assets/times/sound/Night Spa.WAV"
			]
		},
		"Morning": {
			"langs": [["Morning"], ["صَ", "باح"], ["Sa", "baḥ"], ["あ", "さ"], ["A", "sa"], ["Ma", "ña", "na"]],
			"scene": preload("res://assets/times/scenes/Morning.tscn"),
			"sound": [
				"res://assets/times/sound/Morning.WAV",
				"res://assets/times/sound/Morning Ara.WAV",
				"res://assets/times/sound/Morning Jpn.WAV",
				"res://assets/times/sound/Morning Romaji.WAV",
				"res://assets/times/sound/Morning Spa.WAV"
			]
		},
		"Evening": {
			"langs": [["Evening"], ["مَ", "ساء"], ["Ma", "saʾ"], ["ゆ", "う", "が", "た"], ["Yū", "ga", "ta"], ["Tar", "de"]],
			"scene": preload("res://assets/times/scenes/Evening.tscn"),
			"sound": [
				"res://assets/times/sound/Evening.WAV",
				"res://assets/times/sound/Evening Ara.WAV",
				"res://assets/times/sound/Evening Jpn.WAV",
				"res://assets/times/sound/Evening Romaji.WAV",
				"res://assets/times/sound/Evening Spa.WAV"
			]
		},
		"Afternoon": {
			"langs": [["Afternoon"], ["ظُ", "هْر"], ["Zuh", "r"], ["ご", "ご"], ["Go", "go"], ["Ta", "rde"]],
			"scene": preload("res://assets/times/scenes/Afternoon.tscn"),
			"sound": [
				"res://assets/times/sound/Afternoon.WAV",
				"res://assets/times/sound/Afternoon Ara.WAV",
				"res://assets/times/sound/Afternoon Jpn.WAV",
				"res://assets/times/sound/Afternoon Romaji.WAV",
				"res://assets/times/sound/Afternoon Spa.WAV"
			]
		},
		"Midnight": {
			"langs": [["Midnight"], ["مُنْ", "تَ", "صَف", "اللَّيْل"], ["Mun", "ta", "ṣaf", "al-layl"], ["ま", "よ", "な", "か"], ["Ma", "yo", "na", "ka"], ["Me", "dia", "no", "che"]],
			"scene": preload("res://assets/times/scenes/Midnight.tscn"),
			"sound": [
				"res://assets/times/sound/Midnight.WAV",
				"res://assets/times/sound/Midnight Ara.WAV",
				"res://assets/times/sound/Midnight Jpn.WAV",
				"res://assets/times/sound/Midnight Romaji.WAV",
				"res://assets/times/sound/Midnight Spa.WAV"
			]
		},
		"Dawn": {
			"langs": [["Dawn"], ["فَ", "جْر"], ["Faj", "r"], ["よ", "あ", "け"], ["Yo", "a", "ke"], ["A", "ma", "ne", "cer"]],
			"scene": preload("res://assets/times/scenes/Dawn.tscn"),
			"sound": [
				"res://assets/times/sound/Dawn.WAV",
				"res://assets/times/sound/Dawn Ara.WAV",
				"res://assets/times/sound/Dawn Jpn.WAV",
				"res://assets/times/sound/Dawn Romaji.WAV",
				"res://assets/times/sound/Dawn Spa.WAV"
			]
		},
		"Sunset": {
			"langs": [["Sunset"], ["غُ", "روب"], ["Ghu", "rub"], ["ゆ", "う", "ひ"], ["Yū", "hi"], ["A", "ta", "rde", "cer"]],
			"scene": preload("res://assets/times/scenes/Sunset.tscn"),
			"sound": [
				"res://assets/times/sound/Sunset.WAV",
				"res://assets/times/sound/Sunset Ara.WAV",
				"res://assets/times/sound/Sunset Jpn.WAV",
				"res://assets/times/sound/Sunset Romaji.WAV",
				"res://assets/times/sound/Sunset Spa.WAV"
			]
		},
		"Past": {
			"langs": [["Past"], ["ماضٍ"], ["Ma", "ḍin"], ["か", "こ"], ["Ka", "ko"], ["Pa", "sa", "do"]],
			"scene": preload("res://assets/times/scenes/Past.tscn"),
			"sound": [
				"res://assets/times/sound/Past.WAV",
				"res://assets/times/sound/Past Ara.WAV",
				"res://assets/times/sound/Past Jpn.WAV",
				"res://assets/times/sound/Past Romaji.WAV",
				"res://assets/times/sound/Past Spa.WAV"
			]
		},
		"Present": {
			"langs": [["Present"], ["حال"], ["Ha", "al"], ["げ", "ん", "ざ", "い"], ["Gen", "zai"], ["Pre", "sen", "te"]],
			"scene": preload("res://assets/times/scenes/Present.tscn"),
			"sound": [
				"res://assets/times/sound/Present.WAV",
				"res://assets/times/sound/Present Ara.WAV",
				"res://assets/times/sound/Present Jpn.WAV",
				"res://assets/times/sound/Present Romaji.WAV",
				"res://assets/times/sound/Present Spa.WAV"
			]
		},
		"Future": {
			"langs": [["Future"], ["مُسْ", "تَ", "قْ", "بَل"], ["Mus", "ta", "q", "bal"], ["み", "ら", "い"], ["Mi", "ra", "i"], ["Fut", "u", "ro"]],
			"scene": preload("res://assets/times/scenes/Future.tscn"),
			"sound": [
				"res://assets/times/sound/Future.WAV",
				"res://assets/times/sound/Future Ara.WAV",
				"res://assets/times/sound/Future Jpn.WAV",
				"res://assets/times/sound/Future Romaji.WAV",
				"res://assets/times/sound/Future Spa.WAV"
			]
		},
		"Today": {
			"langs": [["Today"], ["اليَ", "وم"], ["Al", "yawm"], ["きょ", "う"], ["Kyō"], ["Hoy"]],
			"scene": preload("res://assets/times/scenes/Today.tscn"),
			"sound": [
				"res://assets/times/sound/Today.WAV",
				"res://assets/times/sound/Today Ara.WAV",
				"res://assets/times/sound/Today Jpn.WAV",
				"res://assets/times/sound/Today Romaji.WAV",
				"res://assets/times/sound/Today Spa.WAV"
			]
		},
		"Yesterday": {
			"langs": [["Yesterday"], ["أَ", "مْ", "س"], ["A", "ms"], ["き", "の", "う"], ["Ki", "nō"], ["Ayer"]],
			"scene": preload("res://assets/times/scenes/Yesterday.tscn"),
			"sound": [
				"res://assets/times/sound/Yesterday.WAV",
				"res://assets/times/sound/Yesterday Ara.WAV",
				"res://assets/times/sound/Yesterday Jpn.WAV",
				"res://assets/times/sound/Yesterday Romaji.WAV",
				"res://assets/times/sound/Yesterday Spa.WAV"
			]
		},
		"Tomorrow": {
			"langs": [["Tomorrow"], ["غَ", "دًا"], ["Gha", "dan"], ["あ", "し", "た"], ["A", "shi", "ta"], ["Ma", "ña", "na"]],
			"scene": preload("res://assets/times/scenes/Tomorrow.tscn"),
			"sound": [
				"res://assets/times/sound/Tomorrow.WAV",
				"res://assets/times/sound/Tomorrow Ara.WAV",
				"res://assets/times/sound/Tomorrow Jpn.WAV",
				"res://assets/times/sound/Tomorrow Romaji.WAV",
				"res://assets/times/sound/Tomorrow Spa.WAV"
			]
		},
		"Now": {
			"langs": [["Now"], ["الآن"], ["Al", "ʾān"], ["い", "ま"], ["I", "ma"], ["Aho", "ra"]],
			"scene": preload("res://assets/times/scenes/Now.tscn"),
			"sound": [
				"res://assets/times/sound/Now.WAV",
				"res://assets/times/sound/Now Ara.WAV",
				"res://assets/times/sound/Now Jpn.WAV",
				"res://assets/times/sound/Now Romaji.WAV",
				"res://assets/times/sound/Now Spa.WAV"
			]
		},
		"Later": {
			"langs": [["Later"], ["لاحِقًا"], ["La", "ḥi", "qan"], ["の", "ち", "ほ", "ど"], ["No", "chi", "ho", "do"], ["Más", "tar", "de"]],
			"scene": preload("res://assets/times/scenes/Later.tscn"),
			"sound": [
				"res://assets/times/sound/Later.WAV",
				"res://assets/times/sound/Later Ara.WAV",
				"res://assets/times/sound/Later Jpn.WAV",
				"res://assets/times/sound/Later Romaji.WAV",
				"res://assets/times/sound/Later Spa.WAV"
			]
		},
		"Soon": {
			"langs": [["Soon"], ["قَ", "ريبًا"], ["Qa", "ri", "ban"], ["す", "ぐ"], ["Su", "gu"], ["Pron", "to"]],
			"scene": preload("res://assets/times/scenes/Soon.tscn"),
			"sound": [
				"res://assets/times/sound/Soon.WAV",
				"res://assets/times/sound/Soon Ara.WAV",
				"res://assets/times/sound/Soon Jpn.WAV",
				"res://assets/times/sound/Soon Romaji.WAV",
				"res://assets/times/sound/Soon Spa.WAV"
			]
		},
		"Always": {
			"langs": [["Always"], ["دَ", "ائِمًا"], ["Da", "ʾi", "man"], ["い", "つ", "も"], ["I", "tsu", "mo"], ["Siem", "pre"]],
			"scene": preload("res://assets/times/scenes/Always.tscn"),
			"sound": [
				"res://assets/times/sound/Always.WAV",
				"res://assets/times/sound/Always Ara.WAV",
				"res://assets/times/sound/Always Jpn.WAV",
				"res://assets/times/sound/Always Romaji.WAV",
				"res://assets/times/sound/Always Spa.WAV"
			]
		},
		"Never": {
			"langs": [["Never"], ["أَبَ", "دًا"], ["A", "ba", "dan"], ["け", "っ", "し", "て"], ["Kesh", "shi", "te"], ["Nun", "ca"]],
			"scene": preload("res://assets/times/scenes/Never.tscn"),
			"sound": [
				"res://assets/times/sound/Never.WAV",
				"res://assets/times/sound/Never Ara.WAV",
				"res://assets/times/sound/Never Jpn.WAV",
				"res://assets/times/sound/Never Romaji.WAV",
				"res://assets/times/sound/Never Spa.WAV"
			]
		}
	}
	return times
	
