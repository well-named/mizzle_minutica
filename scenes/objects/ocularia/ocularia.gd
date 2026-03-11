extends RigidBody3D

@export var inner_mat: Material
var type: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$InnerObject.material_override = inner_mat


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
