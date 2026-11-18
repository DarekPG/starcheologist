extends Area2D; class_name RoomExit

@export var room: PackedScene

func _ready() -> void:
	collision_mask = 2
	collision_layer = 4

	body_entered.connect(enter_room)

func enter_room(body: Node2D):
	if body.is_in_group("player"):
		get_tree().change_scene_to_packed(room)
