extends CharacterBody3D


@export var MouseSensitivity: int = .002
@onready var head: Node3D = $head # gets node called "head" in the tree

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			rotate_y(-event.relative.x * MouseSensitivity)
			head.rotate_x(-event.relative.y * MouseSensitivity)
		
			# limit head rotation
			head.rotation.x = clamp(head.rotation.x, deg_to_rad(-89), deg_to_rad(89))
