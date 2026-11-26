extends Node

var field_of_view := preload("res://autoload/settings/field_of_view.tres")
var use_crt_filter := preload("res://autoload/settings/use_crt_filter.tres")
var debug_settings_random_value := preload("res://autoload/settings/debug_settings_random_value.tres")

func _ready():
	print("TODO: scan the folder with all the settings and raise a warning if some of them are not here.")
