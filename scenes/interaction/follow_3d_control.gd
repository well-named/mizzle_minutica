extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if visible:
		var camera = get_viewport().get_camera_3d()
		global_position = camera.unproject_position($"..".global_position) - pivot_offset
