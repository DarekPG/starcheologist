extends Prop; class_name PistonSingle

@onready var area_2d: Area2D = $AreaCenter
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const LAUNCH_POWER = Vector2(0.0, -960.0)

func logic(_delta: float):
	pass

func _process(delta: float) -> void: ## Run the logic.
	super._process(delta)

	var bodies = area_2d.get_overlapping_bodies()

	if bodies:
		bodies[0].velocity = LAUNCH_POWER.rotated(global_rotation)
		bodies[0].move_and_slide()
		animated_sprite_2d.play(&"default")
		scale = Vector2(1.05, 1.05)
