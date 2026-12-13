class_name PlayerPaddleLeft extends CharacterBody2D
@export var speed:float

func _physics_process(delta: float) -> void:
	velocity.x = 0
	var direction = Input.get_axis("player_left_l","player_left_r")
	velocity.x = direction * speed
	move_and_collide(velocity*delta)
