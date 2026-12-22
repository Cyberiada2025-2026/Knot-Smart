@tool
class_name SettingCategory
extends Node

signal internal_state_changed

@export var _display_name: String:
	set(new_value):
		_display_name = new_value
		internal_state_changed.emit()

var display_name: String:
	get:
		if _display_name:
			return _display_name
		return name


func _ready():
	if not Engine.is_editor_hint():
		return

	for setting in get_children():
		setting.internal_state_changed.connect(_on_setting_internal_state_changed)
	child_entered_tree.connect(_on_child_entered_tree)
	child_exiting_tree.connect(_on_child_entered_tree)


func _on_child_entered_tree(node: Node):
	if not node.internal_state_changed.is_connected(_on_setting_internal_state_changed):
		node.internal_state_changed.connect(_on_setting_internal_state_changed)


func _on_child_exiting_tree(node: Node):
	if node.internal_state_changed.is_connected(_on_setting_internal_state_changed):
		node.internal_state_changed.disconnect(_on_setting_internal_state_changed)


func _on_setting_internal_state_changed() -> void:
	internal_state_changed.emit()


func _get_configuration_warnings() -> PackedStringArray:
	var warnings = []
	for setting in get_children():
		if setting is not Setting:
			warnings.append(setting.name + " must be of type: Setting")
	return warnings
