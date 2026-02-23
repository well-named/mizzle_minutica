extends Control

func _ready() -> void:
	pivot_offset = size/2
	if visible:
		var camera = get_viewport().get_camera_3d()
		global_position = camera.unproject_position($"..".global_position) - pivot_offset

func _process(_delta: float) -> void:
	if visible:
		var camera = get_viewport().get_camera_3d()
		global_position = camera.unproject_position($"..".global_position) - pivot_offset

func adjust_pivot():
	pivot_offset = size/2
