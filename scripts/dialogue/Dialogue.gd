#extends Control
#class_name Dialogue
### Used as a window to start dialogue. Does not handle dialogue logic, simply calls other functions.
#
#@export var replace_nodes_dialogue = true ## If true, will override [member Nodes.dialogue] when _ready() is called.
#@export var always_visible = false ## If true, will ignore target_alpha and always have a 1.0 alpha.
#@export var resize = true ## If true, will resize and move automatically.
#
#@onready var dialogue_loader : DialogueLoader = $DialogueLoader
#@onready var dialogue_interpreter : DialogueParser = $DialogueParser
#@onready var voice1 = $Voice1
#@onready var voice2 = $Voice2
#@onready var speakers = $Speakers
#@onready var background = $Panels
#@onready var label = $MarginContainer/RichTextLabel
#@onready var finish_delay : Timer = $"FinishDelay"
#
#var hud = null
#var world = null
#
#var in_dialogue = false
#
#var target_bg_alpha = 1.0
#var target_speaker_alpha = 1.0
#var target_height = 200.0
#
#const DEFAULT_VOICE = preload("res://scripts/dialogue/sfx_dialogue.wav")
#var file_path = ""
#
#@warning_ignore_start("unused_signal")
#signal finished_dialogue(filepath: String)
#signal exit_code(code: String)
#signal next_line(old_line: int, new_line: int)
#signal dialogue_code(code: String)
#
#func _process(delta):
	#if resize:
		#position.y = lerp(position.y, 504 + (200.0 - target_height), 10 * delta)
		#size.y = lerp(size.y, target_height, 10 * delta)
	#background.modulate.a = lerp(background.modulate.a, target_bg_alpha, 10 * delta)
	#speakers.modulate.a = lerp(speakers.modulate.a, target_speaker_alpha, 10 * delta)
#
	#if always_visible: modulate.a = 1.0
#
#func _dialogue_setup():
	#show()
#
	#in_dialogue = true
#
	#voice1.stream = DEFAULT_VOICE
	#voice2.stream = DEFAULT_VOICE
#
#
### Starts a dialogue by calling load_dialogue(file) on [DialogueLoader].
#func start_dialogue(filepath: String):
	#file_path = filepath
	#_dialogue_setup()
#
	#dialogue_loader.load_dialogue(filepath)
#
### Starts a dialogue by starting with plain text on [DialogueInterpreter].
#func start_dialogue_plain(text):
	#file_path = ""
	#_dialogue_setup()
#
	#dialogue_interpreter.start(text)
#
#
#func end_dialogue(code: String = ""):
	#if in_dialogue:
		#hide()
		#in_dialogue = false
		#finished_dialogue.emit(file_path)
		#file_path = ""
#
		#if !code.is_empty():
			#exit_code.emit(code)
#
		#finish_delay.start()
		#await finish_delay.timeout
