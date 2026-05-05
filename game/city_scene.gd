extends Node2D

@onready var døde_label = $"døde_label"

@onready var næste_level_button = $"næste_problem_button"

var level_scener = {
	2:"res://problem_2.tscn",
	3:"res://problem_3.tscn"
}

func _ready():
	døde_label.text = "Døde: " + str(Global.død)
	
	næste_level_button.button_down.connect(_on_næste_level_trykket)
	
func _on_næste_level_trykket():
	if level_scener.has(Global.nuværende_level):
		Transition.fade_to(level_scener[Global.nuværende_level])
		Global.nuværende_level += 1
		print("level:", Global.nuværende_level)
	else: 
		print("no mas levels")
