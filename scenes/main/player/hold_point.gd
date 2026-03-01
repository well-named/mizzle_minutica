extends Node3D
class_name HoldPoint

@export var interactor: Interactor

var held_item: Throwable = null

func _physics_process(_delta: float) -> void:
	if held_item:
		interactor.can_interact = false

func _input(event: InputEvent) -> void:
	if held_item and event.is_action_pressed("interact"):
		# Throw in the direction the hold point (camera/hand) is facing.
		held_item.throw_item(-global_basis.z.normalized())
		held_item = null
		interactor.can_interact = true
