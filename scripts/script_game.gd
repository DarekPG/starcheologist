extends Node; class_name Game

@onready var exit = $World/Exits
@onready var player: CharacterBody2D = $World/Player

func _ready() -> void:
	if GameManager.door_id >= 0:
		for room_exit: RoomExit in exit.get_children():
			if room_exit.door_id == GameManager.door_id:
				room_exit.enter_room(player)
				break
