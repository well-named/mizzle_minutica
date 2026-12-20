extends Node

@export var elevator: Elevator

var something: bool = false

func _on_button_btn_pressed():
	elevator._goto_next_point()

func _on_area_3d_body_entered(body):
	if !body.is_in_group("Player"): return
	if something:
		pass#elevator._goto_rest_point()
	something = false

func _on_area_3d_body_exited(body):
	if !body.is_in_group("Player"): return
	something = true
