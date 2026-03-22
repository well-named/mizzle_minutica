extends StateComponent

@export var character_body: CharacterBody3D

func _physics_update(delta):
	if not character_body.is_on_floor():
		character_body.velocity += character_body.get_gravity() * delta
		print(character_body.velocity.y)
