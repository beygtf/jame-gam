extends Sprite2D

var rage_meter
var speed = 2
var speed_change = 0.5
#the target size the player should press space at
var target = 1
#how far away from the target you can press space
var tolerance = 0.25

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rage_meter = get_tree().get_first_node_in_group("rage_meter")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scale.x -= speed * delta
	scale.y -= speed * delta
	if Input.is_action_just_pressed("space"):
		if (target - tolerance <= scale.x) and (target + tolerance >= scale.x):
			scale.x = 3
			scale.y = 3
			rage_meter.rage -= 5
			if speed > 1.5:
				speed -= speed_change
		else: 
			scale.x = 3
			scale.y = 3
			rage_meter.rage += 5
			speed += speed_change
	if scale.x <= target - tolerance:
		scale.x = 3
		scale.y = 3
		rage_meter.rage += 5
		speed += speed_change
