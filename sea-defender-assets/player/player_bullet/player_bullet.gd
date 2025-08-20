extends AnimatedSprite2D

var bullet_position = Vector2(1,0)
const SPEED = Vector2(200, 0)

func _ready() -> void:
	rotation_degrees = randf_range(-10, 10)
	#bullet_position = bullet_position.rotated(rotation)
	
func _physics_process(delta):
	global_position += (bullet_position * SPEED * delta )


func _on_tree_exited() -> void:
	queue_free()
