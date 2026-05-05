extends Resource
class_name AlphabetEng

func load_english():
	var alphabet = {
		"A": {
			"langs": [["A as in Avocado"], [""], [""], [""], [""], ["A de aguacate"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/1.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/A_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/A_Spanish.WAV"]
		},
		"B": {
			"langs": [["B as in Banana"], [""], [""], [""], [""], ["B de banana"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/2.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/B_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/B_Spanish.WAV"]
		},
		"C": {
			"langs": [["C as in Coconut"], [""], [""], [""], [""], ["C de coco"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/3.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/C_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/C_Spanish.WAV"]
		},
		"D": {
			"langs": [["D as in Date"], [""], [""], [""], [""], ["D de dátil"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/4.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/D_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/D_Spanish.WAV"]
		},
		"E": {
			"langs": [["E as in Elephant"], [""], [""], [""], [""], ["E de elefante"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/5.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/E_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/E_Spanish.WAV"]
		},
		"F": {
			"langs": [["F as in Fig"], [""], [""], [""], [""], ["F de fresa"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/6.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/F_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/F_Spanish.WAV"]
		},
		"G": {
			"langs": [["G as in Grape"], [""], [""], [""], [""], ["G de granada"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/7.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/G_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/G_Spanish.WAV"]
		},
		"H": {
		  "langs": [["H as in Hazelnut"], [""], [""], [""], [""], ["H de higo"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/8.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/H_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/H_Spanish.WAV"]
		},
		"I": {
		  "langs": [["I as in Ivy"], [""], [""], [""], [""], ["I de iguana"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/9.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/I_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/I_Spanish.WAV"]
		},
		"J": {
		  "langs": [["J as in Jaguar"], [""], [""], [""], [""], ["J de jaguar"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/10.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/J_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/J_Spanish.WAV"]
		},
		"K": {
		  "langs": [["K as in Ketchup"], [""], [""], [""], [""], ["K de kétchup"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/11.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/K_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/K_Spanish.WAV"]
		},
		"L": {
		  "langs": [["L as in Lemon"], [""], [""], [""], [""], ["L de limón"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/12.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/L_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/L_Spanish.WAV"]
		},
		"M": {
		  "langs": [["M as in Mulberry"], [""], [""], [""], [""], ["M de mora"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/13.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/M_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/M_Spanish.WAV"]
		},
		"N": {
			  "langs": [["N as in Nebula"], [""], [""], [""], [""], ["N de nebulosa"]],
			  "scene": preload("res://assets/alphabets/scenes/eng_spa/14.tscn"),
			  "sound": ["res://assets/alphabet/EnglishSpanish/sound/N_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/N_Spanish.WAV"]
		},
		"O": {
		  "langs": [["O as in Onion"], [""], [""], [""], [""], ["O de orégano"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/15.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/O_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/O_Spanish.WAV"]
		},
		"P": {
		  "langs": [["P as in Peony"], [""], [""], [""], [""], ["P de peonía"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/16.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/P_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/P_Spanish.WAV"]
		},
		"Q": {
		  "langs": [["Q as in Quokka"], [""], [""], [""], [""], ["Q de quokka"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/17.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/Q_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/Q_Spanish.WAV"]
		},
		"R": {
			"langs": [["R as in Raspberry"], [""], [""], [""], [""], ["R de rambutan"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/18.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/R_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/R_Spanish.WAV"]
		},
		"S": {
			"langs": [["S as in Strawberry"], [""], [""], [""], [""], ["S de sandía"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/19.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/S_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/S_Spanish.WAV"]
		},
		"T": {
			"langs": [["T as in Tangerine"], [""], [""], [""], [""], ["T de tamarindo"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/20.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/T_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/T_Spanish.WAV"]
		},
		"U": {
		  "langs": [["U as in Ukulele"], [""], [""], [""], [""], ["U de ukelele"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/21.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/U_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/U_Spanish.WAV"]
		},
		"V": {
			"langs": [["V as in Vanilla"], [""], [""], [""], [""], ["V de vainilla"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/22.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/V_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/V_Spanish.WAV"]
		},
		"W": {
			"langs": [["W as in Watermelon"], [""], [""], [""], [""], ["W de wampi"]],
			"scene": preload("res://assets/alphabets/scenes/eng_spa/23.tscn"),
			"sound": ["res://assets/alphabet/EnglishSpanish/sound/W_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/W_Spanish.WAV"]
		},
		"X": {
		  "langs": [["X as in Xylophone"], [""], [""], [""], [""], ["X de xilófono"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/24.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/X_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/X_Spanish.WAV"]
		},
		"Y": {
		  "langs": [["Y as in Yogurt"], [""], [""], [""], [""], ["Y de yogur"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/25.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/Y_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/Y_Spanish.WAV"]
		},
		"Z": {
		  "langs": [["Z as in Zebra"], [""], [""], [""], [""], ["Z de zapato"]],
		  "scene": preload("res://assets/alphabets/scenes/eng_spa/26.tscn"),
		  "sound": ["res://assets/alphabet/EnglishSpanish/sound/Z_English.WAV", "res://assets/alphabet/EnglishSpanish/sound/Z_Spanish.WAV"]
		}
	}
	return alphabet
