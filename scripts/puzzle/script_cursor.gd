extends Node2D; class_name Cursor

@export var build: bool = true ## If true, builds. If false, deletes.
@export var scene_to_spawn: PackedScene

@onready var spawned_props: Node2D = $"../Spawned Props"
@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var arrow: Sprite2D = $Arrow

var target_rotation: float = 0.0
var props: Dictionary[Vector2, Node2D]

const HALF_STEP = Vector2(32.0, 32.0)

func _ready() -> void:
	if scene_to_spawn:
		change_prop(scene_to_spawn)
		change_build_mode(build)

func change_prop(scene: PackedScene):
	if has_node(^"CursorProp"):
		get_node(^"CursorProp").free()

	var inst_scene = scene.instantiate()
	inst_scene.name = &"CursorProp"
	add_child(inst_scene)
	inst_scene.modulate.a = .5
	inst_scene.process_mode = Node.PROCESS_MODE_DISABLED

	scene_to_spawn = scene

func _process(delta: float) -> void:
	var target_position = (get_global_mouse_position() - HALF_STEP).snapped(Vector2(64,64)) + HALF_STEP
	global_position = global_position.lerp(target_position, 1.0 - exp(-20.0 * delta))
	rotation = lerp_angle(rotation, deg_to_rad(target_rotation), 1.0 - exp(-20.0 * delta))

	if Input.is_action_just_pressed(&"click"):
		if build: spawn_scene()
		else: delete_scene()

	if Input.is_action_just_pressed(&"rotate"):
		target_rotation += 90.0 if !Input.is_action_pressed(&"sprint") else -90.0

	if Input.is_action_just_pressed(&"toggle_build_mode"):
		change_build_mode(!build)

func spawn_scene():
	if !scene_to_spawn: return

	var scene = scene_to_spawn.instantiate()
	scene.global_position = (get_global_mouse_position() - HALF_STEP).snapped(Vector2(64,64)) + HALF_STEP
	scene.rotation_degrees = target_rotation

	var old_scene = props[scene.global_position] if props.has(scene.global_position) else null
	if old_scene:
		old_scene.free()

	props[scene.global_position] = scene
	spawned_props.add_child(scene)

func delete_scene():
	var mouse_position = (get_global_mouse_position() - HALF_STEP).snapped(Vector2(64,64)) + HALF_STEP

	var space = get_world_2d().direct_space_state

	var query = PhysicsPointQueryParameters2D.new()
	query.position = mouse_position
	query.collide_with_areas = true
	query.collide_with_bodies = false
	query.collision_mask = 8

	var results = space.intersect_point(query)
	if results.size() > 0:
		var parent = results[0].collider.get_parent()
		if parent is Prop:

			for prop in props.values():
				if prop == parent:
					props[props.find_key(prop)].free()
					return

	if props.has(mouse_position) and props[mouse_position]:
		props[mouse_position].free()

func disable():
	process_mode = Node.PROCESS_MODE_DISABLED
	hide()

func enable():
	process_mode = Node.PROCESS_MODE_INHERIT
	show()

func change_build_mode(new_mode: bool):
	if new_mode:
		get_node(^"CursorProp").show()
		sprite_2d.modulate = Color(1.0, 0.902, 0.0)
		arrow.show()
	else:
		get_node(^"CursorProp").hide()
		sprite_2d.modulate = Color(1.0, 0.033, 0.0, 1.0)
		arrow.hide()

	build = new_mode
