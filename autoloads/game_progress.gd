extends Node

var observation_points: int = 0
var crystals: int = 0

func _ready() -> void:
	DebugConsole.register_cmd("/observe", "collect the named observation")
	DebugConsole.register_cmd("/get_observe_points", "collect an amount of observation points")
	DebugConsole.cmd_entered.connect(_cmd_observe)

func _cmd_observe(cmd: String, cmd_data: Array):
	if cmd == "/observe":
		if cmd_data.size() != 1:
			DebugConsole._print("incorrect number of args", ["err"])
			return
		if !observations.has(cmd_data[0]):
			DebugConsole._print("no observation called %s" % cmd_data[0], ["err"])
			return
		_collect_observation(cmd_data[0])
		DebugConsole._print("new_total: %s" % observation_points)
	elif cmd == "/get_observe_points":
		if cmd_data.size() != 1:
			DebugConsole._print("incorrect number of args", ["err"])
			return
		if !cmd_data[0].is_valid_int():
			DebugConsole._print("%s is not an integer" % cmd_data[0], ["err"])
			return
		observation_points += cmd_data[0]
		DebugConsole._print("new_total: %s" % observation_points)

func _collect_observation(observation: String):
	if !observations.has(observation):
		return
	if observations[observation]["collected"] == true:
		return
	observations[observation]["collected"] = true
	observation_points += observations[observation]["value"]

var ocularia: Dictionary = {
	"plant": {
		"collected": true,
		"core": "res://scenes/objects/ocularia/ocularia_cores/plant_core.tscn"
	},
	"calm": {
		"collected": true,
		"core": "res://scenes/objects/ocularia/ocularia_cores/calm_core.tscn"
	},
	"water": {
		"collected": false,
		"core": "res://scenes/objects/ocularia/ocularia_cores/water_core.tscn"
	},
	#"fire": {
		#"collected": false,
		#"core": "res://scenes/objects/ocularia/ocularia_cores/plant_core.tscn"
	#},
}

#The observations to be made.
var observations: Dictionary = {
	"example_observation": {
		"value": 100,
		"collected": false
	},
	"top_of_world": {
		"value": 100,
		"collected": false
	},
	"fall_out_world": {
		"value": 100,
		"collected": false
	},
	"break_throwable": {
		"value": 10,
		"collected": false
	},
}
