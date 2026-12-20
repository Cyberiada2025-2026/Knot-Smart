@tool

extends TabContainer

## Regenerate the settings menu when starting the game.
## Uncheck this if you want to preserve custom changes to the settings menu
@export var generate_on_start: bool = true

@export_tool_button("Generate all settings", "ToolAddNode") var generate = _generate
@export_tool_button("Remove all settings", "Remove") var delete = _remove


func _ready() -> void:
	if generate_on_start and not Engine.is_editor_hint():
		_generate()


func _remove() -> void:
	for child in get_children():
		# new nodes with the same names may be added in the same frame (before these are
		# actually freed), so we need to rename them, so that the new ones can use these names
		if child is ScrollContainer:
			remove_child(child)
			child.queue_free()


func _generate() -> void:
	_remove()
	for category in SettingsManager.settings.get_children():
		var new_tab = ScrollContainer.new()
		new_tab.name = category.display_name
		add_child(new_tab)
		new_tab.owner = get_tree().edited_scene_root

		var v_box_container = VBoxContainer.new()
		v_box_container.name = "SettingsVBoxContainer"
		new_tab.add_child(v_box_container)
		v_box_container.owner = get_tree().edited_scene_root
		_init_settings_tab(v_box_container, category)


func _init_settings_tab(container: Container, category: Node) -> void:
	for setting in category.get_children():
		match typeof(setting.value):
			TYPE_BOOL:
				_create_checkbox(container, setting)
			TYPE_INT, TYPE_FLOAT:
				_create_spinbox(container, setting)
			TYPE_STRING:
				_create_line_entry(container, setting)
			_:
				printerr(
					(
						'Setting: "'
						+ setting.name
						+ '" ('
						+ str(setting.get_path())
						+ "): unsupported type: "
						+ type_string(typeof(setting.value))
					)
				)
				_create_error_label(container, setting)


func _create_container_with_label(container: Container, setting: Setting) -> HBoxContainer:
	var h_box_container = HBoxContainer.new()
	h_box_container.name = setting.display_name
	container.add_child(h_box_container)
	h_box_container.owner = get_tree().edited_scene_root

	var label = Label.new()
	label.name = "SettingLabel"
	label.text = setting.display_name
	h_box_container.add_child(label)
	label.owner = get_tree().edited_scene_root
	return h_box_container


func _create_checkbox(container: Container, setting: Setting) -> void:
	var label_container = _create_container_with_label(container, setting)

	var checkbox = CheckBox.new()
	checkbox.name = "SettingCheckbox"
	checkbox.button_pressed = setting.value
	label_container.add_child(checkbox)
	checkbox.owner = get_tree().edited_scene_root

	var connector = SettingConnector.new()
	connector.name = "SettingConnector"
	connector.setting_path = setting.get_path()
	checkbox.add_child(connector)
	connector.owner = get_tree().edited_scene_root

	checkbox.toggled.connect(connector.set_setting_value, CONNECT_PERSIST)
	connector.setting_updated.connect(
		_set_checkbox_state, CONNECT_PERSIST | CONNECT_APPEND_SOURCE_OBJECT
	)


func _create_spinbox(container: Container, setting: Setting) -> void:
	var label_container = _create_container_with_label(container, setting)

	var spinbox = SpinBox.new()
	spinbox.name = "SettingSpinbox"
	spinbox.allow_greater = true
	spinbox.allow_lesser = true
	spinbox.custom_arrow_step = 0.5
	spinbox.step = 0.001
	spinbox.value = setting.value
	label_container.add_child(spinbox)
	spinbox.owner = get_tree().edited_scene_root

	var connector = SettingConnector.new()
	connector.name = "SettingConnector"
	connector.setting_path = setting.get_path()
	spinbox.add_child(connector)
	connector.owner = get_tree().edited_scene_root

	spinbox.value_changed.connect(connector.set_setting_value, CONNECT_PERSIST)
	connector.setting_updated.connect(
		_set_spinbox_value, CONNECT_PERSIST | CONNECT_APPEND_SOURCE_OBJECT
	)


func _create_line_entry(container: Container, setting: Setting) -> void:
	var label_container = _create_container_with_label(container, setting)

	var entry = LineEdit.new()
	entry.name = "SettingLineEdit"
	entry.text = setting.value
	entry.expand_to_text_length = true
	
	label_container.add_child(entry)
	entry.owner = get_tree().edited_scene_root

	var connector = SettingConnector.new()
	connector.name = "SettingConnector"
	connector.setting_path = setting.get_path()
	entry.add_child(connector)
	connector.owner = get_tree().edited_scene_root

	entry.text_submitted.connect(connector.set_setting_value, CONNECT_PERSIST)
	entry.focus_exited.connect(
		func(): connector.set_setting_value(entry.text), CONNECT_PERSIST
	)
	connector.setting_updated.connect(
		_set_entry_text, CONNECT_PERSIST | CONNECT_APPEND_SOURCE_OBJECT
	)


func _create_error_label(container: Container, setting: Setting) -> void:
	var label_container = _create_container_with_label(container, setting)

	var label = Label.new()
	label.name = "SettingErrorLabel"
	label.self_modulate = Color.RED
	label.text = str(setting.value) + " unsupported type: " + type_string(typeof(setting.value))
	label_container.add_child(label)
	label.owner = get_tree().edited_scene_root


func _set_checkbox_state(state: bool, setting_connector: Node) -> void:
	setting_connector.get_parent().button_pressed = state


func _set_spinbox_value(value: float, setting_connector: Node) -> void:
	setting_connector.get_parent().value = value


func _set_entry_text(text: String, setting_connector: Node) -> void:
	setting_connector.get_parent().text = text
