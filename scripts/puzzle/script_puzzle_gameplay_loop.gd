extends Node2D; class_name PuzzleGameplayLoop

@onready var floor_tilemap = %Floor

func run_game():
	for child: Prop in get_children():
		if child.always:
			child.run()

	for child: Prop in get_children():
		if child.always: continue

		child.run()
		await child.done
