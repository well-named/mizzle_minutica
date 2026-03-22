extends RigidBody3D
class_name Ocularia

var core: PackedScene
@export var type: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if core == null:
		if GameProgress.ocularia.has(type):
			core = load(GameProgress.ocularia[type]["core"])
		else:
			DebugConsole._print("An ocularia w/ a non exsisting type, %s, tried to grab it's core!" % type, ["err"])
			return
	var new_core = core.instantiate()
	add_child(new_core)

func _collect():
	GameProgress.ocularia[type]["collected"] = true
	DebugConsole._print("collected ocularia of type %s" % type, ["ignore"])
