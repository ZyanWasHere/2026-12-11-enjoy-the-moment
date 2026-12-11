extends CharacterBody3D

@export var jump: int = 4

func _physics_process(delta: float) -> void:
	move_and_slide()
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump
