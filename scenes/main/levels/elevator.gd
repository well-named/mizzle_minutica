extends Node3D

var moving_back: bool = false

@export var anim_body: AnimatableBody3D
@export var timer: Timer

@export var start: Node3D
@export var end: Node3D

func _ready() -> void:
	anim_body.global_position = start.global_position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if timer.is_stopped():
		if moving_back:
			anim_body.global_position = end.global_position
		else:
			anim_body.global_position = start.global_position
	else:
		if !moving_back:
			anim_body.global_position = lerp(end.global_position, start.global_position, timer.time_left / timer.wait_time)
		else:
			anim_body.global_position = lerp(start.global_position, end.global_position, timer.time_left / timer.wait_time)

func _on_move_timer_timeout() -> void:
	moving_back = !moving_back

func _on_button_btn_pressed() -> void:
	if timer.is_stopped():
		timer.start()
