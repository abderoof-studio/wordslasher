extends RigidBody2D

@export var word := ""
@export var speed := 200.0
@export var drift_strength := 40.0
@export var bounds_padding := 40.0

signal score(word_name: String)

var is_cut := false
var did_cut := false

var label: RichTextLabel

var velocity: Vector2
var screen_rect: Rect2

func setup(text_chunks: Array, colors: Array):
	if not is_instance_valid(label):
		# Delay setup until ready
		await ready

	label.bbcode_enabled = true
	label.text = _colorize(text_chunks, colors)

func _ready():
	label = get_node_or_null("RichTextLabel")

	if not is_instance_valid(label):
		push_error("WordFruit: RichTextLabel node missing!")
		return
	
	await get_tree().process_frame

	var shape := get_node_or_null("Shape") as CollisionShape2D
	if shape and shape.shape is RectangleShape2D:
		shape.shape.extents = label.size / 2

	apply_impulse(Vector2(randf_range(-1, 1), -1).normalized() * speed)
	
func _colorize(chunks: Array, colors: Array) -> String:
	var result := ""
	for i in chunks.size():
		result += "[color=%s]%s[/color]" % [colors[i % colors.size()], chunks[i]]
	return result

func cut(_swipe_dir: Vector2, _hit_pos: Vector2) -> void:
	if is_cut:
		return
	is_cut = true
	did_cut = true
	print("cut is happening")

	emit_signal("score", word)
	queue_free()
