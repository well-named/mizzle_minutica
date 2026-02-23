extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !DebugConsole.command_register.keys().has("/tp"):
		DebugConsole.register_cmd("/tp", "teleports the player to the X Y Z")
	if !DebugConsole.command_register.keys().has("/tpwp"):
		DebugConsole.register_cmd("/tpwp", "teleports the player to a warp point")
	if !DebugConsole.command_register.keys().has("/set_spd"):
		DebugConsole.register_cmd("/set_spd", "sets the walk speed of the player")
	DebugConsole.cmd_entered.connect(_tp_player)
	DebugConsole.cmd_entered.connect(_warp_player)
	DebugConsole.cmd_entered.connect(_set_speed)

func _tp_player(cmd: String, cmd_data: Array):
	if cmd != "/tp":  return
	if cmd_data.size() != 3:
		DebugConsole._print("incorrect number of args", ["err"])
		return
	var new_pos: Vector3 = $"..".global_position
	if !cmd_data[0].is_valid_float() or !cmd_data[1].is_valid_float() or !cmd_data[2].is_valid_float():
		DebugConsole._print("choords must be valid floats", ["err"])
		return
	new_pos.x = cmd_data[0] as float
	new_pos.y = cmd_data[1] as float
	new_pos.z = cmd_data[2] as float
	
	$"..".global_position = new_pos
	$"..".velocity = Vector3.ZERO

func _warp_player(cmd: String, _cmd_data: Array):
	if cmd != "/tpwp":  return
	#if cmd_data.size() != 1:
		#DebugConsole._print("incorrect number of args", ["err"])
		#return
	DebugConsole._print("not implemented yet, please use /tp instead, to implement go to cmd_manager on player scene", ["warn"])

func _set_speed(cmd: String, cmd_data: Array):
	if cmd != "/set_spd":  return
	if cmd_data.size() != 1:
		DebugConsole._print("incorrect number of args", ["err"])
		return
	if !cmd_data[0].is_valid_float():
		DebugConsole._print("speed must be a valid float", ["err"])
		return
	$"../StateMachine/Walk".move_speed = cmd_data[0] as float
