extends MeshInstance3D

@onready var start_scale: Vector3 = scale
@onready var start_pos: Vector3 = position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if $PressAnimTimer.is_stopped():
		scale.y = start_scale.y
		position.y = start_pos.y
	else:
		scale.y = start_scale.y * ($PressAnimTimer.time_left / $PressAnimTimer.wait_time)
		position.y = start_pos.y - 0.125 * ($PressAnimTimer.time_left / $PressAnimTimer.wait_time)
