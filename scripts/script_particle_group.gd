@tool
extends Node2D; class_name ParticleGroup
## A tool that allows for emitting several [CPUParticles2D] or [GPUParticles2D] nodes.
##
## [ParticleGroup]s come with additional settings like [member play_mode] and [member free_on_finish] to customize
## how the particles look and act!

signal finished ## Emitted when all particles are done.
signal played ## Emitted when [method emit] is called.

## The different play modes. [enum Restart] calls [method restart] on particles
## and [enum Emit] sets particles' [member emitting] to true.
@export_enum("Restart:0","Emit:1") var play_mode = 0
@export_tool_button("Emit Particles", "Play") var emit_button = emit
@export_tool_button("Stop Particles", "Stop") var stop_button = stop
@export var free_on_finish: bool = false ## If true, when particles finish emitting

var finished_particles: Dictionary[Node, bool] ## Stores particles and whether they are active or not to check progress.

func _ready() -> void:
	setup()

func setup(): ## Sets up the array used for checking if particles are finished.
	for child in get_children():
		if child is CPUParticles2D or child is GPUParticles2D:
			finished_particles[child] = true
			child.finished.connect(child_finished, CONNECT_APPEND_SOURCE_OBJECT)


func emit(): ## Emits all particles.
	for child in get_children():
		if child is CPUParticles2D or child is GPUParticles2D:
			finished_particles[child] = false
			match play_mode:
				0: child.restart()
				1: child.emitting = true

	played.emit()

func stop(): ## Stops all particles.
	for child in get_children():
		if child is CPUParticles2D or child is GPUParticles2D:
			child.emitting = false
			finished_particles[child] = true

func child_finished(source_obj: Node2D): ## Used to check if particles are finished.
	finished_particles[source_obj] = true

	for key in finished_particles:
		var done = finished_particles[key]

		if not done:
			return

	finished.emit()
	if free_on_finish and !Engine.is_editor_hint(): queue_free()
