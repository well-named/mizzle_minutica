extends Node3D

@export var main_scene: PackedScene

func _on_start_button_btn_pressed() -> void:
	SceneChanger._change_to_scene("wizards_room")

func _on_quit_button_btn_pressed() -> void:
	get_tree().quit()

func _on_settings_button_btn_pressed() -> void:
	DebugConsole._print("No settings page yet", ["warn"])
