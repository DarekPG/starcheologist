extends Camera2D; class_name PuzzleCamera

@export var speed = 500.0
var shake_power: float = 0.0

var target_node: Node2D

func _physics_process(delta: float) -> void:
	if target_node:
		position = position.lerp(target_node.global_position, 1.0 - exp(-10.0 * delta))

	else:
		var axis_h = Input.get_axis(&"left", &"right")
		var axis_v = Input.get_axis(&"up", &"down")

		position += Vector2(axis_h, axis_v) * (speed * 1.5 if Input.is_action_pressed(&"sprint") else speed) * delta

	var extents_vector = Vector2(960, 540) / 2.0

	position = position.clamp(
		Vector2(limit_left, limit_top) + extents_vector,
		Vector2(limit_right, limit_bottom) - extents_vector
	)

	var rand_angle = randf_range(-PI, PI)
	offset = Vector2(cos(rand_angle) * shake_power, sin(rand_angle) * shake_power)
	shake_power = lerp(shake_power, 0.0, 1.0 - exp(-5.0 * delta))

func enable():
	process_mode = Node.PROCESS_MODE_INHERIT

func disable():
	process_mode = Node.PROCESS_MODE_DISABLED

func shake(power: float):
	shake_power = power
