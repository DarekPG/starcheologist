extends Prop; class_name Drill

var broken_block: bool = false

func logic(_delta) -> void: ## Run the logic.
	if not broken_block:
		break_block()

func break_block():
	var cell_position = get_cell_position(Vector2(0, -1))
	puzzle_logic_parent.floor_tilemap.erase_cell(cell_position)
