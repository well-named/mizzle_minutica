extends Button

@export var scene: PackedScene

func _enter_tree() -> void:
	grab_focus(true)

func _pressed() -> void:
	get_tree().change_scene_to_packed(scene)
