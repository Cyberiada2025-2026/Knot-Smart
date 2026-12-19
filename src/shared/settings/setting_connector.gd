@tool
class_name SettingConnector
extends Node

## Class to connect to a specific setting from within the editor
## (not needed when connecting via code)

signal setting_updated(new_value: Variant)

@export var setting: Setting
@export var emit_signal_during_ready: bool = true


func _ready() -> void:
	setting.updated.connect(setting_updated.emit)
	if emit_signal_during_ready:
		setting_updated.emit(setting.value)


func set_setting_value(new_value: Variant) -> void:
	setting.value = new_value
