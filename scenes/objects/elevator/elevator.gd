extends Node3D
class_name Elevator

@export var moving_body: AnimatableBody3D

@export var move_time: float = 1.0
#If true move_time is m/s otherwise it is just how long to get to point B
@export var time_is_speed: bool = true
#If true cycles through list of points otherwise you must call out which point to move to.
@export var cycle_points: bool = true
@export var skip_rest_on_cycle: bool = true

@export_category("Positions List")

@export var stop_points: Array[Node3D]
#position 0 will always be starting point, Position 1 will be rest even if they are the same. 
var stop_positions: Array[Vector3] = []

@export_category("Extra Positions")
#Leave null to just have starting point be where the animatable body is.
@export var starting_point: Node3D = null
#Leave null to have it just be staring point
@export var rest_point: Node3D = null

var target_index: int = 0
var target_point: Vector3 = Vector3.ZERO
var last_point: Vector3 = Vector3.ZERO
var time_elapsed: float = 0.0
var is_moving: bool = false

# Called when the node enters the scene tree for the first time.
func _ready():
	if starting_point == null:
		starting_point = moving_body
	stop_positions.append(starting_point.global_position)
	target_point = starting_point.global_position

	if rest_point == null:
		rest_point = starting_point
	stop_positions.append(rest_point.global_position)

	for pos_node in stop_points:
		stop_positions.append(pos_node.global_position)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if moving_body.global_position == target_point: return
	if time_is_speed:
		#Where move time is M/S
		if moving_body.global_position.distance_to(target_point) <= move_time * delta:
			moving_body.global_position = target_point
			is_moving = false
		else:
			moving_body.global_position += moving_body.global_position.direction_to(target_point) * move_time * delta
	else:
		#Where move time is time till arrival.
		time_elapsed += delta
		if time_elapsed >= move_time:
			moving_body.global_position = target_point
			is_moving = false
		else:
			moving_body.global_position = lerp(last_point, target_point, time_elapsed / move_time)

func _goto_point(point_index: int):
	if !time_is_speed and is_moving:
		return
	if point_index == -1:
		point_index = get_next_point_index()
	is_moving = true
	time_elapsed = 0
	last_point = target_point
	target_index = point_index
	target_point = stop_positions[point_index]

func _goto_next_point():
	if !time_is_speed and is_moving:
		return
	if !cycle_points: return
	is_moving = true
	time_elapsed = 0
	last_point = target_point
	target_point = stop_positions[get_next_point_index()]
	
func _goto_rest_point():
	if !time_is_speed and is_moving:
		return
	is_moving = true
	time_elapsed = 0
	last_point = target_point
	target_index = 1
	target_point = stop_positions[1]

func get_next_point_index() -> int:
	if skip_rest_on_cycle and target_index == 0:
		target_index = 1
	
	target_index += 1
	
	if target_index >= stop_positions.size():
		target_index -= stop_positions.size()
	
	return target_index
	
