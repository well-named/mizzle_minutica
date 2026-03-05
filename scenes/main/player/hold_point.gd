extends Node3D
class_name HoldPoint

@export var interactor: Interactor

var held_item: Throwable = null
var can_throw: bool = true

func _pick_up(new_held_item: Throwable):
	held_item = new_held_item
	interactor.can_interact = false
	can_throw = false
	get_tree().create_timer(0.1).timeout.connect(_can_throw_again)
	
func _can_throw_again():
	can_throw = true

func _input(event: InputEvent) -> void:
	if held_item and event.is_action_pressed("interact"):
		if can_throw:
			## Throw in the direction the hold point (camera/hand) is facing.
			held_item._throw_item(-global_basis.z.normalized())
			held_item = null
			interactor.can_interact = true
