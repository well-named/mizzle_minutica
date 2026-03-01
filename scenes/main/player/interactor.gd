extends Node3D
class_name Interactor

@export var interact_dist: float
var can_interact: bool = true

func _process(_delta: float) -> void:
	var interact_points: Array[Node] = get_tree().get_nodes_in_group("Interactions")
	
	var closest_point: Node
	var closest_point_dist: float = interact_dist * interact_dist
	
	for point: InteractPoint in interact_points:
		point.is_targeted = false
		
		if point.global_position.distance_squared_to(global_position) < closest_point_dist:
			closest_point = point
			closest_point_dist = point.global_position.distance_squared_to(global_position)
			
	if closest_point != null and can_interact: closest_point.is_targeted = true
