extends CharacterBody2D

var speed = 500

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	var rage = clamp(Global.rage / 100.0, 0.0, 1.0)
	
	$Camera2D.offset = Vector2(randf_range(-10,10), randf_range(-10,10)) * rage * 0.3
	$"../CanvasModulate".color = Color(1.0, 1.0 - rage * 0.3, 1.0 - rage * 0.3)
	
	var direction = Input.get_vector("left","right","up","down")
	velocity = direction * speed
	if direction.x > 0:
		$playersprite.flip_h = false
	elif direction.x < 0:
		$playersprite.flip_h = true
	move_and_slide()
