func load_verbs():
	var verbs = {
		"Be": {
			"langs": [["Be"], ["يكون"], ["Yakūn"], ["です"], ["Desu"], ["Ser / Estar"]],
			"scene": preload("res://assets/verbs/scenes/Be.tscn"),
			"sound": ["res://assets/verbs/sound/Be.wav"]
		},

		"Have": {
			"langs": [["Have"], ["يملك"], ["Yamlik"], ["もつ"], ["Motsu"], ["Tener"]],
			"scene": preload("res://assets/verbs/scenes/Have.tscn"),
			"sound": ["res://assets/verbs/sound/Have.wav"]
		},

		"Do": {
			"langs": [["Do"], ["يفعل"], ["Yaf‘al"], ["する"], ["Suru"], ["Hacer"]],
			"scene": preload("res://assets/verbs/scenes/Do.tscn"),
			"sound": ["res://assets/verbs/sound/Do.wav"]
		},

		"Go": {
			"langs": [["Go"], ["يذهب"], ["Yadhhab"], ["いく"], ["Iku"], ["Ir"]],
			"scene": preload("res://assets/verbs/scenes/Go.tscn"),
			"sound": ["res://assets/verbs/sound/Go.wav"]
		},

		"Come": {
			"langs": [["Come"], ["يأتي"], ["Ya’ti"], ["くる"], ["Kuru"], ["Venir"]],
			"scene": preload("res://assets/verbs/scenes/Come.tscn"),
			"sound": ["res://assets/verbs/sound/Come.wav"]
		},

		"Eat": {
			"langs": [["Eat"], ["يأكل"], ["Ya’kul"], ["たべる"], ["Taberu"], ["Comer"]],
			"scene": preload("res://assets/verbs/scenes/Eat.tscn"),
			"sound": ["res://assets/verbs/sound/Eat.wav"]
		},

		"Drink": {
			"langs": [["Drink"], ["يشرب"], ["Yashrab"], ["のむ"], ["Nomu"], ["Beber"]],
			"scene": preload("res://assets/verbs/scenes/Drink.tscn"),
			"sound": ["res://assets/verbs/sound/Drink.wav"]
		},

		"See": {
			"langs": [["See"], ["يرى"], ["Yara"], ["みる"], ["Miru"], ["Ver"]],
			"scene": preload("res://assets/verbs/scenes/See.tscn"),
			"sound": ["res://assets/verbs/sound/See.wav"]
		},

		"Hear": {
			"langs": [["Hear"], ["يسمع"], ["Yasma‘"], ["きく"], ["Kiku"], ["Oír"]],
			"scene": preload("res://assets/verbs/scenes/Hear.tscn"),
			"sound": ["res://assets/verbs/sound/Hear.wav"]
		},

		"Say": {
			"langs": [["Say"], ["يقول"], ["Yaqul"], ["いう"], ["Iu"], ["Decir"]],
			"scene": preload("res://assets/verbs/scenes/Say.tscn"),
			"sound": ["res://assets/verbs/sound/Say.wav"]
		},

		"Speak": {
			"langs": [["Speak"], ["يتحدث"], ["Yatahaddath"], ["はなす"], ["Hanasu"], ["Hablar"]],
			"scene": preload("res://assets/verbs/scenes/Speak.tscn"),
			"sound": ["res://assets/verbs/sound/Speak.wav"]
		},

		"Read": {
			"langs": [["Read"], ["يقرأ"], ["Yaqra’"], ["よむ"], ["Yomu"], ["Leer"]],
			"scene": preload("res://assets/verbs/scenes/Read.tscn"),
			"sound": ["res://assets/verbs/sound/Read.wav"]
		},

		"Write": {
			"langs": [["Write"], ["يكتب"], ["Yaktub"], ["かく"], ["Kaku"], ["Escribir"]],
			"scene": preload("res://assets/verbs/scenes/Write.tscn"),
			"sound": ["res://assets/verbs/sound/Write.wav"]
		},

		"Sleep": {
			"langs": [["Sleep"], ["ينام"], ["Yanām"], ["ねる"], ["Neru"], ["Dormir"]],
			"scene": preload("res://assets/verbs/scenes/Sleep.tscn"),
			"sound": ["res://assets/verbs/sound/Sleep.wav"]
		},

		"Walk": {
			"langs": [["Walk"], ["يمشي"], ["Yamshi"], ["あるく"], ["Aruku"], ["Caminar"]],
			"scene": preload("res://assets/verbs/scenes/Walk.tscn"),
			"sound": ["res://assets/verbs/sound/Walk.wav"]
		},

		"Run": {
			"langs": [["Run"], ["يجري"], ["Yajri"], ["はしる"], ["Hashiru"], ["Correr"]],
			"scene": preload("res://assets/verbs/scenes/Run.tscn"),
			"sound": ["res://assets/verbs/sound/Run.wav"]
		},

		"Sit": {
			"langs": [["Sit"], ["يجلس"], ["Yajlis"], ["すわる"], ["Suwaru"], ["Sentarse"]],
			"scene": preload("res://assets/verbs/scenes/Sit.tscn"),
			"sound": ["res://assets/verbs/sound/Sit.wav"]
		},

		"Stand": {
			"langs": [["Stand"], ["يقف"], ["Yaqif"], ["たつ"], ["Tatsu"], ["Pararse"]],
			"scene": preload("res://assets/verbs/scenes/Stand.tscn"),
			"sound": ["res://assets/verbs/sound/Stand.wav"]
		},

		"Give": {
			"langs": [["Give"], ["يعطي"], ["Yu‘ti"], ["あげる"], ["Ageru"], ["Dar"]],
			"scene": preload("res://assets/verbs/scenes/Give.tscn"),
			"sound": ["res://assets/verbs/sound/Give.wav"]
		},

		"Take": {
			"langs": [["Take"], ["يأخذ"], ["Ya’khudh"], ["とる"], ["Toru"], ["Tomar"]],
			"scene": preload("res://assets/verbs/scenes/Take.tscn"),
			"sound": ["res://assets/verbs/sound/Take.wav"]
		},

		"Open": {
			"langs": [["Open"], ["يفتح"], ["Yaftah"], ["あける"], ["Akeru"], ["Abrir"]],
			"scene": preload("res://assets/verbs/scenes/Open.tscn"),
			"sound": ["res://assets/verbs/sound/Open.wav"]
		},

		"Close": {
			"langs": [["Close"], ["يغلق"], ["Yughliq"], ["しめる"], ["Shimeru"], ["Cerrar"]],
			"scene": preload("res://assets/verbs/scenes/Close.tscn"),
			"sound": ["res://assets/verbs/sound/Close.wav"]
		},

		"Make": {
			"langs": [["Make"], ["يصنع"], ["Yasna‘"], ["つくる"], ["Tsukuru"], ["Hacer"]],
			"scene": preload("res://assets/verbs/scenes/Make.tscn"),
			"sound": ["res://assets/verbs/sound/Make.wav"]
		},

		"Use": {
			"langs": [["Use"], ["يستخدم"], ["Yastakhdim"], ["つかう"], ["Tsukau"], ["Usar"]],
			"scene": preload("res://assets/verbs/scenes/Use.tscn"),
			"sound": ["res://assets/verbs/sound/Use.wav"]
		},

		"Play": {
			"langs": [["Play"], ["يلعب"], ["Yal‘ab"], ["あそぶ"], ["Asobu"], ["Jugar"]],
			"scene": preload("res://assets/verbs/scenes/Play.tscn"),
			"sound": ["res://assets/verbs/sound/Play.wav"]
		},

		"Work": {
			"langs": [["Work"], ["يعمل"], ["Ya‘mal"], ["はたらく"], ["Hataraku"], ["Trabajar"]],
			"scene": preload("res://assets/verbs/scenes/Work.tscn"),
			"sound": ["res://assets/verbs/sound/Work.wav"]
		},

		"Study": {
			"langs": [["Study"], ["يدرس"], ["Yadrus"], ["べんきょうする"], ["Benkyō suru"], ["Estudiar"]],
			"scene": preload("res://assets/verbs/scenes/Study.tscn"),
			"sound": ["res://assets/verbs/sound/Study.wav"]
		},

		"Help": {
			"langs": [["Help"], ["يساعد"], ["Yusa‘id"], ["てつだう"], ["Tetsudau"], ["Ayudar"]],
			"scene": preload("res://assets/verbs/scenes/Help.tscn"),
			"sound": ["res://assets/verbs/sound/Help.wav"]
		},

		"Buy": {
			"langs": [["Buy"], ["يشتري"], ["Yashtari"], ["かう"], ["Kau"], ["Comprar"]],
			"scene": preload("res://assets/verbs/scenes/Buy.tscn"),
			"sound": ["res://assets/verbs/sound/Buy.wav"]
		},

		"Sell": {
			"langs": [["Sell"], ["يبيع"], ["Yabi‘"], ["うる"], ["Uru"], ["Vender"]],
			"scene": preload("res://assets/verbs/scenes/Sell.tscn"),
			"sound": ["res://assets/verbs/sound/Sell.wav"]
		},

		"Wait": {
			"langs": [["Wait"], ["ينتظر"], ["Yantazir"], ["まつ"], ["Matsu"], ["Esperar"]],
			"scene": preload("res://assets/verbs/scenes/Wait.tscn"),
			"sound": ["res://assets/verbs/sound/Wait.wav"]
		},

		"Love": {
			"langs": [["Love"], ["يحب"], ["Yuhibb"], ["あいする"], ["Aisuru"], ["Amar"]],
			"scene": preload("res://assets/verbs/scenes/Love.tscn"),
			"sound": ["res://assets/verbs/sound/Love.wav"]
		},

		"Like": {
			"langs": [["Like"], ["يحب"], ["Yuhibb"], ["すき"], ["Suki"], ["Gustar"]],
			"scene": preload("res://assets/verbs/scenes/Like.tscn"),
			"sound": ["res://assets/verbs/sound/Like.wav"]
		},

		"Wash": {
			"langs": [["Wash"], ["يغسل"], ["Yaghsl"], ["あらう"], ["Arau"], ["Lavar"]],
			"scene": preload("res://assets/verbs/scenes/Wash.tscn"),
			"sound": ["res://assets/verbs/sound/Wash.wav"]
		},

		"Cook": {
			"langs": [["Cook"], ["يطبخ"], ["Yatbukh"], ["りょうりする"], ["Ryōri suru"], ["Cocinar"]],
			"scene": preload("res://assets/verbs/scenes/Cook.tscn"),
			"sound": ["res://assets/verbs/sound/Cook.wav"]
		},

		"Clean": {
			"langs": [["Clean"], ["ينظف"], ["Yunazzif"], ["そうじする"], ["Sōji suru"], ["Limpiar"]],
			"scene": preload("res://assets/verbs/scenes/Clean.tscn"),
			"sound": ["res://assets/verbs/sound/Clean.wav"]
		}
	}

	return verbs
