class_name AIPaddleRight extends CharacterBody2D
@export var speed:float
@export var deadzone:float
@export var ball:CharacterBody2D

func _physics_process(delta: float) -> void:
	if ball == null:
		return
	var difference_x = ball.global_position.x - global_position.x
	var direction_x:float = 0.0
	if abs(difference_x) > deadzone:
		direction_x = sign(difference_x)
		
	var motion = Vector2(direction_x * speed, 0.0)
	var collision = move_and_collide(motion * delta)
	
	if collision:
		pass
