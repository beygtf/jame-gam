extends Sprite2D

var og_scale: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	og_scale = scale


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("space"):
		pulse_heart()
		
func pulse_heart() -> void:
	var tween = create_tween()
	
	tween.tween_property(self, "scale", og_scale * 1.5, 0.1)
	
	tween.tween_property(self, "scale", og_scale, 0.15)
