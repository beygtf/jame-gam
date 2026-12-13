extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var new_enemy = preload("res://enemy.tscn").instantiate()

	new_enemy.position = $Marker2D.position
	new_enemy.player = $"../player"
	$enemy_space.add_child(new_enemy)
