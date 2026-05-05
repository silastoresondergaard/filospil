extends Sprite2D
@onready var karakter_1_button =$karakter_1_button

func _ready():
	karakter_1_button.button_down.connect(_on_karakter1_pressed)

func _on_karakter1_pressed():
	Global.valgt_karakter = preload("res://karakter_1.tscn")
	Transition.fade_to("res://konsekvens_scene.tscn")
