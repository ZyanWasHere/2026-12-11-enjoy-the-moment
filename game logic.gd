extends Node3D

var timer = 0

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	$AudioStreamPlayer3D.play()


func _process(delta: float) -> void:
	timer += delta
	if (timer > 20):
		get_tree().change_scene_to_file("res://start menu.tscn")
	pass
