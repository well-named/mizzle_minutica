extends Node

@export var player: CharacterBody3D
# This represents the player's inertia.
@export var push_force = 80.0

func _physics_process(_delta):
	# after calling move_and_slide()
	for i in player.get_slide_collision_count():
		var c = player.get_slide_collision(i)
		if c.get_collider() is RigidBody3D:
			c.get_collider().apply_central_impulse(-c.get_normal() * push_force)
