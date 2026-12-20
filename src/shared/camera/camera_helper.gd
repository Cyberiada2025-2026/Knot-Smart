class_name CameraHelper
extends Camera3D

@export var camera: Camera3D
@export var scene: Control
@export var radiation_post: ColorRect
@export var respawn_animator: RespawnAnimator

var reference: Node3D


func _ready():
	SettingsManager.get_setting(SettingsList.graphics.field_of_view).updated.connect(_update_fov)
	_update_fov(SettingsManager.get_setting(SettingsList.graphics.field_of_view).value)


func _process(_delta: float) -> void:
	if reference != null:
		camera.global_transform = reference.global_transform


func _update_fov(new_fov: float) -> void:
	camera.fov = new_fov


func set_reference(ref: Node3D) -> void:
	reference = ref


func get_radiation() -> ColorRect:
	return radiation_post


func get_respawn_animator() -> RespawnAnimator:
	return respawn_animator
