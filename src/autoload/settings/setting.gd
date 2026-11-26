class_name Setting
extends Resource

signal updated(value: Variant)

@export var _default_value: Variant
var default_value: Variant:
	get:
		return _default_value

var _value: Variant
var value: Variant:
	get:
		return _value
	set(new_value):
		_value = new_value
		updated.emit(new_value)

func _init() -> void:
	# Not using `SettingManager.register_setting()` here,
	# because `@export` variables and `resource_path` are not initialized yet
	SettingsManager.queue_register_setting(self)

func initialize() -> void:
	_value = _default_value

func restore_default() -> void:
	value = _default_value
