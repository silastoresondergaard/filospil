extends PathFollow2D

@export var speed: float=0.2
var running: bool = false

signal finished

func _process(delta):
	if running:
		progress_ratio += speed * delta
		if progress_ratio >= 1.0:
			running = false
			emit_signal("finished")
