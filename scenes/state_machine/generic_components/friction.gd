extends StateComponent

@export var character_body: CharacterBody3D
@export var friction: float = 9

func _physics_update(delta):
	character_body.velocity.x = lerpf(character_body.velocity.x, 0, delta * friction)
	character_body.velocity.z = lerpf(character_body.velocity.z, 0, delta * friction)
