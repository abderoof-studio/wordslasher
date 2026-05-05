extends Resource
class_name TransportLoader

# Function to load transport assets
func load_transport():
	var transport = {

		# Example: Car
		"Car": {
			"langs": [["Car"], ["س", "يارة"], ["Say", "yara"], ["く", "る", "ま"], ["Ku", "ru", "ma"], ["Coche"]],
			"scene": preload("res://assets/transport/scenes/Car.tscn"),
			"sound": [
				"res://assets/transport/sound/Car.WAV",
				"res://assets/transport/sound/Car Ara.WAV",
				"res://assets/transport/sound/Car Jp.WAV",
				"res://assets/transport/sound/Car Spa.WAV"
			]
		},

		# Example: Bicycle
		"Bicycle": {
			"langs": [["Bicycle"], ["د", "راجة"], ["Darraja"], ["じ", "て", "ん", "しゃ"], ["Ji", "ten", "sha"], ["Bici"]],
			"scene": preload("res://assets/transport/scenes/Bicycle.tscn"),
			"sound": [
				"res://assets/transport/sound/Bicycle.WAV",
				"res://assets/transport/sound/Bicycle Ara.WAV",
				"res://assets/transport/sound/Bicycle Jp.WAV",
				"res://assets/transport/sound/Bicycle Spa.WAV"
			]
		},

		# Example: Bus
		"Bus": {
			"langs": [["Bus"], ["حا", "فلة"], ["Hafla"], ["バ", "ス"], ["Ba", "su"], ["Autobús"]],
			"scene": preload("res://assets/transport/scenes/Bus.tscn"),
			"sound": [
				"res://assets/transport/sound/Bus.WAV",
				"res://assets/transport/sound/Bus Ara.WAV",
				"res://assets/transport/sound/Bus Jp.WAV",
				"res://assets/transport/sound/Bus Spa.WAV"
			]
		},

		# Example: Train
		"Train": {
			"langs": [["Train"], ["ق", "طار"], ["Qitar"], ["で", "ん", "しゃ"], ["Den", "sha"], ["Tren"]],
			"scene": preload("res://assets/transport/scenes/Train.tscn"),
			"sound": [
				"res://assets/transport/sound/Train.WAV",
				"res://assets/transport/sound/Train Ara.WAV",
				"res://assets/transport/sound/Train Jp.WAV",
				"res://assets/transport/sound/Train Spa.WAV"
			]
		},

		# Example: Airplane
		"Airplane": {
			"langs": [["Airplane"], ["طا", "رة"], ["Taira"], ["ひ", "こ", "う", "き"], ["Hi", "kou", "ki"], ["Avión"]],
			"scene": preload("res://assets/transport/scenes/Airplane.tscn"),
			"sound": [
				"res://assets/transport/sound/Airplane.WAV",
				"res://assets/transport/sound/Airplane Ara.WAV",
				"res://assets/transport/sound/Airplane Jp.WAV",
				"res://assets/transport/sound/Airplane Spa.WAV"
			]
		},

		# Example: Boat
		"Boat": {
			"langs": [["Boat"], ["ق", "ارب"], ["Qarib"], ["ボ", "ー", "ト"], ["Bo", "to"], ["Barco"]],
			"scene": preload("res://assets/transport/scenes/Boat.tscn"),
			"sound": [
				"res://assets/transport/sound/Boat.WAV",
				"res://assets/transport/sound/Boat Ara.WAV",
				"res://assets/transport/sound/Boat Jp.WAV",
				"res://assets/transport/sound/Boat Spa.WAV"
			]
		},

		# Example: Motorcycle
		"Motorcycle": {
			"langs": [["Motorcycle"], ["د", "راجة ن", "ار"], ["Darraja Nar"], ["オ", "ー", "ト", "バ", "イ"], ["O", "to", "bai"], ["Moto"]],
			"scene": preload("res://assets/transport/scenes/Motorcycle.tscn"),
			"sound": [
				"res://assets/transport/sound/Motorcycle.WAV",
				"res://assets/transport/sound/Motorcycle Ara.WAV",
				"res://assets/transport/sound/Motorcycle Jp.WAV",
				"res://assets/transport/sound/Motorcycle Spa.WAV"
			]
		},
		# Voka
		"Voka": {
			"langs": [["Voka"], ["فوكا"], ["Voka"], ["ボカ"], ["Bo", "ka"], ["Voka"]],
			"scene": preload("res://assets/transport/scenes/Voka.tscn"),
			"sound": [
				"res://assets/transport/sound/Voka.WAV",
				"res://assets/transport/sound/Voka Ara.WAV",
				"res://assets/transport/sound/Voka Jp.WAV",
				"res://assets/transport/sound/Voka Spa.WAV"
			]
		},

		# Ambulance
		"Ambulance": {
			"langs": [["Ambulance"], ["إسعاف"], ["Is'af"], ["救急車"], ["Kyūkyūsha"], ["Ambulancia"]],
			"scene": preload("res://assets/transport/scenes/Ambulance.tscn"),
			"sound": [
				"res://assets/transport/sound/Ambulance.WAV",
				"res://assets/transport/sound/Ambulance Ara.WAV",
				"res://assets/transport/sound/Ambulance Jp.WAV",
				"res://assets/transport/sound/Ambulance Spa.WAV"
			]
		},

		# Jet
		"Jet": {
			"langs": [["Jet"], ["طائرة نفاثة"], ["Taira Nafatha"], ["ジェット機"], ["Jetto ki"], ["Jet"]],
			"scene": preload("res://assets/transport/scenes/Jet.tscn"),
			"sound": [
				"res://assets/transport/sound/Jet.WAV",
				"res://assets/transport/sound/Jet Ara.WAV",
				"res://assets/transport/sound/Jet Jp.WAV",
				"res://assets/transport/sound/Jet Spa.WAV"
			]
		},

		# Excavator
		"Excavator": {
			"langs": [["Excavator"], ["حفار"], ["Haffar"], ["ショベルカー"], ["Shoberu kā"], ["Excavadora"]],
			"scene": preload("res://assets/transport/scenes/Excavator.tscn"),
			"sound": [
				"res://assets/transport/sound/Excavator.WAV",
				"res://assets/transport/sound/Excavator Ara.WAV",
				"res://assets/transport/sound/Excavator Jp.WAV",
				"res://assets/transport/sound/Excavator Spa.WAV"
			]
		},

		# Hot Air Balloon
		"HotAirBalloon": {
			"langs": [["Hot Air Balloon"], ["منطاد"], ["Muntad"], ["熱気球"], ["Nekikikyū"], ["Globo aerostático"]],
			"scene": preload("res://assets/transport/scenes/HotAirBalloon.tscn"),
			"sound": [
				"res://assets/transport/sound/HotAirBalloon.WAV",
				"res://assets/transport/sound/HotAirBalloon Ara.WAV",
				"res://assets/transport/sound/HotAirBalloon Jp.WAV",
				"res://assets/transport/sound/HotAirBalloon Spa.WAV"
			]
		},

		# Rollerblades
		"Rollerblades": {
			"langs": [["Rollerblades"], ["زلاجات عجلات"], ["Zalajat Ajlat"], ["ローラーブレード"], ["Rōrāburēdo"], ["Patines en línea"]],
			"scene": preload("res://assets/transport/scenes/Rollerblades.tscn"),
			"sound": [
				"res://assets/transport/sound/Rollerblades.WAV",
				"res://assets/transport/sound/Rollerblades Ara.WAV",
				"res://assets/transport/sound/Rollerblades Jp.WAV",
				"res://assets/transport/sound/Rollerblades Spa.WAV"
			]
		},

		# RollerSkates
		"RollerSkates": {
			"langs": [["RollerSkates"], ["زلاجات"], ["Zalajat"], ["ローラースケート"], ["Rōrā sukēto"], ["Patines"]],
			"scene": preload("res://assets/transport/scenes/RollerSkates.tscn"),
			"sound": [
				"res://assets/transport/sound/RollerSkates.WAV",
				"res://assets/transport/sound/RollerSkates Ara.WAV",
				"res://assets/transport/sound/RollerSkates Jp.WAV",
				"res://assets/transport/sound/RollerSkates Spa.WAV"
			]
		},

		# Tractor
		"Tractor": {
			"langs": [["Tractor"], ["جرار"], ["Jarrar"], ["トラクター"], ["Torakutā"], ["Tractor"]],
			"scene": preload("res://assets/transport/scenes/Tractor.tscn"),
			"sound": [
				"res://assets/transport/sound/Tractor.WAV",
				"res://assets/transport/sound/Tractor Ara.WAV",
				"res://assets/transport/sound/Tractor Jp.WAV",
				"res://assets/transport/sound/Tractor Spa.WAV"
			]
		},

		# Truck
		"Truck": {
			"langs": [["Truck"], ["شاحنة"], ["Shahina"], ["トラック"], ["Torakku"], ["Camión"]],
			"scene": preload("res://assets/transport/scenes/Truck.tscn"),
			"sound": [
				"res://assets/transport/sound/Truck.WAV",
				"res://assets/transport/sound/Truck Ara.WAV",
				"res://assets/transport/sound/Truck Jp.WAV",
				"res://assets/transport/sound/Truck Spa.WAV"
			]
		},

		# Unicycle
		"Unicycle": {
			"langs": [["Unicycle"], ["دراجة أحادية"], ["Darraja Ahadiya"], ["一輪車"], ["Ichirinsha"], ["Monociclo"]],
			"scene": preload("res://assets/transport/scenes/Unicycle.tscn"),
			"sound": [
				"res://assets/transport/sound/Unicycle.WAV",
				"res://assets/transport/sound/Unicycle Ara.WAV",
				"res://assets/transport/sound/Unicycle Jp.WAV",
				"res://assets/transport/sound/Unicycle Spa.WAV"
			]
		},

		# Tricycle
		"Tricycle": {
			"langs": [["Tricycle"], ["دراجة ثلاثية"], ["Darraja Thulathiya"], ["三輪車"], ["Sanrinsha"], ["Triciclo"]],
			"scene": preload("res://assets/transport/scenes/Tricycle.tscn"),
			"sound": [
				"res://assets/transport/sound/Tricycle.WAV",
				"res://assets/transport/sound/Tricycle Ara.WAV",
				"res://assets/transport/sound/Tricycle Jp.WAV",
				"res://assets/transport/sound/Tricycle Spa.WAV"
			]
		},

		# Hoverboard
		"Hoverboard": {
			"langs": [["Hoverboard"], ["لوح طائر"], ["Lawh Ta'er"], ["ホバーボード"], ["Hobābōdo"], ["Hoverboard"]],
			"scene": preload("res://assets/transport/scenes/Hoverboard.tscn"),
			"sound": [
				"res://assets/transport/sound/Hoverboard.WAV",
				"res://assets/transport/sound/Hoverboard Ara.WAV",
				"res://assets/transport/sound/Hoverboard Jp.WAV",
				"res://assets/transport/sound/Hoverboard Spa.WAV"
			]
		},

		# Skis
		"Skis": {
			"langs": [["Skis"], ["زلاجات التزلج"], ["Zalajat Altazalluj"], ["スキー"], ["Sukī"], ["Esquís"]],
			"scene": preload("res://assets/transport/scenes/Skis.tscn"),
			"sound": [
				"res://assets/transport/sound/Skis.WAV",
				"res://assets/transport/sound/Skis Ara.WAV",
				"res://assets/transport/sound/Skis Jp.WAV",
				"res://assets/transport/sound/Skis Spa.WAV"
			]
		}
	}
		
	return transport
