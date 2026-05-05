extends Node

#I am manually setting the names and stuff in the script because Godot's editor kinda stinks for editing dictionaries
var scenes: Dictionary = {
	"title": "res://scenes/main/levels/title_screen/title_screen_3d.tscn",
	"wizards_room": "res://scenes/main/levels/wizards_room/wizard_room.tscn",
	"meadow": "res://scenes/main/levels/minutica_1/meadow_minutica.tscn",
	"lvl2": "res://scenes/main/levels/minutica_2/minutica_2.tscn",
	"lvl3": "res://scenes/main/levels/minutica_3/minutica_3.tscn",
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DebugConsole.register_cmd("/change_scene", "changes the active scene to the named scene")
	DebugConsole.cmd_entered.connect(_change_scene_cmd)

func _change_scene_cmd(cmd: String, cmd_data: Array):
	if cmd != "/change_scene":  return
	if cmd_data.size() != 1:
		DebugConsole._print("incorrect number of args", ["err"])
		return
	if !scenes.keys().has(cmd_data[0]):
		DebugConsole._print("no scene named %s exsists" % cmd_data[0], ["err"])
		return
	get_tree().change_scene_to_file(scenes[cmd_data[0]])

func _change_to_scene(scene_name: String):
	get_tree().change_scene_to_file(scenes[scene_name])
