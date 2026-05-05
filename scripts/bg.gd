extends TextureRect

@export var speed := 10.0  # Pixels per second
@export var min_dst := Vector2(-50, -30)
@export var max_dst := Vector2(50, 30)

var _dst: Vector2  # Destination
var _dir: Vector2  # Direction
var _start_position: Vector2

func _ready():
	_start_position = position
	set_new_destination()

func _process(delta: float) -> void:
	var check := _dst.x > position.x
	position += _dir * (speed * delta)
	if check != (_dst.x > position.x):
		set_new_destination()

func set_new_destination():
	_dst = get_random_point()
	_dir = (_dst - position).normalized()

func get_random_point() -> Vector2:
	return _start_position + Vector2(
		randf_range(min_dst.x, max_dst.x),
		randf_range(min_dst.y, max_dst.y)
	)
