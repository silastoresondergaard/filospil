extends Node

@export_multiline var tooltip_tekst_ka1: String = "Olivia
Dydsetiker"
@export_multiline var tooltip_tekst_ka2: String = "Oskar
Nihilist"
@export_multiline var tooltip_tekst_ka3: String = "Octavian
Baby (du ved at han i fremtiden vil dræbe 2 andre)"
@export_multiline var tooltip_tekst_ka4: String = "Annabella
Nytteetiker"
@export_multiline var tooltip_tekst_ka5: String = "John
Kristen"
@export_multiline var tooltip_tekst_ka6: String = "Xiang
Buddhist"
@export_multiline var tooltip_tekst_ka7: String = "Mei
Solipsisme"
@export_multiline var tooltip_tekst_ka8: String = "Børge, 72 år
Pligtetik
Pensioneret dommer. Har fulgt loven strengt hele livet — aldrig gjort undtagelser."
@export_multiline var tooltip_tekst_ka9: String = "William, 2 år
Machiavellisme
Et lille barn. Hans forældre er kendte racister der opdragrer ham i en hadets ideologi."
@export_multiline var tooltip_tekst_ka10: String = "Jens, 34 år
Muslim
Buschauffør, far til tre børn."
@export_multiline var tooltip_tekst_ka11: String = "Josefine
radikal determinist"
@export_multiline var tooltip_tekst_ka12: String = "Ellinor
Islamistisk ekstremist"
@export_multiline var tooltip_tekst_ka13: String = "Lautaro
Jøde"

var option_valgt: int = 0
var tidsgrænse_nået: bool = false
var intro_main_vist: bool = false
var intro_problem2_vist: bool = false
var levende: int = 0
var død:int = 0

var valgt_karakter = null
var nuværende_level: int = 2
var problem_2_valg: int = 0
var level_2_valg: int = 0
var level_3_valg: int = 0
var level_4_valg: int = 0
var level_3_vælger: int = 0
var level_4_vælger: int = 0
var overført_karakter_texture = null
var overført_karakter_scale: Vector2 = Vector2(1, 1)
var overført_p3_texture_1 = null
var overført_p3_scale_1: Vector2 = Vector2(1, 1)
var overført_p3_texture_2 = null
var overført_p3_scale_2: Vector2 = Vector2(1, 1)

var missions_fuldført: Dictionary = {}

var musik_spiller: AudioStreamPlayer
var level_musik = preload("res://Level_sound.wav")
var menu_musik = preload("res://background_menu_konsekvens.mp3")
var _aktiv_scene: String = ""

func _ready():
	musik_spiller = AudioStreamPlayer.new()
	add_child(musik_spiller)
	musik_spiller.finished.connect(func(): musik_spiller.play())

func _process(_delta):
	var scene = get_tree().current_scene
	if scene == null:
		return
	var scene_sti = scene.scene_file_path
	if scene_sti == _aktiv_scene:
		return
	_aktiv_scene = scene_sti
	_skift_musik(scene_sti)

func _skift_musik(scene_sti: String):
	var level_scener = [
		"res://main_scene.tscn",
		"res://problem_2.tscn",
		"res://problem_3.tscn",
		"res://problem_4.tscn",
	]
	var ny_musik = level_musik if scene_sti in level_scener else menu_musik
	if musik_spiller.stream != ny_musik:
		musik_spiller.stream = ny_musik
		musik_spiller.play()
