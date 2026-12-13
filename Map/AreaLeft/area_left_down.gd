class_name AreaLeftDown extends Area2D
signal ball_entered_down(ball:BallLeft)

func _ready() -> void:
	body_entered.connect(_on_ball_entered_down)

func _on_ball_entered_down(ball:BallLeft)->void:
	ball_entered_down.emit(ball)
