@tool
extends Node

## See docs for details on how to create and use settings

@export var _settings_file_path: String = "user://settings.cfg"
@export_tool_button("Open in external program", "ExternalLink") var open = _button_open

var _unregistered_settings: Array[Setting]
var _settings: Dictionary[String, Setting]


func _ready() -> void:
	register_queued_settings()

	if FileAccess.file_exists(_settings_file_path):
		load_settings()

	# save settings immediately after loading to make sure all registered settings are present in
	# the file, and to remove all unused setting keys (required when removing or renaming settings)
	save_settings()


func queue_register_setting(setting: Setting) -> void:
	_unregistered_settings.append(setting)


func register_queued_settings() -> void:
	for setting in _unregistered_settings:
		register_setting(setting)
	_unregistered_settings.clear()


func register_setting(setting: Setting) -> void:
	setting.initialize()
	_settings[setting.resource_path] = setting


func load_settings() -> void:
	var settings_config = ConfigFile.new()
	var error = settings_config.load(_settings_file_path)
	if error != OK:
		printerr(error)
		return

	for key in settings_config.get_section_keys("Settings"):
		if _settings.has(key):
			_settings[key].value = settings_config.get_value("Settings", key)


func save_settings() -> void:
	var settings_config = ConfigFile.new()
	for key in _settings:
		var setting = _settings[key]
		if setting.value == null:
			printerr(setting.resource_path, ": saving null values in config files is not supported")
		settings_config.set_value("Settings", key, setting.value)

	settings_config.save(_settings_file_path)


func reset_settings() -> void:
	for setting in _settings.values():
		setting.restore_default()


func _button_open() -> void:
	OS.shell_open(ProjectSettings.globalize_path(_settings_file_path))
