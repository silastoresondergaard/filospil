extends Control

@onready var start_knap = $Button

func _ready():
	start_knap.button_down.connect(_on_start_pressed)

func _on_start_pressed():
	Transition.fade_to("res://start_scene.tscn")
