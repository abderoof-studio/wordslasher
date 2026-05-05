extends Node

signal score_changed(new_score)
signal combo_changed(combo)
signal combo_popup(slice_pos: Vector2, combo)

const COMBO_TIMEOUT := 1.2
const MAX_COMBO := 30

var score := 0
var combo := 0
var last_combo_time := 0.0

func register_hit(slice_pos: Vector2):
	var now := Time.get_ticks_msec() / 1000.0

	if now - last_combo_time > COMBO_TIMEOUT:
		combo = 0

	combo = min(combo + 1, MAX_COMBO)
	last_combo_time = now

	score += combo
	score_changed.emit(score)
	combo_changed.emit(combo)

	if combo >= 10:
		combo_popup.emit(slice_pos, combo)

func register_miss():
	combo = 0
	combo_changed.emit(combo)
