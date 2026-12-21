extends CharacterBody2D; class_name Treasure

@export var sprite_2d: Sprite2D
@export var break_particles: ParticleGroup
@export var gravity_direction: Vector2 = Vector2(0.0, 1.0)

signal died

@onready var last_position: Vector2 = global_position

var positions : PackedVector2Array = []
var gravity_value = 0.0
var original_position: Vector2
var alive: bool = true

const GRAVITY_FORCE = 1500.0
const TRAIL_COLOR = Color(1.0, 1.0, 1.0, 0.5)

func _ready() -> void:
	original_position = global_position

func _physics_process(delta: float) -> void:
	if is_on_floor_only():
		velocity.y = 0.0

	if is_on_floor():
		velocity.x = move_toward(velocity.x, 0.0, 100 * delta)

	velocity += gravity_direction * GRAVITY_FORCE * delta
	move_and_slide()

func _process(_delta: float) -> void:
	if alive: positions.append(global_position)
	queue_redraw()

func break_treasure():
	alive = false
	sprite_2d.hide()
	break_particles.emit()
	%Camera2D.shake(5.0)
	died.emit()

func revive():
	global_position = original_position
	sprite_2d.show()
	positions = []
	alive = true

func _draw() -> void:
	if positions.size() < 11: return

	var colors : PackedColorArray
	var local_positions: PackedVector2Array

	for i in range(positions.size()):
		var local_point = to_local(positions[i])
		local_positions.append(local_point)

		colors.append(TRAIL_COLOR) if i % 5 < 2.5 else colors.append(Color(1.0, 1.0, 1.0, 0.0))

	draw_polyline_colors(local_positions, colors, 10.0)
