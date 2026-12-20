extends Node3D

@export var target: Node3D
@export var rotation_speed: float

func _process(delta: float) -> void:
	if Input.is_action_pressed("rotate_left"):
		rotate_y(delta * -rotation_speed)

	if Input.is_action_pressed("rotate_right"):
		rotate_y(delta * rotation_speed)
	
	if target != null:
		look_at(-target.global_position)
		rotation.x = 0
		rotation.z = 0
		global_position.y = target.global_position.y
