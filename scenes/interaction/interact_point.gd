extends Node3D
class_name InteractPoint

signal interracted

@export var prompt_word: String
var is_targeted: bool = false

func _ready() -> void:
	$Label.text = prompt_word
	$Label.adjust_pivot()

func  _process(_delta: float) -> void:
	$Label.visible = is_targeted

func _input(event: InputEvent) -> void:
	if is_targeted and event.is_action_pressed("interact"):
		interracted.emit()
