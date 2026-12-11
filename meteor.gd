extends Sprite3D 

func _physics_process(delta: float) -> void:
	
	scale.x += delta
	scale.y += delta
