extends Node

@export var node_to_follow: CharacterBody3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if node_to_follow.velocity.length() > 0.2:
		var new_angle = Vector3.FORWARD.signed_angle_to(node_to_follow.velocity.normalized(), Vector3.UP)
		$"..".global_rotation.y = new_angle
