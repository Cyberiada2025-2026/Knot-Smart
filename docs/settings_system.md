# How to add a new Setting

1. Create a new Resource of type Setting in `res://settings/.../`
2. Assign a default value and (optionally) a display name to the created Setting
3. Add the new Setting to one of the categories in `settings_list.gd`. For example:
```gdscript
class _Debug:
	var your_new_setting := preload("res://settings/debug/your_new_setting.tres")
```
4. Restart Godot (sorry for that, Godot is weird okay)
5. Enter the `settings_menu.tscn` scene, select SettingsGenerator Node and check all the setting categories that you wish to be visible in the settings menu (usually all of them)
6. Press the "Regenerate settings" button



# How to use Settings (from a script)

1. Create a function that will be called every time the setting changes. For example:
```gdscript
func _update_speed(new_speed: float):
	my_speed = new_speed
```
2. In `_ready()` add the following lines:
```gdscript
func _ready() -> void:
	SettingsList.debug.speed_example.updated.connect(_update_speed) # the _update_speed function will be called everytime the setting value changes
	_update_speed(SettingsList.debug.speed_example.value) # call the function immediately in _ready, to use the current setting value
```



# How to use Settings (from the Editor)

1. Create a new SettingConnector Node
2. Assign one of the already existing Settings to its "setting" parameter (via Load / Quick Load)
3. Connect the setting_updated signal of the SettingConnector to a method of your choice in another Node. That method will be called everytime the Setting value changes
4. (Optionally) Uncheck "emit signal during ready", if you want it to only be emitted when the Setting value changes, and not during the `_ready` method
