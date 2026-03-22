extends Node3D

@export var player: CharacterBody3D
# This represents the player's inertia.
@export var push_force = 80.0

var frozen_bodies: Array = []

func _physics_process(_delta):
	for i in range(frozen_bodies.size()):
		var body = frozen_bodies.pop_back()
		body.freeze = false
		
	
	# after calling move_and_slide()
	for i in player.get_slide_collision_count():
		var collision = player.get_slide_collision(i)
		if collision.get_collider() is RigidBody3D:
			if collision.get_collider().global_position.y < global_position.y: 
				collision.get_collider().freeze = true
				frozen_bodies.append(collision.get_collider())
				return
			collision.get_collider().apply_central_impulse(-collision.get_normal() * push_force)
