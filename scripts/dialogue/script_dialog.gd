extends Control; class_name Dialogue

@onready var label: Label = $MarginContainer/Label
@onready var speaker_name: Label = $SpeakerName
@onready var timer: Timer = $Timer
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

var in_dialog: bool = false
var loaded_dialog = []
var line = 0

signal entered_dialog
signal exited_dialog

func read_text(string_line: String):
	label.text = string_line
	label.visible_characters = 0

	while label.visible_characters < label.text.length():
		label.visible_characters += 1
		timer.start()
		if label.visible_characters % 2 == 0: audio_stream_player.play()
		audio_stream_player.pitch_scale = randf_range(.95, 1.05)
		await timer.timeout


func read_dialog(dialogue: String, speaker = ""):
	show()
	entered_dialog.emit()
	speaker_name.text = speaker
	line = 0
	var split_lines =  dialogue.split("\n")

	var final = []

	for new_line in split_lines:
		new_line.strip_edges()
		final.append(new_line)

	loaded_dialog = final
	read_text(split_lines[0])

	get_tree().paused = true

	in_dialog = true

func _process(_delta: float) -> void:
	if in_dialog:
		if Input.is_action_just_pressed(&"continue_dialog"):
			if line < loaded_dialog.size() - 1:
				line += 1
				read_text(loaded_dialog[line])
			else:
				in_dialog = false
				loaded_dialog = []
				hide()
				exited_dialog.emit()
				get_tree().paused = false



func _ready() -> void:
	hide()
