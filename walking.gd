extends CharacterBody3D

@export var speed: int = 10

func _physics_process(delta: float) -> void:
	move_and_slide()
	
	if (Input.is_action_pressed("forward")):
		velocity.x = speed
	if (Input.is_action_pressed("backwards")):
		velocity.x = -speed
	if (Input.is_action_pressed("left")):
		velocity.y = speed
	if (Input.is_action_pressed("right")):
		velocity.y = -speed
	else:
		pass
