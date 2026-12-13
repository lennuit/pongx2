class_name Main extends Node2D

@export var ball_left:BallLeft
@export var ball_right:BallRight
@export var map:TileMapLayer
@export var score:Control
@onready var player_score = score.find_child("PlayerScore",true,false) as PlayerScore
@onready var ai_score = score.find_child("AIScore",true,false) as AIScore
@export var initial_pause:float = 1.0
func _ready() -> void:
	get_tree().paused = true
	await get_tree().create_timer(initial_pause,true).timeout
	get_tree().paused = false
	var area_right_up := map.find_child("AreaRightUp",true,false) as AreaRightUp
	if area_right_up and ball_right:
		area_right_up.ball_entered_up.connect(_area_detect_right_up)
	var area_right_down := map.find_child("AreaRightDown",true,false) as AreaRightDown
	if area_right_down and ball_right:
		area_right_down.ball_entered_down.connect(_area_detect_right_down)
	var area_left_up := map.find_child("AreaLeftUp",true,false) as AreaLeftUp
	if area_left_up and ball_left:
		area_left_up.ball_entered_up.connect(_area_detect_left_up)
	var area_left_down := map.find_child("AreaLeftDown",true,false) as AreaLeftDown
	if area_left_down and ball_left:
		area_left_down.ball_entered_down.connect(_area_detect_left_down)
func _area_detect_left_up(ball:BallLeft)->void:
	ball.reset_ball()
	player_score.player_add_score()
func _area_detect_left_down(ball:BallLeft)->void:
	ball.reset_ball()
	ai_score.ai_add_score()
func _area_detect_right_up(ball:BallRight)->void:
	ball.reset_ball()
	player_score.player_add_score()
func _area_detect_right_down(ball:BallRight)->void:
	ball.reset_ball()
	ai_score.ai_add_score()
func _input(_event: InputEvent) -> void:
	
	if Input.is_action_just_pressed("m"):
		get_tree().change_scene_to_file("res://Scene/menu.tscn")
		
