extends CharacterBody3D

# 1) add rayscast, helps interact with object
# 2) add the interact() function to what's going to be interacted with

@onready var interaction_ray: RayCast3D = $head/Camera3D/RayCast3D

func try_interaction() -> void:
	if (interaction_ray.is_colliding()):
		var target = interaction_ray.get_collider()
		
		if target.has_method("interact"):
			target.interact()

func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("interact")):
		try_interaction()


#func interact() -> void: # now we can add this function in anything we want to interact with
