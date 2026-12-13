extends Node

var rage = 0
var score = 0

func _process(delta: float) -> void:
	rage -= 1 * delta
	if rage > 100:
		get_tree().change_scene_to_file("res://fired.tscn")
		rage = 0
