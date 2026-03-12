extends Node

var spawnable_objects: Dictionary ={
	"test_box": preload("res://scenes/objects/spawnable_objects/test_box.tscn"),
	"test_throwable": preload("res://scenes/objects/spawnable_objects/test_throwable.tscn"),
	"ocularia": preload("res://scenes/objects/ocularia/ocularia.tscn")
}

func _ready() -> void:
	DebugConsole.register_cmd("/spawn_obj", "spawns a spawnable object.")
	DebugConsole.cmd_entered.connect(_spawn_obj_cmd)

func _spawn_obj_cmd(cmd: String, cmd_data: Array):
	#check if command was our cmd and correct
	if cmd != "/spawn_obj":  return
	if !(cmd_data.size() >= 1):
		DebugConsole._print("incorrect number of args", ["err"])
		return
	if !spawnable_objects.keys().has(cmd_data[0]):
		DebugConsole._print("no objects named %s exsists" % cmd_data[0], ["err"])
		return

	var obj_data: Dictionary
	obj_data["pos"] = Vector3.ZERO
	obj_data["rot"] = Vector3.ZERO

	#if just name
	if cmd_data.size() == 1:
		_spawn_object(cmd_data[0], obj_data)
		return
	
	if cmd_data[0] == "ocularia":
		obj_data["type"] = cmd_data.pop_at(1)
	
	if cmd_data.size() >= 4:
		#IF not just name check that choords are valid
		if !(cmd_data[1].is_valid_float() and cmd_data[2].is_valid_float() and cmd_data[3].is_valid_float()):
			DebugConsole._print("choords must be valid floats", ["err"])
			return
		obj_data["pos"] = Vector3(cmd_data[1] as float,cmd_data[2] as float,cmd_data[3] as float)
		
	if cmd_data.size() >= 7:
		#IF not just name check that rotations are valid
		if !(cmd_data[4].is_valid_float() and cmd_data[5].is_valid_float() and cmd_data[6].is_valid_float()):
			DebugConsole._print("rotations must be valid floats", ["err"])
			return
		
		obj_data["rot"] = Vector3(cmd_data[4] as float,cmd_data[5] as float,cmd_data[6] as float)
	_spawn_object(cmd_data[0], obj_data)

func _spawn_object(obj_name: String, obj_data: Dictionary):#, pos: Vector3 = Vector3.ZERO, rotation: Vector3 = Vector3.ZERO):
	if !spawnable_objects.has(obj_name):
		DebugConsole._print("attempted to spawn nonexsistent spawnable", ["warn"])
		return
		
	var spawn_parent: Node3D = get_tree().get_first_node_in_group("SpawnParent")
	
	if spawn_parent == null:
		DebugConsole._print("attempted to spawn while no parents to attach spawned object exsist.", ["warn"])
		return
	
	#First make the object
	var new_obj: Node3D = spawnable_objects[obj_name].instantiate()
	#Then do anything that needs to be set before _ready()
	if obj_data.has("type"): new_obj.type = obj_data["type"]
	
	#Add it to the tree
	spawn_parent.add_child(new_obj)
	
	#Then set anything that needs the tree
	new_obj.global_position = obj_data["pos"]
	new_obj.global_rotation = obj_data["rot"]
	
