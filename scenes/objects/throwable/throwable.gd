extends Node3D
class_name Throwable

@export var rigidbody: RigidBody3D
@export var throw_speed: float

var hold_point: HoldPoint = null

func _physics_process(_delta: float) -> void:
	if hold_point:
		rigidbody.freeze = true
		rigidbody.global_position = hold_point.global_position

func pick_up() -> void:
	print("pick_up")
	hold_point = get_tree().get_first_node_in_group("HoldPoint")
	if hold_point.held_item:
		return
	hold_point.held_item = self
	# Remove from group so the Interactor can't target it while held,
	# preventing the throw input from immediately re-picking it up.
	$InteractPoint/Label.text = ""
	$InteractPoint.remove_from_group("Interactions")
	$InteractPoint.visible = false

func throw_item(dir: Vector3) -> void:
	# Re-enable interaction after a short delay so the throw input
	# doesn't immediately re-trigger pick_up on the same frame.
	await get_tree().create_timer(0.1).timeout
	hold_point.held_item = null
	hold_point.interactor.can_interact = true
	hold_point = null
	rigidbody.freeze = false
	rigidbody.apply_central_impulse(dir * throw_speed)
	$InteractPoint/Label.text = "Pick Up"
	$InteractPoint.add_to_group("Interactions")
	$InteractPoint.visible = true

func _on_interact_point_interracted() -> void:
	if hold_point == null:
		pick_up()
