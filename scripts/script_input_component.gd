extends Node; class_name InputComponent


@export var animation_component: AnimationComponent
@export var character_body: CharacterBody2D

@export var speed = 300.0
@export var sprint_speed = 450.0

@onready var light = $"../PointLight2D"

func _physics_process(_delta: float) -> void:
	var h_axis = Input.get_axis(&"left", &"right")
	var y_axis = Input.get_axis(&"up", &"down")

	var vector = Vector2(h_axis, y_axis)
	var is_sprinting = Input.is_action_pressed(&"sprint")

	animation_component.walk(vector, 1.5 if is_sprinting else 1.0)

	character_body.velocity = vector * (sprint_speed if is_sprinting else speed)
	character_body.move_and_slide()

	if Input.is_action_just_pressed(&"flashlight"):
		light.enabled = not light.enabled
