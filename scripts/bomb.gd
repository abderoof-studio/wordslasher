extends RigidBody2D

@onready var shape = get_node("Shape")
@onready var sprite = get_node("Sprite")
@onready var anim = get_node("Animation")

var red_bomb = preload("res://assets/yarn.png")  # Your blue bomb image file path
var blue_bomb = preload("res://assets/byarn.png") # Your normal red bomb image file path

signal life

var didCut = false
var safe = true  # 🔵 Safe initially, turns 🔴 after time

func _ready():
	gravity_scale = 0.6
	randomize()
	set_safe_mode(safe)

func set_safe_mode(safe_mode: bool) -> void:
	self.safe = safe_mode  # important so logic works in `cut`

	if sprite:
		sprite.texture = blue_bomb if safe_mode else red_bomb

func generate(initialPos):
	position = initialPos
	var initialVel = Vector2(0, randf_range(-1000, -800))
	if initialPos.x < 640:
		initialVel = initialVel.rotated(deg_to_rad(randf_range(0, -30)))
	else:
		initialVel = initialVel.rotated(deg_to_rad(randf_range(0, 30)))
	linear_velocity = initialVel
	angular_velocity = randf_range(-10, 10)

func cut(_swipe_direction := Vector2.ZERO, _hit_position := Vector2.ZERO) -> void:
	if didCut:
		return
	didCut = true

	if !safe:
		print("💣 Bomb was cut (active)!")
		emit_signal("life")
	else:
		print("💤 Bomb was cut early (safe) – no damage.")

	PhysicsServer2D.body_set_mode(get_rid(), PhysicsServer2D.BODY_MODE_KINEMATIC)
	anim.play("Explode")

func _process(_delta):
	if position.y > 800:
		queue_free()
