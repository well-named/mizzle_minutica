extends Node

@onready var proj_name: String = ProjectSettings.get_setting("application/config/name")
@onready var proj_version: String = ProjectSettings.get_setting("application/config/version")
@export var project_color: Color
@export var version_color: Color

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$".."._print("Starting Console!")
	$".."._print("Playing [color=#%s]%s[/color], version: [color=#%s]%s[/color]" % [project_color.to_html(),proj_name,version_color.to_html(),proj_version])
