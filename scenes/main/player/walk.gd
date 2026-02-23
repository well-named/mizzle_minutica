extends State

@export var actor: CharacterBody3D
@export var move_speed: float

var camera: Camera3D
var move_input_dir: Vector2

#Tells the state machine if it can change into this state
func can_enter(previous_state_name: String) -> bool:
	if super.can_enter(previous_state_name) != null: return false
	move_input_dir.x = Input.get_axis("move_back","move_forward")
	move_input_dir.y = Input.get_axis("move_left","move_right")
	return actor.is_on_floor() and move_input_dir.length() > 0

#We can choose to not allow a state change
func can_exit(next_state_name: String):
	if super.can_exit(next_state_name) != null: return false
	return true

func _enter() -> void:
	camera = get_viewport().get_camera_3d()
	super._enter()

func _physics_process(delta: float) -> void:
	move_input_dir.y = Input.get_axis("move_forward","move_back")
	move_input_dir.x = Input.get_axis("move_left","move_right")
	move_input_dir = move_input_dir.normalized()
	camera = get_viewport().get_camera_3d()
	move_input_dir = move_input_dir.rotated(-camera.global_rotation.y)
	actor.velocity.x = move_input_dir.x * delta * move_speed
	actor.velocity.z = move_input_dir.y * delta * move_speed
