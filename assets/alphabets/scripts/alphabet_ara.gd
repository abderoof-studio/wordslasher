extends Resource
class_name AlphabetAra

func load_arabic():
	var alphabet = {
		"Alif": {
			"langs": [["أ"], ["أ","لف"], ["A", "Lif"]],
			"scene": preload("res://assets/alphabets/scenes/ara/1.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Alif.WAV", "res://assets/alphabet/Arabic/sound/Alif A.WAV"]
		},
		"Baa": {
			"langs": [["ب"], ["با","ء"], ["Baa"]],
			"scene": preload("res://assets/alphabets/scenes/ara/2.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Ba.WAV", "res://assets/alphabet/Arabic/sound/Ba B.WAV"]
		},
		"Taa": {
			"langs": [["ت"], ["تا","ء"], ["Taa"]],
			"scene": preload("res://assets/alphabets/scenes/ara/3.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Taa.WAV"]
		},
		"Thaa": {
			"langs": [["ث"], ["ثا","ء"], ["Thaa"]],
			"scene": preload("res://assets/alphabets/scenes/ara/4.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Thaa.WAV"]
		},
		"Jeem": {
			"langs": [["ج"], ["جي","م"], ["Jeem"]],
			"scene": preload("res://assets/alphabets/scenes/ara/5.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Jeem.WAV"]
		},
		"Haa": {
			"langs": [["ح"], ["حا","ء"], ["Haa"]],
			"scene": preload("res://assets/alphabets/scenes/ara/6.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Haa.WAV"]
		},
		"Khaa": {
			"langs": [["خ"], ["خا","ء"], ["Khaa"]],
			"scene": preload("res://assets/alphabets/scenes/ara/7.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Khaa.WAV"]
		},
		"Daal": {
			"langs": [["د"], ["دا","ل"], ["Daal"]],
			"scene": preload("res://assets/alphabets/scenes/ara/8.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Daal.WAV"]
		},
		"Dhaal": {
			"langs": [["ذ"], ["ذا","ل"], ["Dhaal"]],
			"scene": preload("res://assets/alphabets/scenes/ara/9.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Dhaal.WAV"]
		},
		"Raa": {
			"langs": [["ر"], ["را"], ["Raa"]],
			"scene": preload("res://assets/alphabets/scenes/ara/10.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Raa.WAV"]
		},
		"Zay": {
			"langs": [["ز"], ["زا","ي"], ["Zay"]],
			"scene": preload("res://assets/alphabets/scenes/ara/11.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Zay.WAV"]
		},
		"Seen": {
			"langs": [["س"], ["سي","ن"], ["Seen"]],
			"scene": preload("res://assets/alphabets/scenes/ara/12.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Seen.WAV"]
		},
		"Sheen": {
			"langs": [["ش"], ["شي","ن"], ["Sheen"]],
			"scene": preload("res://assets/alphabets/scenes/ara/13.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Sheen.WAV"]
		},
		"Saad": {
			"langs": [["ص"], ["صا","د"], ["Saad"]],
			"scene": preload("res://assets/alphabets/scenes/ara/14.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Saad.WAV"]
		},
		"Daad": {
			"langs": [["ض"], ["ضا","د"], ["Daad"]],
			"scene": preload("res://assets/alphabets/scenes/ara/15.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Daad.WAV"]
		},
		"Taa'": {
			"langs": [["ط"], ["طا"], ["Taa'"]],
			"scene": preload("res://assets/alphabets/scenes/ara/16.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Taa.WAV"]
		},
		"Dhaa'": {
			"langs": [["ظ"], ["ظا"], ["Dhaa'"]],
			"scene": preload("res://assets/alphabets/scenes/ara/17.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Dhaa.WAV"]
		},
		"Ayn": {
			"langs": [["ع"], ["عي","ن"], ["Ayn"]],
			"scene": preload("res://assets/alphabets/scenes/ara/18.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Ayn.WAV"]
		},
		"Ghayn": {
			"langs": [["غ"], ["غي","ن"], ["Ghayn"]],
			"scene": preload("res://assets/alphabets/scenes/ara/19.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Ghayn.WAV"]
		},
		"Faa": {
			"langs": [["ف"], ["فا","ء"], ["Faa"]],
			"scene": preload("res://assets/alphabets/scenes/ara/20.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Faa.WAV"]
		},
		"Qaaf": {
			"langs": [["ق"], ["قا","ف"], ["Qaaf"]],
			"scene": preload("res://assets/alphabets/scenes/ara/21.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Qaaf.WAV"]
		},
		"Kaaf": {
			"langs": [["ك"], ["كا","ف"], ["Kaaf"]],
			"scene": preload("res://assets/alphabets/scenes/ara/22.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Kaaf.WAV"]
		},
		"Laam": {
			"langs": [["ل"], ["لا","م"], ["Laam"]],
			"scene": preload("res://assets/alphabets/scenes/ara/23.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Laam.WAV"]
		},
		"Meem": {
			"langs": [["م"], ["مي","م"], ["Meem"]],
			"scene": preload("res://assets/alphabets/scenes/ara/24.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Meem.WAV"]
		},
		"Noon": {
			"langs": [["ن"], ["نو","ن"], ["Noon"]],
			"scene": preload("res://assets/alphabets/scenes/ara/25.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Noon.WAV"]
		},
		"Ha": {
			"langs": [["هـ"], ["ها"], ["Ha"]],
			"scene": preload("res://assets/alphabets/scenes/ara/26.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Ha.WAV"]
		},
		"Waw": {
			"langs": [["و"], ["وا","و"], ["Waw"]],
			"scene": preload("res://assets/alphabets/scenes/ara/27.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Waw.WAV"]
		},
		"Yaa": {
			"langs": [["ي"], ["يا"], ["Yaa"]],
			"scene": preload("res://assets/alphabets/scenes/ara/28.tscn"),
			"sound": ["res://assets/alphabet/Arabic/sound/Yaa.WAV"]
		}
	}
	return alphabet
