extends Control

@export var tab_container: TabContainer


func _ready():
	visibility_changed.connect(_on_visibility_changed)
	hide()


func _on_visibility_changed():
	if visible:
		SettingsManager.load_settings()


func _unhandled_input(event):
	if (
		event is InputEventKey
		and event.is_action("pause_button")
		and event.is_pressed()
		and visible
	):
		_close_settings_window()
		get_viewport().set_input_as_handled()


func _close_settings_window():
	SettingsManager.load_settings()  # cancel unsaved changes
	hide()


func switch_to_tab(tab_idx):
	tab_container.current_tab = posmod(tab_idx, tab_container.get_tab_count())


func _on_save_and_close_pressed():
	SettingsManager.save_settings()
	_close_settings_window()


func _on_cancel_changes_pressed():
	SettingsManager.load_settings()


func _on_restore_defaults_pressed():
	SettingsManager.reset_settings()
