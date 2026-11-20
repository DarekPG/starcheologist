#extends Node
#class_name DialogueApplier
### Applies dialogue tags.
#
#@onready var node_dialogue: Dialogue = $".."
#@onready var node_dialogue_parser: DialogueParser = $"../DialogueParser"
#@onready var node_arrows = $"../Choices/Arrows"
#@onready var node_choices = $"../Choices"
#@onready var node_question = $"../Choices/Question"
#@onready var node_text = $"../MarginContainer/RichTextLabel"
#@onready var node_focus_grabber = $"../Choices/FocusGrabber"
#@onready var node_speakers = $"../Speakers"
#
#
#var choice_lines: Array[int] = [0, 0, 0, 0]
#
#func apply_tag(tag: String):
	#if tag.contains("="):
		#value_tag(tag)
	#else:
		#auto_tag(tag)
#
#func value_tag(tag: String):
	#var key: String = (tag.split("=")[0]).strip_edges()
	#var pair: String = (tag.split("=")[1]).strip_edges()
#
	##=CONTROL FLOW=========================================
	#if key == "choice": # Choice initializer. Will not make choices. To set options, use <option#=Text:LineNumber>
		#node_arrows.get_node("3").hide()
		#node_arrows.get_node("4").hide()
#
		#node_choices.get_node("Choice 3").hide()
		#node_choices.get_node("Choice 4").hide()
#
		#node_choices.show()
		#node_text.hide()
		#node_focus_grabber.focus_mode = Control.FOCUS_ALL
		#node_focus_grabber.grab_focus()
#
		#node_question.text = tr(pair)
#
		#if pair == "":
			#node_question.hide()
		#else:
			#node_question.show()
#
		#return
#
	#if key.contains("option"): # Option choices. Expects input in <option#=Text:LineNumber>, like <option1=Yes:5>.
		#var option_text: String = pair.split(":")[0]
		#var option_line: int = int(pair.split(":")[1])
#
		#var option_number: String = key[-1]
#
		#node_arrows.get_node(option_number).show()
		#var choice_node = node_choices.get_node("Choice " + option_number)
		#choice_node.text = option_text
		#choice_node.show()
#
		## Translate the options and lines into indexes
		#choice_lines[int(option_number) - 1] = option_line - 1
#
		#return
#
	#if key == "end": # Ends the dialogue. Can have an exit code.
		#node_dialogue.end_dialogue(pair)
		#node_dialogue_parser.exited = true
		#return
#
	#if key == "signal": # Emits a signal with a code.
		#node_dialogue.dialogue_code.emit(pair)
#
	##=VISUALS==============================================
	#if key.contains("speaker"): # Sets the current speaker. Is used in initialization, not changing who is talking.
		#var speaker_number = key[-1]
#
		#var speaker = node_speakers.get_node("Speaker" + speaker_number)
#
		#if speaker is Speaker:
			#speaker.apply_speaker(pair)
#
	#if key.contains("emotion"):
		#var speaker_number = key[-1]
#
		#var speaker = node_speakers.get_node("Speaker" + speaker_number)
#
		#if speaker is Speaker:
			#speaker.emotion(pair)
#
	#if key.to_lower().contains("talking"):
		#var speaker_number = pair[-1]
#
		#var speaker = node_speakers.get_node("Speaker" + speaker_number)
		#var other_speaker = null
#
		#if speaker_number == "1":
			#other_speaker = node_speakers.get_node("Speaker2")
#
		#elif speaker_number == "2":
			#other_speaker = node_speakers.get_node("Speaker1")
#
		#if speaker is Speaker:
			#var instant = key.contains("instant")
#
			#speaker.appear(instant)
			#other_speaker.disappear(instant)
#
#
#func auto_tag(tag: String):
	#match tag:
		#"end":
			#node_dialogue.end_dialogue()
			#node_dialogue_parser.exited = true
			#return
#
#func reset_visuals():
	#node_arrows.get_node("3").show()
	#node_arrows.get_node("4").show()
#
	#node_choices.get_node("Choice 3").show()
	#node_choices.get_node("Choice 4").show()
#
	#node_choices.hide()
	#node_text.show()
