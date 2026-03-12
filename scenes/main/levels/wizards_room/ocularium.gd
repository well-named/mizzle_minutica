extends Node3D

@export var ocularia_spawn_pos: Vector3
@export var ocularia_spawn_radius: float

func _on_button_btn_pressed() -> void:
	SceneChanger._change_to_scene("lvl1")

func _ready() -> void:
	var num_to_spawn: int = 0
	for type in GameProgress.ocularia.keys():
		if GameProgress.ocularia[type]["collected"]:
			num_to_spawn += 1
	
	var points: Array = get_circle_points(num_to_spawn)
	var index: int = 0
	for type in GameProgress.ocularia.keys():
		if GameProgress.ocularia[type]["collected"]:
			ObjectSpawner._spawn_object("ocularia", {
				"pos" = points[index],
				"rot" = Vector3.ZERO,
				"type" = type
			})
			index += 1

func get_circle_points(count: int) -> Array[Vector3]:
	var points: Array[Vector3] = []
	for i in count:
		var angle = (TAU / count) * i
		var point = Vector3.ZERO
		point.x = ocularia_spawn_pos.x + cos(angle) * ocularia_spawn_radius
		point.y = ocularia_spawn_pos.y
		point.z = ocularia_spawn_pos.z + sin(angle) * ocularia_spawn_radius
		points.append(point)
	return points
