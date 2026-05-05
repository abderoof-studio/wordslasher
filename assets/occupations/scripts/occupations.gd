extends Node

# Function to load occupation words and their scenes/sounds
func load_occupations():
	var occupations = {
		"Doctor": {
			"langs": [["Doctor"], ["طبيب"], ["Tabib"], ["いしゃ"], ["Isha"], ["Doctor"]],
			"scene": preload("res://assets/occupations/scenes/Doctor.tscn"),
			"sound": [
				"res://assets/occupations/sound/Doctor.wav",
				"res://assets/occupations/sound/Doctor Ara.WAV",
				"res://assets/occupations/sound/Doctor Jp.WAV",
				"res://assets/occupations/sound/Doctor Spa.WAV"
			]
		},

		"Nurse": {
			"langs": [["Nurse"], ["ممرضة"], ["Mumarridah"], ["かんごし"], ["Kangoshi"], ["Enfermera"]],
			"scene": preload("res://assets/occupations/scenes/Nurse.tscn"),
			"sound": [
				"res://assets/occupations/sound/Nurse.wav",
				"res://assets/occupations/sound/Nurse Ara.WAV",
				"res://assets/occupations/sound/Nurse Jp.WAV",
				"res://assets/occupations/sound/Nurse Spa.WAV"
			]
		},

		"Teacher": {
			"langs": [["Teacher"], ["معلم"], ["Mu’allim"], ["せんせい"], ["Sensei"], ["Maestro"]],
			"scene": preload("res://assets/occupations/scenes/Teacher.tscn"),
			"sound": [
				"res://assets/occupations/sound/Teacher.wav",
				"res://assets/occupations/sound/Teacher Ara.WAV",
				"res://assets/occupations/sound/Teacher Jp.WAV",
				"res://assets/occupations/sound/Teacher Spa.WAV"
			]
		},

		"Police Officer": {
			"langs": [["Police", "Officer"], ["شرطي"], ["Shurti"], ["けいさつかん"], ["Keisatsukan"], ["Policía"]],
			"scene": preload("res://assets/occupations/scenes/PoliceOfficer.tscn"),
			"sound": [
				"res://assets/occupations/sound/PoliceOfficer.wav",
				"res://assets/occupations/sound/PoliceOfficer Ara.WAV",
				"res://assets/occupations/sound/PoliceOfficer Jp.WAV",
				"res://assets/occupations/sound/PoliceOfficer Spa.WAV"
			]
		},

		"Firefighter": {
			"langs": [["Firefighter"], ["رجل إطفاء"], ["Rajul Itfa’"], ["しょうぼうし"], ["Shōbōshi"], ["Bombero"]],
			"scene": preload("res://assets/occupations/scenes/Firefighter.tscn"),
			"sound": [
				"res://assets/occupations/sound/Firefighter.wav",
				"res://assets/occupations/sound/Firefighter Ara.WAV",
				"res://assets/occupations/sound/Firefighter Jp.WAV",
				"res://assets/occupations/sound/Firefighter Spa.WAV"
			]
		},

		#"Chef": {
			#"langs": [["Chef"], ["طباخ"], ["Tabbakh"], ["シェフ"], ["Shefu"], ["Cocinero"]],
			#"scene": preload("res://assets/occupations/scenes/Chef.tscn"),
			#"sound": [
				#"res://assets/occupations/sound/Chef.wav",
				#"res://assets/occupations/sound/Chef Ara.WAV",
				#"res://assets/occupations/sound/Chef Jp.WAV",
				#"res://assets/occupations/sound/Chef Spa.WAV"
			#]
		#},
#
		#"Farmer": {
			#"langs": [["Farmer"], ["فلاح"], ["Fallah"], ["のうか"], ["Nōka"], ["Granjero"]],
			#"scene": preload("res://assets/occupations/scenes/Farmer.tscn"),
			#"sound": [
				#"res://assets/occupations/sound/Farmer.wav",
				#"res://assets/occupations/sound/Farmer Ara.WAV",
				#"res://assets/occupations/sound/Farmer Jp.WAV",
				#"res://assets/occupations/sound/Farmer Spa.WAV"
			#]
		#},
#
		#"Engineer": {
			#"langs": [["Engineer"], ["مهندس"], ["Muhandis"], ["エンジニア"], ["Enjinia"], ["Ingeniero"]],
			#"scene": preload("res://assets/occupations/scenes/Engineer.tscn"),
			#"sound": [
				#"res://assets/occupations/sound/Engineer.wav",
				#"res://assets/occupations/sound/Engineer Ara.WAV",
				#"res://assets/occupations/sound/Engineer Jp.WAV",
				#"res://assets/occupations/sound/Engineer Spa.WAV"
			#]
		#},
#
		#"Pilot": {
			#"langs": [["Pilot"], ["طيار"], ["Tayyar"], ["パイロット"], ["Pairotto"], ["Piloto"]],
			#"scene": preload("res://assets/occupations/scenes/Pilot.tscn"),
			#"sound": [
				#"res://assets/occupations/sound/Pilot.wav",
				#"res://assets/occupations/sound/Pilot Ara.WAV",
				#"res://assets/occupations/sound/Pilot Jp.WAV",
				#"res://assets/occupations/sound/Pilot Spa.WAV"
			#]
		#},
#
		#"Soldier": {
			#"langs": [["Soldier"], ["جندي"], ["Jundi"], ["へいし"], ["Heishi"], ["Soldado"]],
			#"scene": preload("res://assets/occupations/scenes/Soldier.tscn"),
			#"sound": [
				#"res://assets/occupations/sound/Soldier.wav",
				#"res://assets/occupations/sound/Soldier Ara.WAV",
				#"res://assets/occupations/sound/Soldier Jp.WAV",
				#"res://assets/occupations/sound/Soldier Spa.WAV"
			#]
		#},
#
		#"Artist": {
			#"langs": [["Artist"], ["فنان"], ["Fannan"], ["げいじゅつか"], ["Geijutsuka"], ["Artista"]],
			#"scene": preload("res://assets/occupations/scenes/Artist.tscn"),
			#"sound": [
				#"res://assets/occupations/sound/Artist.wav",
				#"res://assets/occupations/sound/Artist Ara.WAV",
				#"res://assets/occupations/sound/Artist Jp.WAV",
				#"res://assets/occupations/sound/Artist Spa.WAV"
			#]
		#},
#
		#"Driver": {
			#"langs": [["Driver"], ["سائق"], ["Sā’iq"], ["うんてんしゅ"], ["Untenshu"], ["Conductor"]],
			#"scene": preload("res://assets/occupations/scenes/Driver.tscn"),
			#"sound": [
				#"res://assets/occupations/sound/Driver.wav",
				#"res://assets/occupations/sound/Driver Ara.WAV",
				#"res://assets/occupations/sound/Driver Jp.WAV",
				#"res://assets/occupations/sound/Driver Spa.WAV"
			#]
		#},
#
		#"Builder": {
			#"langs": [["Builder"], ["بناء"], ["Banna’"], ["けんちくか"], ["Kenchikuka"], ["Constructor"]],
			#"scene": preload("res://assets/occupations/scenes/Builder.tscn"),
			#"sound": [
				#"res://assets/occupations/sound/Builder.wav",
				#"res://assets/occupations/sound/Builder Ara.WAV",
				#"res://assets/occupations/sound/Builder Jp.WAV",
				#"res://assets/occupations/sound/Builder Spa.WAV"
			#]
		#},
#
		#"Scientist": {
			#"langs": [["Scientist"], ["عالم"], ["‘Ālim"], ["かがくしゃ"], ["Kagakusha"], ["Científico"]],
			#"scene": preload("res://assets/occupations/scenes/Scientist.tscn"),
			#"sound": [
				#"res://assets/occupations/sound/Scientist.wav",
				#"res://assets/occupations/sound/Scientist Ara.WAV",
				#"res://assets/occupations/sound/Scientist Jp.WAV",
				#"res://assets/occupations/sound/Scientist Spa.WAV"
			#]
		#},
#
		#"Musician": {
			#"langs": [["Musician"], ["موسيقار"], ["Musiqar"], ["おんがくか"], ["Ongakuka"], ["Músico"]],
			#"scene": preload("res://assets/occupations/scenes/Musician.tscn"),
			#"sound": [
				#"res://assets/occupations/sound/Musician.wav",
				#"res://assets/occupations/sound/Musician Ara.WAV",
				#"res://assets/occupations/sound/Musician Jp.WAV",
				#"res://assets/occupations/sound/Musician Spa.WAV"
			#]
		#},

		"Writer": {
			"langs": [["Writer"], ["كاتب"], ["Katib"], ["さっか"], ["Sakka"], ["Escritor"]],
			"scene": preload("res://assets/occupations/scenes/Writer.tscn"),
			"sound": [
				"res://assets/occupations/sound/Writer.wav",
				"res://assets/occupations/sound/Writer Ara.WAV",
				"res://assets/occupations/sound/Writer Jp.WAV",
				"res://assets/occupations/sound/Writer Spa.WAV"
			]
		}
	}
	
	return occupations
