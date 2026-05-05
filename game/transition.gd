extends CanvasLayer

@onready var color_rect = $ColorRect

func _ready():
	_fade_in()

func _fade_in():
	color_rect.modulate.a = 1.0
	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 0.0, 0.5)

func fade_to(scene_path: String):
	color_rect.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(color_rect, "modulate:a", 1.0, 0.5)
	await tween.finished
	get_tree().change_scene_to_file(scene_path)
	await get_tree().process_frame
	_fade_in()
