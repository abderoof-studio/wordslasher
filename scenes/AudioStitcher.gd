extends Node
class_name AudioStitcher

@export var overlap_time: float = 0.45

var players: Array[AudioStreamPlayer] = []
var current_player: int = 0

func _ready():
	for i in 2:
		var p: AudioStreamPlayer = AudioStreamPlayer.new()
		add_child(p)
		players.append(p)

func play_phonemes(phonemes: Array) -> void:
	if phonemes.is_empty():
		return
	_play_index(phonemes, 0)

func _play_index(phonemes: Array, index: int) -> void:
	if index >= phonemes.size():
		return

	var id: String = phonemes[index]
	if not PhonemeLibraryAutoload.PHONEMES.has(id):
		_play_index(phonemes, index + 1)
		return

	var p: AudioStreamPlayer = players[current_player]
	current_player = (current_player + 1) % players.size()

	p.stream = PhonemeLibraryAutoload.PHONEMES[id]
	p.play()
	
	var duration: float = p.stream.get_length()
	var wait_time: float = max(0.0, duration - overlap_time)

	await get_tree().create_timer(wait_time).timeout
	_play_index(phonemes, index + 1)
