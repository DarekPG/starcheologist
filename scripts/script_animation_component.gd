extends Node; class_name AnimationComponent

@export var animated_sprite_2d: AnimatedSprite2D

@export_group("Animations", "animation")
@export var animation_idle: StringName = ""
@export var animation_walk_up: StringName = ""
@export var animation_walk_down: StringName = ""
@export var animation_walk_left: StringName = ""
@export var animation_walk_right: StringName = ""

func walk(direction: Vector2, speed_scale: float = 1.0):
	if not direction.is_zero_approx():
		animated_sprite_2d.speed_scale = speed_scale
		if is_zero_approx(direction.y): # walking horizontal
			if direction.x > 0.0: # right
				animated_sprite_2d.play(animation_walk_right)
				animated_sprite_2d.flip_h = false
			else:
				animated_sprite_2d.play(animation_walk_left)
				animated_sprite_2d.flip_h = true
		else:
			if direction.y > 0.0: # down
				animated_sprite_2d.play(animation_walk_down)
			else:
				animated_sprite_2d.play(animation_walk_up)
