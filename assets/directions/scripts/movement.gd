extends Resource
class_name EmotionsLoader

# Function to load emotion assets
func load_emotions():
	var emotions = {
		"Happy": {
			"langs": [["Happy"], ["سَ", "عيد"], ["Sa", "ʿid"], ["う", "れ", "し", "い"], ["U", "re", "shi", "i"], ["Fe", "liz"]],
			"scene": preload("res://assets/emotions/scenes/Happy.tscn"),
			"sound": [
				"res://assets/emotions/sound/Happy.WAV",
				"res://assets/emotions/sound/Happy Ara.WAV",
				"res://assets/emotions/sound/Happy Jpn.WAV",
				"res://assets/emotions/sound/Happy Romaji.WAV",
				"res://assets/emotions/sound/Happy Spa.WAV"
			]
		},
		"Sad": {
			"langs": [["Sad"], ["حَ", "زين"], ["Ha", "zin"], ["か", "な", "し", "い"], ["Ka", "na", "shi", "i"], ["Tris", "te"]],
			"scene": preload("res://assets/emotions/scenes/Sad.tscn"),
			"sound": [
				"res://assets/emotions/sound/Sad.WAV",
				"res://assets/emotions/sound/Sad Ara.WAV",
				"res://assets/emotions/sound/Sad Jpn.WAV",
				"res://assets/emotions/sound/Sad Romaji.WAV",
				"res://assets/emotions/sound/Sad Spa.WAV"
			]
		},
		"Angry": {
			"langs": [["Angry"], ["غَ", "ضْ", "بان"], ["Gha", "ḍ", "ban"], ["お", "こ", "っ", "て", "い", "る"], ["O", "ko", "tte", "i", "ru"], ["Eno", "ja", "do"]],
			"scene": preload("res://assets/emotions/scenes/Angry.tscn"),
			"sound": [
				"res://assets/emotions/sound/Angry.WAV",
				"res://assets/emotions/sound/Angry Ara.WAV",
				"res://assets/emotions/sound/Angry Jpn.WAV",
				"res://assets/emotions/sound/Angry Romaji.WAV",
				"res://assets/emotions/sound/Angry Spa.WAV"
			]
		},
		"Surprised": {
			"langs": [["Surprised"], ["مُ", "نْ", "دَهِ", "ش"], ["Mun", "da", "hish"], ["お", "ど", "ろ", "い", "た"], ["O", "do", "roi", "ta"], ["Sor", "pren", "di", "do"]],
			"scene": preload("res://assets/emotions/scenes/Surprised.tscn"),
			"sound": [
				"res://assets/emotions/sound/Surprised.WAV",
				"res://assets/emotions/sound/Surprised Ara.WAV",
				"res://assets/emotions/sound/Surprised Jpn.WAV",
				"res://assets/emotions/sound/Surprised Romaji.WAV",
				"res://assets/emotions/sound/Surprised Spa.WAV"
			]
		},
		"Scared": {
			"langs": [["Scared"], ["خا", "ئِ", "ف"], ["Kha", "ʾi", "f"], ["こ", "わ", "い"], ["Ko", "wa", "i"], ["Asus", "ta", "do"]],
			"scene": preload("res://assets/emotions/scenes/Scared.tscn"),
			"sound": [
				"res://assets/emotions/sound/Scared.WAV",
				"res://assets/emotions/sound/Scared Ara.WAV",
				"res://assets/emotions/sound/Scared Jpn.WAV",
				"res://assets/emotions/sound/Scared Romaji.WAV",
				"res://assets/emotions/sound/Scared Spa.WAV"
			]
		},
		"Tired": {
			"langs": [["Tired"], ["تَ", "عْ", "بان"], ["Ta", "ʿ", "ban"], ["つ", "か", "れ", "た"], ["Tsu", "ka", "re", "ta"], ["Can", "sa", "do"]],
			"scene": preload("res://assets/emotions/scenes/Tired.tscn"),
			"sound": [
				"res://assets/emotions/sound/Tired.WAV",
				"res://assets/emotions/sound/Tired Ara.WAV",
				"res://assets/emotions/sound/Tired Jpn.WAV",
				"res://assets/emotions/sound/Tired Romaji.WAV",
				"res://assets/emotions/sound/Tired Spa.WAV"
			]
		},
		"Excited": {
			"langs": [["Excited"], ["مُ", "تَ", "حَمِّ", "س"], ["Mu", "ta", "ḥam", "mis"], ["わ", "く", "わ", "く"], ["Wa", "ku", "wa", "ku"], ["Emo", "cio", "na", "do"]],
			"scene": preload("res://assets/emotions/scenes/Excited.tscn"),
			"sound": [
				"res://assets/emotions/sound/Excited.WAV",
				"res://assets/emotions/sound/Excited Ara.WAV",
				"res://assets/emotions/sound/Excited Jpn.WAV",
				"res://assets/emotions/sound/Excited Romaji.WAV",
				"res://assets/emotions/sound/Excited Spa.WAV"
			]
		},
		"Calm": {
			"langs": [["Calm"], ["هادِ", "ئ"], ["Ha", "diʾ"], ["お", "だ", "や", "か"], ["O", "da", "ya", "ka"], ["Cal", "mo"]],
			"scene": preload("res://assets/emotions/scenes/Calm.tscn"),
			"sound": [
				"res://assets/emotions/sound/Calm.WAV",
				"res://assets/emotions/sound/Calm Ara.WAV",
				"res://assets/emotions/sound/Calm Jpn.WAV",
				"res://assets/emotions/sound/Calm Romaji.WAV",
				"res://assets/emotions/sound/Calm Spa.WAV"
			]
		},
		"Confused": {
			"langs": [["Confused"], ["مُ", "رْ", "تَبِ", "ك"], ["Mur", "ta", "bik"], ["ま", "よ", "っ", "て", "い", "る"], ["Ma", "yo", "tte", "i", "ru"], ["Con", "fun", "di", "do"]],
			"scene": preload("res://assets/emotions/scenes/Confused.tscn"),
			"sound": [
				"res://assets/emotions/sound/Confused.WAV",
				"res://assets/emotions/sound/Confused Ara.WAV",
				"res://assets/emotions/sound/Confused Jpn.WAV",
				"res://assets/emotions/sound/Confused Romaji.WAV",
				"res://assets/emotions/sound/Confused Spa.WAV"
			]
		},
		"Bored": {
			"langs": [["Bored"], ["مَلَ", "ان"], ["Ma", "lan"], ["たい", "く", "つ"], ["Tai", "ku", "tsu"], ["A", "bur", "ri", "do"]],
			"scene": preload("res://assets/emotions/scenes/Bored.tscn"),
			"sound": [
				"res://assets/emotions/sound/Bored.WAV",
				"res://assets/emotions/sound/Bored Ara.WAV",
				"res://assets/emotions/sound/Bored Jpn.WAV",
				"res://assets/emotions/sound/Bored Romaji.WAV",
				"res://assets/emotions/sound/Bored Spa.WAV"
			]
		},
		"Proud": {
			"langs": [["Proud"], ["فَ", "خور"], ["Fa", "khur"], ["ほ", "こ", "ら", "し", "い"], ["Ho", "ko", "ra", "shi", "i"], ["Or", "gu", "llo", "so"]],
			"scene": preload("res://assets/emotions/scenes/Proud.tscn"),
			"sound": [
				"res://assets/emotions/sound/Proud.WAV",
				"res://assets/emotions/sound/Proud Ara.WAV",
				"res://assets/emotions/sound/Proud Jpn.WAV",
				"res://assets/emotions/sound/Proud Romaji.WAV",
				"res://assets/emotions/sound/Proud Spa.WAV"
			]
		},
		"Embarrassed": {
			"langs": [["Embarrassed"], ["مُ", "حْ", "رَ", "ج"], ["Mu", "ḥ", "raj"], ["は", "ず", "か", "し", "い"], ["Ha", "zu", "ka", "shi", "i"], ["A", "ver", "gon", "za", "do"]],
			"scene": preload("res://assets/emotions/scenes/Embarrassed.tscn"),
			"sound": [
				"res://assets/emotions/sound/Embarrassed.WAV",
				"res://assets/emotions/sound/Embarrassed Ara.WAV",
				"res://assets/emotions/sound/Embarrassed Jpn.WAV",
				"res://assets/emotions/sound/Embarrassed Romaji.WAV",
				"res://assets/emotions/sound/Embarrassed Spa.WAV"
			]
		}
	}
	return emotions
