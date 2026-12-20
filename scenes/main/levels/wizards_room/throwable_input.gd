extends Node3D
class_name ThrowableInput

@export var accept_type: String

@export var hold_pos: Node3D
@export var throw_dir: Vector3
@export var throw_speed: float

var held_node: PhysicsBody3D = null

func _process(delta: float) -> void:
	if held_node != null: held_node.global_position = lerp(held_node.global_position, hold_pos.global_position, delta)

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group(accept_type):
		if held_node != null:
			held_node.freeze = false
			held_node.apply_central_impulse(throw_dir * throw_speed)
		held_node = body
		body.freeze = true
