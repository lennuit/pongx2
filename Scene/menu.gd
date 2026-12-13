class_name Menu extends Control

@onready var button:Button = $Button

func _ready() -> void:
	button.pressed.connect(_on_button_pressend)

func _on_button_pressend()->void:
	get_tree().change_scene_to_file("res://Scene/scene.tscn")
	print("hi")
