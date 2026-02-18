extends Node3D

@export var interact_dist: float

func _process(_delta: float) -> void:
	DebugDraw3D.draw_sphere(global_position,interact_dist)
	
	var interact_points: Array[Node] = get_tree().get_nodes_in_group("Interactions")
	#print(interact_points.size())
	
	var closest_point: Node
	var closest_point_dist: float = interact_dist * interact_dist
	
	for point: InteractPoint in interact_points:
		point.is_targeted = false
		
		if point.global_position.distance_squared_to(global_position) < closest_point_dist:
			closest_point = point
			closest_point_dist = point.global_position.distance_squared_to(global_position)
			
	if closest_point != null: closest_point.is_targeted = true

func _input(event: InputEvent) -> void:
	if event.is_action("interact"):
		pass
