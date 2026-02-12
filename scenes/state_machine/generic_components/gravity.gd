extends StateComponent

@export var player: CharacterBody3D

func _physics_update(delta):
	#print("gravity: ",get_parent().name)
	if not player.is_on_floor():
		player.velocity += player.get_gravity() * delta
