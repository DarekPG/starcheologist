extends Prop; class_name Fan

@onready var area_2d: Area2D = $Area2D
var force: Vector2 = Vector2(200.0, 0.0)

var started: bool = false

func logic(_delta: float) -> void: ## Run the logic.
	started = true

func _process(delta: float) -> void:
	super._process(delta)

	if started:
		var bodies = area_2d.get_overlapping_bodies()
		for body in bodies:
			if body is Treasure:
				body.velocity += force.rotated(global_rotation) * delta
