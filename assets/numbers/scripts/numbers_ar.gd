# numbers_ar.gd
extends Resource

# Format: ["first part of word", "second part of word", "transliteration1", "transliteration2"]
var names = {
	"1": ["وا", "حد", "wah", "hid"],       # One
	"2": ["اث", "نان", "ith", "nan"],     # Two
	"3": ["ثلا", "ثة", "tha", "latha"],   # Three
	"4": ["أر", "بعة", "ar", "ba'a"],     # Four
	"5": ["خم", "سة", "kh", "msa"],       # Five
	"6": ["ست", "ة", "sit", "ta"],        # Six
	"7": ["سب", "عة", "sab", "a'a"],      # Seven
	"8": ["ثم", "انية", "tham", "anya"], # Eight
	"9": ["تس", "عة", "tis", "a'a"],      # Nine
	"10": ["عش", "رة", "ash", "ra"]       # Ten
}

var sounds = {
	"1": "res://assets/numbers/Sound/arabic/1.WAV",
	"2": "res://assets/numbers/Sound/arabic/2.WAV",
	"3": "res://assets/numbers/Sound/arabic/3.WAV",
	"4": "res://assets/numbers/Sound/arabic/4.WAV",
	"5": "res://assets/numbers/Sound/arabic/5.WAV",
	"6": "res://assets/numbers/Sound/arabic/6.WAV",
	"7": "res://assets/numbers/Sound/arabic/7.WAV",
	"8": "res://assets/numbers/Sound/arabic/8.WAV",
	"9": "res://assets/numbers/Sound/arabic/9.WAV",
	"10": "res://assets/numbers/Sound/arabic/10.WAV"
}
