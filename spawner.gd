extends Node2D

var spawn_points: Array[Marker2D] = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		if child is Marker2D:
			spawn_points.append(child)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	if spawn_points.is_empty():
		return
	
	var random_marker = spawn_points.pick_random()
	var new_enemy = preload("res://enemy.tscn").instantiate()

	new_enemy.global_position = random_marker.position
	new_enemy.player = $"../player"
	$enemy_space.add_child(new_enemy)
