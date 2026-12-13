class_name AreaLeftUp extends Area2D

signal ball_entered_up(ball:BallLeft)


func _ready() -> void:
	body_entered.connect(_on_ball_entered_up)

func _on_ball_entered_up(ball:BallLeft):
		ball_entered_up.emit(ball)
