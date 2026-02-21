extends Node3D
class_name InteractPoint

var is_targeted: bool = false

func  _process(_delta: float) -> void:
	$Label.visible = is_targeted
