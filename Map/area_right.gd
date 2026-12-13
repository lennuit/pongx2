class_name AreaRightUp extends Area2D

signal ball_entered_up(ball:BallRight)

func _ready() -> void:
	body_entered.connect(_on_ball_entered_up)

func _on_ball_entered_up(ball:BallRight)->void:
	ball_entered_up.emit(ball)
