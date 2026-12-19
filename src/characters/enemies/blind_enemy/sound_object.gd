class_name SoundObject
extends Node3D

@export var time_to_destroy: float = 10.0

func _ready() -> void:
	add_to_group("sound_for_enemies")
	get_tree().create_timer(time_to_destroy).timeout.connect(queue_free)
