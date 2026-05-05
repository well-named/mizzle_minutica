extends Timer

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	$CanvasLayer/Label.text = "%s" % floorf(time_left)

func _on_timeout() -> void:
	SceneChanger._change_to_scene("wizards_room")
