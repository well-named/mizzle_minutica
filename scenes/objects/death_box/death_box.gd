extends Area3D

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		get_tree().create_timer(0.25).timeout.connect(SceneChanger._change_to_scene.bind("wizards_room"))
		return
	
	if body.is_in_group("Collectable"):
		body._collect()
	
	if body is RigidBody3D:
		body.queue_free()
