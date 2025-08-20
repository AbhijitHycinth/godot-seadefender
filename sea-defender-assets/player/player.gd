extends AnimatedSprite2D

var player_position = Vector2(0,0)
const SPEED = Vector2(120,60)
const Bullet = preload("res://sea-defender-assets/player/player_bullet/player_bullet.tscn")
const RELOAD_DELAY = 0.2
var can_shoot = true

@onready var reloadTimer = $ReloadTimer  # $ is used to reference a child node. it can't be used to refer to parents

func _process(delta: float) -> void:
	player_position.x = Input.get_axis("move_left", "move_right")
	player_position.y = Input.get_axis("move_up", "move_down")
	player_position = player_position.normalized()
	if Input.is_action_pressed("shoot") == true && can_shoot == true:
		var bullet = Bullet.instantiate()
		if flip_h == true :
			bullet.bullet_position = -1 * bullet.bullet_position
			bullet.flip_h = true	
		bullet.global_position = global_position
		bullet.offset = Vector2(10, 0)
		get_tree().current_scene.add_child(bullet)
		can_shoot = false
		reloadTimer.start(RELOAD_DELAY)

func _physics_process(delta: float) -> void:	
	global_position += player_position * SPEED * delta
	flip_h = false 
	if player_position.x < 0: 
		flip_h = true
	if player_position.x >= 0 : 
		flip_h = false


func _on_reload_timer_timeout() -> void:
	can_shoot=true
