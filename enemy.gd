extends CharacterBody2D

@export var speed = 150.0
@export var hit_sprite: Texture2D
@export var disappear_delay = 0.25

var player: Node2D = null
var has_hit: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if player != null and not has_hit:
		#look_at(player.global_position)
		
		var direction = global_position.direction_to(player.global_position)
		velocity = direction * speed
		move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body == player and not has_hit:
		has_hit = true
		Global.rage += 10
		print(Global.rage)
		if hit_sprite != null:
			$Sprite2D.texture = hit_sprite
		await get_tree().create_timer(disappear_delay).timeout
		queue_free()
	
