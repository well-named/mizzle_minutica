extends Node3D

@export var ocularia_spawn_pos: Vector3
@export var ocularia_spawn_radius: float

@export var ocularia_input_1: ThrowableInput
@export var ocularia_input_2: ThrowableInput

var minutica_dict: Dictionary = {
	["calm","plant"]: "meadow",
	["calm","water"]: "lvl2",
	["plant","water"]: "lvl3",
}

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

func _on_portal_trigger_body_entered(body):
	if !body.is_in_group("Player"):
		return
	if ocularia_input_1.held_node == null: return
	if ocularia_input_2.held_node == null: return
	
	var ocularia_types_in: Array[String] = [ocularia_input_1.held_node.type, ocularia_input_2.held_node.type]
	ocularia_types_in.sort()
	
	if !minutica_dict.has(ocularia_types_in):
		DebugConsole._print("No Minutica w/ ocularia types: %s and %s" % [ocularia_types_in[0], ocularia_types_in[1]], ["err"])
	
	SceneChanger.call_deferred("_change_to_scene",minutica_dict[ocularia_types_in])
