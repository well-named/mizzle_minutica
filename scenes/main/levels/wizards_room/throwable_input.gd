extends Node3D


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		SceneChanger.call_deferred("_change_to_scene","wizards_room")
	
	if body.is_in_group("Collectable"):
		body._collect()
	
	if body is RigidBody3D:
		body.queue_free()

func _on_area_3d_body_entered(_body: Node3D) -> void:
	#print("Hello")
	pass # Replace with function body.
