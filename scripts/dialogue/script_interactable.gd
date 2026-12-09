extends Node2D

@export_multiline var dialogue = ""
@export var max_range: float = 160.0
@onready var player : CharacterBody2D = get_tree().get_first_node_in_group(&"player")

func _process(_delta: float) -> void:
	visible = global_position.distance_to(player.global_position) <= max_range

	if Input.is_action_just_pressed(&"interact") and visible:
		%Dialog.read_dialog(dialogue)
