extends Node3D

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _unhandled_input(event: InputEvent) -> void:
	if (event.is_action_pressed("enter") or event.is_action_pressed("jump")):
		get_tree().change_scene_to_file("res://game_scene.tscn")
