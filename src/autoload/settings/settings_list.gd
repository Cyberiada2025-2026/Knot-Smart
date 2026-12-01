@tool
extends Node


class _General:
	pass


class _Graphics:
	var field_of_view := preload("res://settings/graphics/field_of_view.tres")


class _Audio:
	var volume_main := preload("res://settings/audio/volume_main.tres")


class _Gameplay:
	pass


class _Accessibility:
	var use_crt_filter := preload("res://settings/accessibility/use_crt_filter.tres")


class _Debug:
	var random_value := preload("res://settings/debug/random_value.tres")
	var test_setting := preload("res://settings/debug/test_setting.tres")


var general := _General.new()
var graphics := _Graphics.new()
var audio := _Audio.new()
var gameplay := _Gameplay.new()
var accessibility := _Accessibility.new()
var debug := _Debug.new()

## Categories from the returned dict will be shown in the custom inspector of the settings generator
var setting_categories:
	get:
		return {
			"General": general,
			"Graphics": graphics,
			"Audio": audio,
			"Gameplay": gameplay,
			"Accessibility": accessibility,
			"Debug": debug,
		}
