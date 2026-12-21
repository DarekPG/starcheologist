extends Prop; class_name PistonDouble

@onready var area_2d: Area2D = $AreaCenter
@onready var area_left: Area2D = $AreaLeft
@onready var area_right: Area2D = $AreaRight
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const LAUNCH_POWER = Vector2(0.0, -960.0)

func logic(_delta: float):
	pass

func _process(delta: float) -> void: ## Run the logic.
	super._process(delta)

	var bodies = area_2d.get_overlapping_bodies()
	var bodies_left = area_left.get_overlapping_bodies()
	var bodies_right = area_right.get_overlapping_bodies()

	if bodies and bodies_left and bodies_right:
		bodies[0].velocity = LAUNCH_POWER.rotated(global_rotation)
		bodies[0].move_and_slide()
		animated_sprite_2d.play(&"default")
		scale = Vector2(1.05, 1.05)
