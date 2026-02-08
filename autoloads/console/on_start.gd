extends Node

@onready var proj_name: String = ProjectSettings.get_setting("application/config/name")
@onready var proj_version: String = ProjectSettings.get_setting("application/config/version")
@onready var proj_description: String = ProjectSettings.get_setting("application/config/description")
@export var project_color: Color
@export var version_color: Color

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DebugConsole._print("Starting Console!")
	DebugConsole._print("Playing [color=#%s]%s[/color], version: [color=#%s]%s[/color]" % [project_color.to_html(),proj_name,version_color.to_html(),proj_version])
	DebugConsole._print(proj_description,["ignore"])
	
	DebugConsole.register_cmd("/help", "list available commands")
	DebugConsole.register_cmd("/h", "list available commands")
	DebugConsole.register_cmd("/?", "list available commands")
	
	DebugConsole.cmd_entered.connect(_help_cmd)

func _help_cmd(cmd_name: String, _cmd_data:Array[String]):
	if cmd_name == "/help" or cmd_name == "/h" or cmd_name == "/?":
		for cmd in DebugConsole.command_register.keys():
			DebugConsole._print("%s - %s" % [cmd, DebugConsole.command_register[cmd]])
