extends CharacterBody2D

@export var speed = 150.0

var player: Node2D = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if player != null:
		#look_at(player.global_position)
		
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * speed
		move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == player:
		Global.rage += 10
		print(Global.rage)
	
