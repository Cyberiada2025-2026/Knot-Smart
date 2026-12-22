extends Node2D

@export var value_label: RichTextLabel

var active_sprite: Node2D
var random_value_setting = SettingsManager.get_setting(SettingsList.debug.random_value)


func _ready() -> void:
	random_value_setting.updated.connect(update_label)
	update_label(random_value_setting.value)


func update_label(value) -> void:
	value_label.text = str(value)


func _on_randomize_pressed() -> void:
	var random = RandomNumberGenerator.new()
	var new_value = snappedf(random.randf() * 100, 0.01)
	print("Randomize! (", new_value, ")")

	random_value_setting.value = new_value


func _on_save_settings_pressed() -> void:
	print("Save settings!")
	SettingsManager.save_settings()


func _on_load_settings_pressed() -> void:
	print("Load settings!")
	SettingsManager.load_settings()


func _on_reset_settings_pressed() -> void:
	print("Reset to default settings!")
	SettingsManager.reset_settings()


func _on_spawn_pressed() -> void:
	print("Spawn!")
	if active_sprite:
		return

	active_sprite = load("res://scenes/debug/settings/settings_debug_sprite.tscn").instantiate()
	add_child(active_sprite)

	random_value_setting.updated.connect(active_sprite.update_label)
	active_sprite.update_label(random_value_setting.value)


func _on_destroy_pressed() -> void:
	print("Destroy!")
	if active_sprite:
		active_sprite.queue_free()
