extends Area3D

# textures to swap between
@export var texture1: Texture2D
@export var texture2: Texture2D

# reference child
@onready var sprite_3d: Sprite3D = $Sprite3D

func _ready() -> void:
	sprite_3d.texture = texture1

func interact() -> void:
	sprite_3d.texture = texture2
	$AudioStreamPlayer3D.play()
