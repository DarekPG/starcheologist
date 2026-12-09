extends Button

@export var cursor: Cursor
@export var scene: PackedScene

@export var title: String
@export_multiline() var description: String

func _pressed() -> void:
	cursor.change_prop(scene)

	%InspectorTitle.text = title
	%InspectorDescription.text = description
