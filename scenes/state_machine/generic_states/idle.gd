extends State

@export var state_machine: StateMachine
#Tells the state machine if it can change into this state
func can_enter(previous_state_name: String) -> bool:
	if super.can_enter(previous_state_name) != null: return false
	#If a state needs to "lock" you into it ie. a ground pound should't stop when you release down
	#it should implement can_exit()
	return !state_machine.current_state.can_enter(previous_state_name) #and state_machine.current_state.can_exit()

#We can choose to not allow a state change
func can_exit(next_state_name: String):
	if super.can_exit(next_state_name) != null: return false
	return true

func _enter() -> void:
	super._enter()
