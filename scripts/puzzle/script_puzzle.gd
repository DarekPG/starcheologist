extends CharacterBody2D; class_name Treasure

@export var sprite_2d: Sprite2D
@export var break_particles: ParticleGroup

@export var gravity_direction: Vector2 = Vector2(0.0, 1.0)

@onready var last_position: Vector2 = global_position

var gravity_value = 0.0

const GRAVITY_FORCE = 1500.0

func _physics_process(delta: float) -> void:
	if is_on_floor_only():
		velocity.y = 0.0

	velocity += gravity_direction * GRAVITY_FORCE * delta
	move_and_slide()

func break_treasure():
	sprite_2d.hide()
	break_particles.emit()
	%Camera2D.shake(5.0)
