extends Node3D

var moving_back: bool = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if moving_back:
		$Platform.global_position = lerp($Start.global_position, $End.global_position, 1 - ($MoveTimer.time_left / $MoveTimer.wait_time))
	else:
		$Platform.global_position = lerp($Start.global_position, $End.global_position, $MoveTimer.time_left / $MoveTimer.wait_time)


func _on_move_timer_timeout() -> void:
	moving_back = !moving_back
