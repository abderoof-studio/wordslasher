extends Resource
class_name AlphabetJap

func load_japanese():
	var alphabet = {
		"A": {
			"langs": [["あ"], [""], [""], ["A"], ["A as in Apple"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/1.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/A.WAV", "res://assets/alphabet/Japanese/sound/A Alt.WAV"]
		},
		"I": {
			"langs": [["い"], [""], [""], ["I"], ["I as in Ink"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/2.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/I.WAV", "res://assets/alphabet/Japanese/sound/I Alt.WAV"]
		},
		"U": {
			"langs": [["う"], [""], [""], ["U"], ["U as in Ugh"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/3.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/U.WAV", "res://assets/alphabet/Japanese/sound/U Alt.WAV"]
		},
		"E": {
			"langs": [["え"], [""], [""], ["E"], ["E as in Elephant"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/4.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/E.WAV", "res://assets/alphabet/Japanese/sound/E Alt.WAV"]
		},
		"O": {
			"langs": [["お"], [""], [""], ["O"], ["O as in Orange"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/5.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/O.WAV", "res://assets/alphabet/Japanese/sound/O Alt.WAV"]
		},
		"Ka": {
			"langs": [["か"], [""], [""], ["Ka"], ["Ka as in Car"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/6.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ka.WAV", "res://assets/alphabet/Japanese/sound/Ka Alt.WAV"]
		},
		"Ki": {
			"langs": [["き"], [""], [""], ["Ki"], ["Ki as in Key"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/7.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ki.WAV", "res://assets/alphabet/Japanese/sound/Ki Alt.WAV"]
		},
		"Ku": {
			"langs": [["く"], [""], [""], ["Ku"], ["Ku as in Cool"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/8.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ku.WAV", "res://assets/alphabet/Japanese/sound/Ku Alt.WAV"]
		},
		"Ke": {
			"langs": [["け"], [""], [""], ["Ke"], ["Ke as in Kettle"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/9.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ke.WAV", "res://assets/alphabet/Japanese/sound/Ke Alt.WAV"]
		},
		"Ko": {
			"langs": [["こ"], [""], [""], ["Ko"], ["Ko as in Coffee"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/10.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ko.WAV", "res://assets/alphabet/Japanese/sound/Ko Alt.WAV"]
		},
		"Sa": {
			"langs": [["さ"], [""], [""], ["Sa"], ["Sa as in Salad"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/11.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Sa.WAV", "res://assets/alphabet/Japanese/sound/Sa Alt.WAV"]
		},
		"Shi": {
			"langs": [["し"], [""], [""], ["Shi"], ["Shi as in She"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/12.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Shi.WAV", "res://assets/alphabet/Japanese/sound/Shi Alt.WAV"]
		},
		"Su": {
			"langs": [["す"], [""], [""], ["Su"], ["Su as in Soup"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/13.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Su.WAV", "res://assets/alphabet/Japanese/sound/Su Alt.WAV"]
		},
		"Se": {
			"langs": [["せ"], [""], [""], ["Se"], ["Se as in Seven"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/14.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Se.WAV", "res://assets/alphabet/Japanese/sound/Se Alt.WAV"]
		},
		"So": {
			"langs": [["そ"], [""], [""], ["So"], ["So as in Soda"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/15.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/So.WAV", "res://assets/alphabet/Japanese/sound/So Alt.WAV"]
		},
		"Ta": {
			"langs": [["た"], [""], [""], ["Ta"], ["Ta as in Table"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/16.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ta.WAV", "res://assets/alphabet/Japanese/sound/Ta Alt.WAV"]
		},
		"Chi": {
			"langs": [["ち"], [""], [""], ["Chi"], ["Chi as in Cheese"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/17.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Chi.WAV", "res://assets/alphabet/Japanese/sound/Chi Alt.WAV"]
		},
		"Tsu": {
			"langs": [["つ"], [""], [""], ["Tsu"], ["Tsu as in Tsunami"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/18.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Tsu.WAV", "res://assets/alphabet/Japanese/sound/Tsu Alt.WAV"]
		},
		"Te": {
			"langs": [["て"], [""], [""], ["Te"], ["Te as in Ten"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/19.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Te.WAV", "res://assets/alphabet/Japanese/sound/Te Alt.WAV"]
		},
		"To": {
			"langs": [["と"], [""], [""], ["To"], ["To as in Top"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/20.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/To.WAV", "res://assets/alphabet/Japanese/sound/To Alt.WAV"]
		},
		"Na": {
			"langs": [["な"], [""], [""], ["Na"], ["Na as in Nap"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/21.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Na.WAV", "res://assets/alphabet/Japanese/sound/Na Alt.WAV"]
		},
		"Ni": {
			"langs": [["に"], [""], [""], ["Ni"], ["Ni as in Needle"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/22.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ni.WAV", "res://assets/alphabet/Japanese/sound/Ni Alt.WAV"]
		},
		"Nu": {
			"langs": [["ぬ"], [""], [""], ["Nu"], ["Nu as in Noodle"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/23.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Nu.WAV", "res://assets/alphabet/Japanese/sound/Nu Alt.WAV"]
		},
		"Ne": {
			"langs": [["ね"], [""], [""], ["Ne"], ["Ne as in Net"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/24.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ne.WAV", "res://assets/alphabet/Japanese/sound/Ne Alt.WAV"]
		},
		"No": {
			"langs": [["の"], [""], [""], ["No"], ["No as in Nose"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/25.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/No.WAV", "res://assets/alphabet/Japanese/sound/No Alt.WAV"]
		},
		"Ha": {
			"langs": [["は"], [""], [""], ["Ha"], ["Ha as in Hat"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/26.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ha.WAV", "res://assets/alphabet/Japanese/sound/Ha Alt.WAV"]
		},
		"Hi": {
			"langs": [["ひ"], [""], [""], ["Hi"], ["Hi as in Hill"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/27.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Hi.WAV", "res://assets/alphabet/Japanese/sound/Hi Alt.WAV"]
		},
		"Fu": {
			"langs": [["ふ"], [""], [""], ["Fu"], ["Fu as in Food"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/28.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Fu.WAV", "res://assets/alphabet/Japanese/sound/Fu Alt.WAV"]
		},
		"He": {
			"langs": [["へ"], [""], [""], ["He"], ["He as in Help"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/29.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/He.WAV", "res://assets/alphabet/Japanese/sound/He Alt.WAV"]
		},
		"Ho": {
			"langs": [["ほ"], [""], [""], ["Ho"], ["Ho as in Home"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/30.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ho.WAV", "res://assets/alphabet/Japanese/sound/Ho Alt.WAV"]
		},
		"Ma": {
			"langs": [["ま"], [""], [""], ["Ma"], ["Ma as in Map"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/31.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ma.WAV", "res://assets/alphabet/Japanese/sound/Ma Alt.WAV"]
		},
		"Mi": {
			"langs": [["み"], [""], [""], ["Mi"], ["Mi as in Milk"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/32.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Mi.WAV", "res://assets/alphabet/Japanese/sound/Mi Alt.WAV"]
		},
		"Mu": {
			"langs": [["む"], [""], [""], ["Mu"], ["Mu as in Music"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/33.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Mu.WAV", "res://assets/alphabet/Japanese/sound/Mu Alt.WAV"]
		},
		"Me": {
			"langs": [["め"], [""], [""], ["Me"], ["Me as in Metal"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/34.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Me.WAV", "res://assets/alphabet/Japanese/sound/Me Alt.WAV"]
		},
		"Mo": {
			"langs": [["も"], [""], [""], ["Mo"], ["Mo as in Money"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/35.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Mo.WAV", "res://assets/alphabet/Japanese/sound/Mo Alt.WAV"]
		},
		"Ra": {
			"langs": [["ら"], [""], [""], ["Ra"], ["Ra as in Rabbit"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/36.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ra.WAV", "res://assets/alphabet/Japanese/sound/Ra Alt.WAV"]
		},
		"Ri": {
			"langs": [["り"], [""], [""], ["Ri"], ["Ri as in Ring"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/37.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ri.WAV", "res://assets/alphabet/Japanese/sound/Ri Alt.WAV"]
		},
		"Ru": {
			"langs": [["る"], [""], [""], ["Ru"], ["Ru as in Ruby"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/38.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ru.WAV", "res://assets/alphabet/Japanese/sound/Ru Alt.WAV"]
		},
		"Re": {
			"langs": [["れ"], [""], [""], ["Re"], ["Re as in Red"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/39.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Re.WAV", "res://assets/alphabet/Japanese/sound/Re Alt.WAV"]
		},
		"Ro": {
			"langs": [["ろ"], [""], [""], ["Ro"], ["Ro as in Road"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/40.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ro.WAV", "res://assets/alphabet/Japanese/sound/Ro Alt.WAV"]
		},
		"Ya": {
			"langs": [["や"], [""], [""], ["Ya"], ["Ya as in Yard"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/41.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Ya.WAV", "res://assets/alphabet/Japanese/sound/Ya Alt.WAV"]
		},
		"Yu": {
			"langs": [["ゆ"], [""], [""], ["Yu"], ["Yu as in You"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/42.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Yu.WAV", "res://assets/alphabet/Japanese/sound/Yu Alt.WAV"]
		},
		"Yo": {
			"langs": [["よ"], [""], [""], ["Yo"], ["Yo as in Yoga"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/43.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Yo.WAV", "res://assets/alphabet/Japanese/sound/Yo Alt.WAV"],
		},
		"Wa": {
			"langs": [["わ"], [""], [""], ["Wa"], ["Wa as in Water"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/44.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Wa.WAV", "res://assets/alphabet/Japanese/sound/Wa Alt.WAV"]
		},
		"Wo": {
			"langs": [["を"], [""], [""], ["Wo"], ["Wo as in Wonder"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/45.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/Wo.WAV", "res://assets/alphabet/Japanese/sound/Wo Alt.WAV"]
		},
		"N": {
			"langs": [["ん"], [""], [""], ["N"], ["N as in Noon"], [""]],
			"scene": preload("res://assets/alphabets/scenes/jpn/46.tscn"),
			"sound": ["res://assets/alphabet/Japanese/sound/N.WAV", "res://assets/alphabet/Japanese/sound/N Alt.WAV"]
		}
	}
	return alphabet
