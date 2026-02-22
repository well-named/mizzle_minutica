extends CanvasLayer
class_name Console

signal cmd_entered(command, data)

@export var text_feed: TextFeed
@export var line_edit: LineEdit

@export var command_color: Color
@export var int_color: Color
@export var float_color: Color

var command_register: Dictionary = {}
var prev_text: Array[String] = []
var cur_prev_txt: int

#returns false if it couldn't register the command, possibly from the same command being used already
func register_cmd(cmd_name: String, description: String) -> bool:
	if command_register.has(cmd_name): 
		_print("command with name \"%s\" already exsists." % cmd_name, ["err"])
		return false
	if cmd_name.contains(" "):
		_print("command with name \"%s\" has a space and is invalid." % cmd_name, ["err"])
		return false
	command_register[cmd_name] = description
	return true

#print will print something to the console
#tags allow for quick access to BBCode without having to manually set it up each time.
#ie. "warning" tag will color the text yellow
func _print(text: String, tags: Array = []) -> void:
	text = add_tags(text, tags)
	text_feed._print_text(text)

func add_tags(text: String, tags: Array) -> String:
	for tag in tags:
		match tag:
			"err":
				text = "[pulse freq=1.0 color=#ffffff40 ease=-1.0][color=red]%s[/color][/pulse]" % text
			"warn":
				text = "[color=yellow]%s[/color]" % text
			"ignore":
				text = "[color=dim_gray]%s[/color]" % text
			_:
				_print("Console text had tag with no formatting",["warn"])
	return text

func parse_cmd(cmd_text: String) -> bool:
	if cmd_text.length() <= 0: return false
	if cmd_text[0] != "/": return false
	
	var cmd_name: String = cmd_text.get_slice(" ",0)
	var cmd_data: Array[String] = []
	var formatted_cmd: String = "[color=#%s]%s[/color]" % [command_color.to_html(),cmd_text.get_slice(" ",0)]
	
	for slice in range(1,cmd_text.get_slice_count(" ")):
		var slice_text: String = cmd_text.get_slice(" ",slice)
		cmd_data.append(slice_text)
		if slice_text.is_valid_int():
			formatted_cmd += "[color=#%s] %s[/color]" % [int_color.to_html(),slice_text]
		elif slice_text.is_valid_float():
			formatted_cmd += "[color=#%s] %s[/color]" % [float_color.to_html(),slice_text]
		elif slice_text.is_valid_html_color():
			formatted_cmd += "[color=%s] %s[/color]" % [slice_text,slice_text]
		else:
			formatted_cmd += " %s" % slice_text
	
	_print(formatted_cmd)
	cmd_entered.emit(cmd_name,cmd_data)
	return true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		visible = false
		get_tree().paused = false
		$Panel.release_focus()
	elif event.is_action_pressed("ui_text_completion_replace"):
		visible = true
		get_tree().paused = true
		line_edit.grab_focus()
	
	if event.is_action_pressed("ui_up") and visible and prev_text.size() > 0:
		cur_prev_txt -= 1
		if cur_prev_txt < 0: cur_prev_txt = prev_text.size() - 1
		line_edit.text = prev_text[cur_prev_txt]
		line_edit.caret_column = 9999999999
	elif event.is_action_pressed("ui_down") and visible and prev_text.size() > 0:
		cur_prev_txt += 1
		if cur_prev_txt > prev_text.size() - 1: cur_prev_txt = 0
		line_edit.text = prev_text[cur_prev_txt]
		line_edit.caret_column = 9999999999

func _on_line_edit_text_submitted(new_text: String) -> void:
	if !parse_cmd(new_text): _print(new_text)
	prev_text.append(new_text)
	cur_prev_txt = 0
	line_edit.clear()
