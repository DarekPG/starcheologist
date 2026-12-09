@abstract
extends Node2D; class_name Prop
## Represents a puzzle prop that you can place.
##
## [Prop] is an abstraction and should be inherited by other classes to make working puzzle items.

@export var always: bool = false ## If true, it will run since the start.

@export_custom(PROPERTY_HINT_NONE, "suffix:s") var use_time: float = 1.0 ## How long the action of the prop takes.
@export var free_on_done: bool = true ## If done, it frees the node.
var timer_node: Timer

var target_size: Vector2 = Vector2.ONE
@onready var parent = get_parent()
@onready var puzzle_logic_parent : PuzzleGameplayLoop = parent if parent is PuzzleGameplayLoop else null

signal done ## Emitted when done.

func run(): ## Starts processes.
	timer_node.start()
	if not always: scale = Vector2(.85, .85)
	logic(get_process_delta_time())

func is_done() -> bool: ## Returns whether the [member timer_node] is done.
	return timer_node.is_stopped()

@abstract func logic(delta: float) -> void ## Run the logic.

func _ready() -> void:
	if get_parent() is PuzzleGameplayLoop: scale = Vector2(1.25, 1.25)
	if !timer_node:
		timer_node = Timer.new()
		timer_node.one_shot = true
		timer_node.wait_time = use_time
		timer_node.timeout.connect(timer_done)
		add_child(timer_node)

func timer_done():
	done.emit()
	if free_on_done: queue_free()

func _process(delta: float) -> void:
	scale = lerp(scale, Vector2.ONE, 1.0 - exp(-10.0 * delta))

## Returns the cell position. You can add an offset which will be rotated by [member global_rotation].
func get_cell_position(rotated_offset: Vector2) -> Vector2i:
	var cell = Vector2i(((global_position.snapped(Vector2(64,64)) - Vector2(64, 64)) / 64))
	cell += Vector2i(rotated_offset.rotated(global_rotation))

	return cell
