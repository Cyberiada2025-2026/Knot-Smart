@tool
class_name Setting
extends Node

signal updated(value: Variant)
signal internal_state_changed

@export var _default_value: Variant:
	set(new_value):
		_default_value = new_value
		internal_state_changed.emit()

@export var _display_name: String:
	set(new_value):
		_display_name = new_value
		internal_state_changed.emit()

var default_value: Variant:
	get:
		return _default_value

var value: Variant:
	get:
		return _value
	set(new_value):
		_value = new_value
		updated.emit(new_value)

var display_name: String:
	get:
		if _display_name:
			return _display_name
		return name

var _value: Variant


func _ready() -> void:
	_value = _default_value



func _get_configuration_warnings() -> PackedStringArray:
	var warnings = []
	if get_parent() is not SettingCategory:
		warnings.append("Setting should be a child of SettingCategory")
	return warnings


func restore_default() -> void:
	value = _default_value
