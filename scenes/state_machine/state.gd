extends Node
class_name State

@export var allowed_previous_states: Array[String]
@export var denied_previous_states: Array[String]

@export var allowed_next_states: Array[String]

var is_active_state = false

#Tells the state machine if it can change into this state
func can_enter(previous_state_name: String):
	if allowed_previous_states.size() > 0:
		if !allowed_previous_states.has(previous_state_name):
			return false
	if denied_previous_states.has(previous_state_name):
		return false

#We can choose to not allow a state change
func can_exit(next_state_name: String):
	if allowed_next_states.size() > 0:
		if !allowed_next_states.has(next_state_name):
			return false

#Called when we are changing states
func _exit() -> void:
	is_active_state = false
	for child in get_children():
		if child is StateComponent:
			child._exit()

#Called when we first get into the state
func _enter() -> void:
	is_active_state = true
	for child in get_children():
		if child is StateComponent:
			child._enter()

#Do whatever you want in a normal _process only if active.
func _update(delta: float) -> void:
	for child in get_children():
		if child is StateComponent:
			child._update(delta)

#Do physiscs _process things.
func _physics_update(delta: float) -> void:
	for child in get_children():
		if child is StateComponent:
			child._physics_update(delta)
