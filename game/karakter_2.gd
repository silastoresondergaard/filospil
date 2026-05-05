extends Sprite2D
@onready var karakter_2_button =$karakter_2_button

func _ready():
	karakter_2_button.button_down.connect(_on_karakter2_pressed)

func _on_karakter2_pressed():
	Global.valgt_karakter = preload("res://karakter_2.tscn")
	Transition.fade_to("res://city_scene.tscn")
