extends CharacterBody3D

@export var speed: int

# raycast
@onready var interaction_ray: RayCast3D = $head/Camera3D/RayCast3D
@onready var head: Node3D = $head

# variables
const JUMP_VELOCITY = 4.0
const MOUSE_SENSITIVITY = 0.002

# movement
func _physics_process(delta: float) -> void:

	# WASD
	var direction: Vector2 = Input.get_vector("left", "right", "forward", "back")

	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.y * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
		velocity.z = move_toward(velocity.z, 0, speed)
	
	# jump
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$"jump sound".play()
	move_and_slide()



# camera
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_pressed("pause")):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			get_tree().paused = true # this pauses the game too i think? BIG IF TRUE
		else:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
			get_tree().paused = false
			
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			rotate_y(-event.relative.x * MOUSE_SENSITIVITY)
			head.rotate_x(-event.relative.y * MOUSE_SENSITIVITY)
		
			# limit head rotation
			head.rotation.x = clamp(head.rotation.x, deg_to_rad(-89), deg_to_rad(89))
		
	if event.is_action_pressed("interact"):
		try_interaction()
		$honk.play()

# interact button
func try_interaction() -> void:
	if interaction_ray.is_colliding():
		var target = interaction_ray.get_collider()
		
		if target.has_method("interact"):
			target.interact()
