extends Control
class_name Console

signal cmd_entered(command, data)

@export var text_feed: TextFeed

#print will print something to the console
#tags allow for quick access to BBCode without having to manually set it up each time.
#ie. "warning" tag will color the text yellow
func _print(text: String, tags: Array = []):
	text = add_tags(text, tags)
	text_feed._print_text(text)

func add_tags(text: String, tags: Array) -> String:
	for tag in tags:
		match tag:
			"err":
				text = "[pulse freq=3.0 color=#ffffff40 ease=-1.0][color=red]%s[/color][/pulse]" % text
			"warn":
				text = "[color=yellow]%s[/color]" % text
			_:
				_print("Console text had tag with no formatting",["warn"])
	return text

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		visible = false
		release_focus()
	elif event.is_action_pressed("ui_text_completion_replace"):
		visible = true
		$Panel/VBoxContainer/LineEdit.grab_focus()
