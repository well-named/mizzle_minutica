extends Node3D
class_name InteractPoint

var is_targeted: bool = false

func  _process(_delta: float) -> void:
	$Label3D.visible = is_targeted
	if is_targeted:
		DebugDraw3D.draw_sphere(global_position,0.1,Color.BLUE)
	else:
		DebugDraw3D.draw_sphere(global_position,0.1,Color.YELLOW)
