extends Area3D

@export var hidden: bool = true

@export var hidables: Array[Node3D]

func _ready() -> void:
	_update()

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		hidden = false
		_update()

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("Player"):
		hidden = true
		_update()

func _update():
	for hidable: Node3D in hidables:
		hidable.visible = hidden
