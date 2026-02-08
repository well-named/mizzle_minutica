extends LineEdit

var pre_autocomplete_text: String = ""
var current_autocomplete: int = 0

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_text_indent"):
		var autocomplete_options: Array[String] = []
		for cmd: String in DebugConsole.command_register.keys():
			if cmd.contains(pre_autocomplete_text):
				autocomplete_options.append(cmd)
				
		if autocomplete_options.size() > 0:
			text = autocomplete_options[current_autocomplete]
			current_autocomplete += 1
			if current_autocomplete > autocomplete_options.size() -1:
				current_autocomplete = 0
			caret_column = 9999999999 #this is kinda terrible but I don't expect to have cmds with millions of characters

func _on_text_changed(new_text: String) -> void:
	pre_autocomplete_text = new_text
	current_autocomplete = 0
