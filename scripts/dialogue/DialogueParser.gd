#extends Node
#class_name DialogueParser
### An improved version of [DialogueInterpreter].
#
## Nodes
#@onready var dialogue : Dialogue = $".."
#@onready var node_dialogue_parser: DialogueApplier = $"../DialogueApplier"
#@onready var node_debug_text : RichTextLabel = $"../Debug Text/Raw Text/RichTextLabel"
#@onready var node_text : RichTextLabel = $"../MarginContainer/RichTextLabel"
#@onready var node_timer_character : Timer = $"../CharacterDelay"
#@onready var node_choices = $"../Choices"
#
## Initialize RegEx.
#var bbtext_regex = RegEx.new()
#var tag_regex = RegEx.new()
#
## Store data about the dialogue.
#var raw_text : String = "" ## Stores the raw dialogue, as text.
#var in_progress: bool = true ## Whether the game is in dialogue.
#
## Store line information.
#var lines : PackedStringArray = []
#var line_number: int = 0
#
#var is_text_scrolling: bool = false
#var exited: bool = false
#
#const CHARACTER_SCROLL_DELAY = {
	#".": 4,
	#"?": 2,
	#"!": 3,
	#",": 2,
	#"-": 2,
#}
#
#func _ready():
	#bbtext_regex.compile("\\[.*?\\]")
	#tag_regex.compile("<(.*?)>")
#
#func _process(_delta):
	#handle_inputs()
#
#func start(text: String):
	#raw_text = text
	#in_progress = true
	#lines = text.split("\n",true)
	#line_number = 0
#
	#read_line()
#
#func read_line():
	#if exited:
		#exited = false
		#return
#
	#if line_number > lines.size() - 1:
		#dialogue.end_dialogue()
		#return
#
	#var line = lines[line_number]
#
	## Get a clean version of the text, with no tags.
	#var parsed_text = remove_tags(line).strip_edges()
#
	#apply_tags(line)
#
	#if parsed_text.is_empty() and not node_choices.visible:
		#line_number += 1
		#read_line()
		#update_debug_text()
		#return
#
	#node_text.text = parsed_text
#
	#scroll_text(parsed_text)
	#update_debug_text()
#
#
#func remove_tags(line: String) -> String:
	## Get an array of tags.
	#var clean_text = tr(tag_regex.sub(line,"",true))
#
	#return clean_text
#
#func apply_tags(line: String) -> void:
	#var line_tags : Array[RegExMatch] = tag_regex.search_all(line)
#
	#node_dialogue_parser.reset_visuals()
#
	#for result in line_tags:
		#var string_tag = result.get_string(1)
#
		#node_dialogue_parser.apply_tag(string_tag)
#
#func scroll_text(text: String):
	#node_text.text = text
	#node_text.visible_characters = 0
#
	#is_text_scrolling = true
#
	#var no_bbcode_text = tr(bbtext_regex.sub(node_text.text,"",true))
#
	#for character in no_bbcode_text:
		#if is_text_scrolling:
			#node_text.visible_characters += 1
#
			#node_timer_character.start()
			#await node_timer_character.timeout
#
			## Logic for special characters like !?.,- that should wait a little bit more before scrolling.
			#var max_index = no_bbcode_text.length() - 1
			#var last_character = no_bbcode_text[clamp(node_text.visible_characters-1, 0, max_index)]
#
			#if last_character in CHARACTER_SCROLL_DELAY.keys():
				#for amount in range(CHARACTER_SCROLL_DELAY[last_character]):
					#node_timer_character.start()
					#await node_timer_character.timeout
#
#
	#is_text_scrolling = false
#
#func handle_inputs():
	#if Input.is_action_just_pressed("Continue Dialogue") and not is_text_scrolling and not node_choices.visible:
		#next_line()
#
	#if Input.is_action_just_pressed("Skip Dialogue"):
		#is_text_scrolling = false
		#node_text.visible_characters = -1
#
#func next_line():
	#line_number += 1
	#read_line()
#
#func update_debug_text():
	#var finished_string = ""
#
	#for i in range(lines.size()):
		#var line = lines[i]
		#var constructed_string = str(i) + " (" + str(i+1) + ") "
#
		#if i == line_number:
			#constructed_string += "[i]--->\t" + line + "[/i]"
		#else:
			#constructed_string += "\t\t\t" + line
#
		#if line == "":
			#constructed_string = constructed_string.insert(0, "[color=dimgray]")
			#constructed_string += "[/color]"
#
		#elif line.contains("<choice="):
			#constructed_string = constructed_string.insert(0, "[color=yellow]")
			#constructed_string += "[/color]"
#
		#elif line.contains("<signal="):
			#constructed_string = constructed_string.insert(0, "[color=medium_spring_green]")
			#constructed_string += "[/color]"
#
		#elif line.contains("<end"):
			#constructed_string = constructed_string.insert(0, "[color=tomato]")
			#constructed_string += "[/color]"
#
		#constructed_string += "\n"
		#finished_string += constructed_string
#
	#node_debug_text.text = finished_string
	#node_debug_text.scroll_to_line(clamp(line_number - 1, 0, lines.size() - 1))
#
##=SIGNALS========================================
#func _on_choice_1_pressed():
	#line_number = node_dialogue_parser.choice_lines[0]
	#read_line()
#
#func _on_choice_2_pressed():
	#line_number = node_dialogue_parser.choice_lines[1]
	#read_line()
#
#func _on_choice_3_pressed():
	#line_number = node_dialogue_parser.choice_lines[2]
	#read_line()
#
#func _on_choice_4_pressed():
	#line_number = node_dialogue_parser.choice_lines[3]
	#read_line()
