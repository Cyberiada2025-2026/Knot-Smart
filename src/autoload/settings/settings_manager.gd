@tool
extends Node

## See docs for details on how to create and use settings

@export var _settings_file_path: String = "user://settings.cfg"
@export_tool_button("Open in external program", "ExternalLink") var open = _button_open

@onready var settings: Node = $Settings


func _ready() -> void:
	if Engine.is_editor_hint():
		return

	if FileAccess.file_exists(_settings_file_path):
		load_settings()


func load_settings() -> void:
	var settings_config = ConfigFile.new()
	var error = settings_config.load(_settings_file_path)
	if error != OK:
		printerr(error)
		return

	for category in settings.get_children():
		for setting in category.get_children():
			if settings_config.has_section_key(category.name, settings.name):
				setting.value = settings_config.get_value(category.name, setting.name)


func save_settings() -> void:
	var settings_config = ConfigFile.new()
	for category in settings.get_children():
		for setting in category.get_children():
			if setting.value == null:
				printerr(
					setting.resource_path, ": saving null values in config files is not supported"
				)
			settings_config.set_value(category.name, setting.name, setting.value)

	settings_config.save(_settings_file_path)


func reset_settings() -> void:
	for category in settings.get_children():
		for setting in category.get_children():
			setting.restore_default()


## The settings_path should be taken from [class SettingsList]
func get_setting(setting_path: String) -> Setting:
	return settings.get_node(setting_path)


func _button_open() -> void:
	if FileAccess.file_exists(_settings_file_path):
		OS.shell_open(ProjectSettings.globalize_path(_settings_file_path))
	else:
		printerr("File '", _settings_file_path, "' does not exist")
