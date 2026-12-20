extends CanvasItem


func _ready():
	SettingsManager.get_setting(SettingsList.accessibility.use_crt_filter).updated.connect(
		_toggle_crt
	)
	_toggle_crt(SettingsManager.get_setting(SettingsList.accessibility.use_crt_filter).value)


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("toggle_crt"):
		SettingsManager.get_setting(SettingsList.accessibility.use_crt_filter).value = !visible


func _toggle_crt(toggled: bool):
	visible = toggled
