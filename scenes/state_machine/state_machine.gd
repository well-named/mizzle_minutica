extends Node
class_name StateMachine

#This is exported so we can set a default state
@export var current_state: State

@export var debug_states: bool = false

func _ready() -> void:
	for child in get_children():
		if child is State:
			_change_state(child)
			return

func _process(delta: float) -> void:
	_check_state(delta)
	current_state._update(delta)

func _physics_process(delta: float) -> void:
	current_state._physics_update(delta)
	$"..".move_and_slide()

func _check_state(_delta: float) -> void:
	for child: Node in get_children():
		if child is State:
			if current_state != child and child.can_enter(current_state.name) and current_state.can_exit(child.name):
				_change_state(child)
				break

func _change_state(new_state: State):
	if current_state == new_state:
		return
	if current_state != null: current_state._exit()
	new_state._enter()
	current_state = new_state
	if debug_states:
		print("New State: %s" % current_state.name)
		DebugConsole._print("New State: [color=SlateBlue]%s[/color]." % current_state.name)
		#$StateLabel.text = "State: %s" % current_state.name
