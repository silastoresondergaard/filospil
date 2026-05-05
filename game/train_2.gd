extends Sprite2D

@export var speed: float=250

@onready var main_scene_option_1 = $"../../../Baggrundtog1/option 1"
@onready var main_scene_option_2 = $"../../../Baggrundtog1/option 2"

func _ready() -> void:
	position=Vector2(770,910)


func _on_option1_pressed() -> void:
	pass
