extends Sprite3D

var timer = 0


func _process(delta: float) -> void:
	timer += delta
	
	if (timer > 3 and modulate.a > 0):
		modulate.a -= delta
	pass
