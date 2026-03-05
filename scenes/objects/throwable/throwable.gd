extends Node3D
class_name Throwable

@export var pick_up_sfx: AudioStream
@export var throw_sfx: AudioStream
@export var rigidbody: RigidBody3D
@export var throw_speed: float

var hold_point: HoldPoint = null
var can_be_held: bool = true

func _physics_process(_delta: float) -> void:
	if hold_point:
		rigidbody.global_position = hold_point.global_position

func _pick_up() -> void:
	var new_hold_point = get_tree().get_first_node_in_group("HoldPoint")
	if new_hold_point.held_item: return
	hold_point = new_hold_point
	hold_point._pick_up(self)
	can_be_held = false
	
	AudioManager._play_clip(pick_up_sfx, "SFX")
	
	## Remove from group so the Interactor can't target it while held,
	## preventing the throw input from immediately re-picking it up.
	$InteractPoint/Label.text = ""
	$InteractPoint.remove_from_group("Interactions")
	rigidbody.freeze = true

func _throw_item(dir: Vector3) -> void:
	rigidbody.freeze = false
	rigidbody.apply_central_impulse(dir * throw_speed)
	
	hold_point = null
	
	AudioManager._play_clip(throw_sfx, "SFX")
	
	## Re-enable interaction after a short delay so the throw input
	## doesn't immediately re-trigger pick_up on the same frame.
	get_tree().create_timer(0.75).timeout.connect(_turn_on_interaction)

func _turn_on_interaction():
	can_be_held = true
	$InteractPoint/Label.text = "Pick Up"
	$InteractPoint/Label.visible = false
	$InteractPoint.is_targeted = false
	$InteractPoint.add_to_group("Interactions")
	

func _on_interact_point_interracted() -> void:
	if can_be_held:
		_pick_up()
