extends Node3D

var moving_back: bool = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if $MoveTimer.is_stopped():
		$AnimatableBody3D.global_position = $Start.global_position
	elif !moving_back:
		$AnimatableBody3D.global_position = lerp($End.global_position, $Start.global_position, $MoveTimer.time_left / $MoveTimer.wait_time)
	else:
		$AnimatableBody3D.global_position = lerp($Start.global_position, $End.global_position, $MoveTimer.time_left / $MoveTimer.wait_time)

func _on_move_timer_timeout() -> void:
	moving_back = !moving_back
	if moving_back: $MoveTimer.start()

func _on_button_btn_pressed() -> void:
	if !moving_back and $MoveTimer.is_stopped():
		$MoveTimer.start()
