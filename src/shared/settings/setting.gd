@tool
class_name Setting
extends Resource

## See docs for details on how to create and use settings

signal updated(value: Variant)

@export var _default_value: Variant
@export var _display_name: String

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
		# else: return just the name from resource_path (eg.: "settings/debug/test.tres" -> "test")
		var name = resource_path.rsplit("/", true, 1)[-1]
		return name.split(".")[0]

var _value: Variant


func _init() -> void:
	# Not using `SettingManager.register_setting()` here,
	# because `@export` variables and `resource_path` are not initialized yet
	SettingsManager.queue_register_setting(self)


func initialize() -> void:
	_value = _default_value


func restore_default() -> void:
	value = _default_value
