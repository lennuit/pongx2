class_name AreaRightDown extends Area2D
signal ball_entered_down(ball:BallRight)

func _ready() -> void:
	body_entered.connect(_on_ball_entered_down)

func _on_ball_entered_down(ball: BallRight)->void:
	ball_entered_down.emit(ball)
