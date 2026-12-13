class_name PlayerPaddleRight extends CharacterBody2D
@export var speed:float

func _physics_process(delta: float) -> void:
	velocity.x = 0
	var direction = Input.get_axis("player_right_l","player_right_r")
	velocity.x = direction*speed
	move_and_collide(velocity*delta)
