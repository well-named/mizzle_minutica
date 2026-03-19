extends Node3D

signal btn_pressed()

@export var btn_sound: AudioStream
@export var btn_disabled_sound: AudioStream
@export var btn_text: String
@export var btn_mat: Material
var disabled: bool = false

func _ready() -> void:
	$TextPos/Label.text = btn_text
	$ButtonMesh.material_override = btn_mat

func _on_interact_point_interracted() -> void:
	if disabled: 
		AudioManager._play_clip(btn_disabled_sound, "SFX")
		return
	$ButtonMesh/PressAnimTimer.start()
	btn_pressed.emit()
	AudioManager._play_clip(btn_sound, "SFX")
