extends Camera2D; class_name PuzzleCamera

@export var speed = 500.0

func _physics_process(delta: float) -> void:
	var axis_h = Input.get_axis(&"left", &"right")
	var axis_v = Input.get_axis(&"up", &"down")

	position += Vector2(axis_h, axis_v) * (speed * 1.5 if Input.is_action_pressed(&"sprint") else speed) * delta

	var extents_vector = Vector2(960, 540) / 2.0

	position = position.clamp(
		Vector2(limit_left, limit_top) + extents_vector,
		Vector2(limit_right, limit_bottom) - extents_vector
	)
