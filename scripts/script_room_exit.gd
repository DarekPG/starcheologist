extends Area2D; class_name RoomExit

@export var enter_position: Node2D
@export_file("*.tscn") var room
@export var door_id: int = 0
@export var target_door_id: int = 0

func _ready() -> void:
	collision_mask = 2
	collision_layer = 4

	body_entered.connect(exit_room)

func exit_room(body: Node2D):
	if body.is_in_group("player"):
		GameManager.door_id = target_door_id
		get_tree().change_scene_to_file.call_deferred(room)


func enter_room(player: CharacterBody2D):
	player.global_position = enter_position.global_position
