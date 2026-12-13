class_name BallLeft extends CharacterBody2D

var speed: float = randf_range(70,85)
@export var speed_increment: float
@export var timer:float
@export var audio:AudioStreamPlayer
func _ready() -> void:
	lunch()
	
func reset_ball()->void:
	position = Vector2(129,136)
	timer_delay()
func timer_delay()->void:
	velocity = Vector2(0.0,0.0)
	await get_tree().create_timer(timer).timeout
	lunch()
func lunch() -> void:
	var direction_y = -1 if randf() < 0.5 else 1
	var direction_x = randf_range(-0.6, 0.6)
	velocity = Vector2(direction_x, direction_y).normalized() * speed
	
func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		audio.play()
		velocity = velocity.bounce(collision.get_normal())
		var current_speed = velocity.length() + speed_increment
		var direction = velocity.normalized()
		direction.x = clampf(direction.x, -0.75, 0.75)
		direction.y = clampf(direction.y, -0.75, 0.75)
		velocity = direction.normalized() * current_speed
