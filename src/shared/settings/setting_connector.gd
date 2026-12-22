class_name SettingConnector
extends Node

## Class to connect to a specific setting from within the editor
## (not needed when connecting via code)

signal setting_updated(new_value: Variant)

@export var setting_path: String

var setting: Node = null


func _ready() -> void:
	setting = get_node(setting_path)

	setting.updated.connect(setting_updated.emit)


func set_setting_value(new_value: Variant) -> void:
	setting.value = new_value
