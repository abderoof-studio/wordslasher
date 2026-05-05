extends Resource
class_name StationaryLoader

func load_stationary():
	var stationary = {

		# Pencil
		"Pencil": {
			"langs": [["Pencil"], ["قل", "م"], ["Qa", "lam"], ["え", "ん", "ぴ", "つ"], ["En", "pi", "tsu"], ["Lá", "piz"]],
			"scene": preload("res://assets/stationary/scenes/Pencil.tscn"),
			"sound": [
				"res://assets/stationary/sound/Pencil.WAV",
				"res://assets/stationary/sound/Pencil Ara.WAV",
				"res://assets/stationary/sound/Pencil Jp.WAV",
				"res://assets/stationary/sound/Pencil Spa.WAV"
			]
		},

		# Pen
		"Pen": {
			"langs": [["Pen"], ["قل", "م ح", "بر"], ["Qa", "lam Hibr"], ["ペ", "ン"], ["Pe", "n"], ["Bo", "lí", "gra", "fo"]],
			"scene": preload("res://assets/stationary/scenes/Pen.tscn"),
			"sound": [
				"res://assets/stationary/sound/Pen.WAV",
				"res://assets/stationary/sound/Pen Ara.WAV",
				"res://assets/stationary/sound/Pen Jp.WAV",
				"res://assets/stationary/sound/Pen Spa.WAV"
			]
		},

		# Eraser
		"Eraser": {
			"langs": [["Eraser"], ["م", "محاة"], ["Mah", "ha"], ["け", "し", "ご", "む"], ["Ke", "shi", "go", "mu"], ["Go", "ma"]],
			"scene": preload("res://assets/stationary/scenes/Eraser.tscn"),
			"sound": [
				"res://assets/stationary/sound/Eraser.WAV",
				"res://assets/stationary/sound/Eraser Ara.WAV",
				"res://assets/stationary/sound/Eraser Jp.WAV",
				"res://assets/stationary/sound/Eraser Spa.WAV"
			]
		},

		# Ruler
		"Ruler": {
			"langs": [["Ruler"], ["م", "سطرة"], ["Mas", "tara"], ["じょ", "う", "ぎ"], ["Jō", "gi"], ["Re", "gla"]],
			"scene": preload("res://assets/stationary/scenes/Ruler.tscn"),
			"sound": [
				"res://assets/stationary/sound/Ruler.WAV",
				"res://assets/stationary/sound/Ruler Ara.WAV",
				"res://assets/stationary/sound/Ruler Jp.WAV",
				"res://assets/stationary/sound/Ruler Spa.WAV"
			]
		},

		# Notebook
		"Notebook": {
			"langs": [["Notebook"], ["د", "فتر"], ["Daf", "tar"], ["ノ", "ー", "ト"], ["Nō", "to"], ["Cua", "der", "no"]],
			"scene": preload("res://assets/stationary/scenes/Notebook.tscn"),
			"sound": [
				"res://assets/stationary/sound/Notebook.WAV",
				"res://assets/stationary/sound/Notebook Ara.WAV",
				"res://assets/stationary/sound/Notebook Jp.WAV",
				"res://assets/stationary/sound/Notebook Spa.WAV"
			]
		},

		# Book
		"Book": {
			"langs": [["Book"], ["ك", "تاب"], ["Ki", "tab"], ["ほ", "ん"], ["Ho", "n"], ["Li", "bro"]],
			"scene": preload("res://assets/stationary/scenes/Book.tscn"),
			"sound": [
				"res://assets/stationary/sound/Book.WAV",
				"res://assets/stationary/sound/Book Ara.WAV",
				"res://assets/stationary/sound/Book Jp.WAV",
				"res://assets/stationary/sound/Book Spa.WAV"
			]
		},

		# Scissors
		"Scissors": {
			"langs": [["Scissors"], ["م", "قص"], ["Mi", "qas"], ["は", "さ", "み"], ["Ha", "sa", "mi"], ["Ti", "je", "ras"]],
			"scene": preload("res://assets/stationary/scenes/Scissors.tscn"),
			"sound": [
				"res://assets/stationary/sound/Scissors.WAV",
				"res://assets/stationary/sound/Scissors Ara.WAV",
				"res://assets/stationary/sound/Scissors Jp.WAV",
				"res://assets/stationary/sound/Scissors Spa.WAV"
			]
		},

		# Glue
		"Glue": {
			"langs": [["Glue"], ["غ", "راء"], ["Ghi", "ra"], ["の", "り"], ["No", "ri"], ["Pe", "ga", "men", "to"]],
			"scene": preload("res://assets/stationary/scenes/Glue.tscn"),
			"sound": [
				"res://assets/stationary/sound/Glue.WAV",
				"res://assets/stationary/sound/Glue Ara.WAV",
				"res://assets/stationary/sound/Glue Jp.WAV",
				"res://assets/stationary/sound/Glue Spa.WAV"
			]
		},

		# Sharpener
		"Sharpener": {
			"langs": [["Sharpener"], ["م", "براة"], ["Mib", "ra"], ["え", "ん", "ぴ", "つ", "け", "ず", "り"], ["Enpitsu", "kezuri"], ["Sa", "ca", "pun", "tas"]],
			"scene": preload("res://assets/stationary/scenes/Sharpener.tscn"),
			"sound": [
				"res://assets/stationary/sound/Sharpener.WAV",
				"res://assets/stationary/sound/Sharpener Ara.WAV",
				"res://assets/stationary/sound/Sharpener Jp.WAV",
				"res://assets/stationary/sound/Sharpener Spa.WAV"
			]
		},
		# Stapler
		"Stapler": {
			"langs": [["Stapler"], ["دب", "اسة"], ["Dab", "basa"], ["ホ", "チ", "キ", "ス"], ["Ho", "chi", "ki", "su"], ["Gra", "pa", "do", "ra"]],
			"scene": preload("res://assets/stationary/scenes/Stapler.tscn"),
			"sound": [
				"res://assets/stationary/sound/Stapler.WAV",
				"res://assets/stationary/sound/Stapler Ara.WAV",
				"res://assets/stationary/sound/Stapler Jp.WAV",
				"res://assets/stationary/sound/Stapler Spa.WAV"
			]
		},

		# Calculator
		"Calculator": {
			"langs": [["Calculator"], ["حا", "سبة"], ["Ha", "siba"], ["電", "卓"], ["Den", "taku"], ["Cal", "cu", "la", "do", "ra"]],
			"scene": preload("res://assets/stationary/scenes/Calculator.tscn"),
			"sound": [
				"res://assets/stationary/sound/Calculator.WAV",
				"res://assets/stationary/sound/Calculator Ara.WAV",
				"res://assets/stationary/sound/Calculator Jp.WAV",
				"res://assets/stationary/sound/Calculator Spa.WAV"
			]
		},

		# Paint
		"Paint": {
			"langs": [["Paint"], ["طل", "اء"], ["Ti", "la"], ["ペ", "ン", "キ"], ["Pen", "ki"], ["Pin", "tu", "ra"]],
			"scene": preload("res://assets/stationary/scenes/Paint.tscn"),
			"sound": [
				"res://assets/stationary/sound/Paint.WAV",
				"res://assets/stationary/sound/Paint Ara.WAV",
				"res://assets/stationary/sound/Paint Jp.WAV",
				"res://assets/stationary/sound/Paint Spa.WAV"
			]
		},

		# Paint Brush
		"PaintBrush": {
			"langs": [["Paint Brush"], ["فر", "شاة"], ["Far", "sha"], ["絵", "筆"], ["E", "fude"], ["Pin", "cel"]],
			"scene": preload("res://assets/stationary/scenes/PaintBrush.tscn"),
			"sound": [
				"res://assets/stationary/sound/PaintBrush.WAV",
				"res://assets/stationary/sound/PaintBrush Ara.WAV",
				"res://assets/stationary/sound/PaintBrush Jp.WAV",
				"res://assets/stationary/sound/PaintBrush Spa.WAV"
			]
		},

		# Easel (Isle)
		"Easel": {
			"langs": [["Easel"], ["حا", "مل ل", "وحة"], ["Ha", "mil Law", "ha"], ["イ", "ー", "ゼ", "ル"], ["Ī", "ze", "ru"], ["Ca", "ba", "lle", "te"]],
			"scene": preload("res://assets/stationary/scenes/Easel.tscn"),
			"sound": [
				"res://assets/stationary/sound/Easel.WAV",
				"res://assets/stationary/sound/Easel Ara.WAV",
				"res://assets/stationary/sound/Easel Jp.WAV",
				"res://assets/stationary/sound/Easel Spa.WAV"
			]
		},

		# Paper Clip
		"PaperClip": {
			"langs": [["Paper Clip"], ["مش", "بك و", "رق"], ["Mush", "bak Waraq"], ["ク", "リ", "ッ", "プ"], ["Ku", "ri", "ppu"], ["Clip"]],
			"scene": preload("res://assets/stationary/scenes/PaperClip.tscn"),
			"sound": [
				"res://assets/stationary/sound/PaperClip.WAV",
				"res://assets/stationary/sound/PaperClip Ara.WAV",
				"res://assets/stationary/sound/PaperClip Jp.WAV",
				"res://assets/stationary/sound/PaperClip Spa.WAV"
			]
		},

		# Chalk
		"Chalk": {
			"langs": [["Chalk"], ["طب", "اشير"], ["Tib", "ashir"], ["チョ", "ー", "ク"], ["Chō", "ku"], ["Ti", "za"]],
			"scene": preload("res://assets/stationary/scenes/Chalk.tscn"),
			"sound": [
				"res://assets/stationary/sound/Chalk.WAV",
				"res://assets/stationary/sound/Chalk Ara.WAV",
				"res://assets/stationary/sound/Chalk Jp.WAV",
				"res://assets/stationary/sound/Chalk Spa.WAV"
			]
		},

		# Certificate
		"Certificate": {
			"langs": [["Certificate"], ["ش", "هادة"], ["Sha", "hada"], ["証", "明", "書"], ["Shō", "mei", "sho"], ["Cer", "ti", "fi", "ca", "do"]],
			"scene": preload("res://assets/stationary/scenes/Certificate.tscn"),
			"sound": [
				"res://assets/stationary/sound/Certificate.WAV",
				"res://assets/stationary/sound/Certificate Ara.WAV",
				"res://assets/stationary/sound/Certificate Jp.WAV",
				"res://assets/stationary/sound/Certificate Spa.WAV"
			]
		},

		# Pin
		"Pin": {
			"langs": [["Pin"], ["دب", "وس"], ["Dab", "boos"], ["ピ", "ン"], ["Pi", "n"], ["Chi", "ni", "che"]],
			"scene": preload("res://assets/stationary/scenes/Pin.tscn"),
			"sound": [
				"res://assets/stationary/sound/Pin.WAV",
				"res://assets/stationary/sound/Pin Ara.WAV",
				"res://assets/stationary/sound/Pin Jp.WAV",
				"res://assets/stationary/sound/Pin Spa.WAV"
			]
		},

		# Board
		"Board": {
			"langs": [["Board"], ["لو", "حة"], ["Law", "ha"], ["ボ", "ー", "ド"], ["Bō", "do"], ["Pi", "za", "rrón"]],
			"scene": preload("res://assets/stationary/scenes/Board.tscn"),
			"sound": [
				"res://assets/stationary/sound/Board.WAV",
				"res://assets/stationary/sound/Board Ara.WAV",
				"res://assets/stationary/sound/Board Jp.WAV",
				"res://assets/stationary/sound/Board Spa.WAV"
			]
		},

		# Blocks
		"Blocks": {
			"langs": [["Blocks"], ["مك", "عبات"], ["Mu", "ka", "bat"], ["ブ", "ロ", "ッ", "ク"], ["Bu", "rok", "ku"], ["Blo", "ques"]],
			"scene": preload("res://assets/stationary/scenes/Blocks.tscn"),
			"sound": [
				"res://assets/stationary/sound/Blocks.WAV",
				"res://assets/stationary/sound/Blocks Ara.WAV",
				"res://assets/stationary/sound/Blocks Jp.WAV",
				"res://assets/stationary/sound/Blocks Spa.WAV"
			]
		}
	}

	return stationary
