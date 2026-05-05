extends Control

const LEVELS = [
	"res://main_scene.tscn",
	"res://problem_2.tscn",
	"res://problem_3.tscn",
	"res://problem_4.tscn",
]

const MAX_PLAYABLE_LEVEL = 4

@onready var knapper = [
	$Button_level_1,
	$Button_level_2,
	$Button_level_3,
	$Button_level_4,
	$Button_level_5,
	$Button_level_6,
	$Button_level_7,
	$Button_level_8,
]
@onready var sprites = [
	$"Button_level_1/Level_1",
	$"Button_level_2/Level_2",
	$"Button_level_3/Level_3",
	$"Button_level_4/Level_4",
	$"Button_level_5/Level_5",
	$"Button_level_6/Level_6",
	$"Button_level_7/Level_7",
	$"Button_level_8/Level_8",
]
@onready var menuknap = $"Menuknap/Button"
@onready var pause_menu = $"CanvasLayer/PauseMenu"
@onready var fortsæt_knap = $"CanvasLayer/PauseMenu/VBoxContainer/FortsætKnap"
@onready var afslut_knap = $"CanvasLayer/PauseMenu/VBoxContainer/AfslutKnap"
@onready var genstar_knap = $"CanvasLayer/PauseMenu/VBoxContainer/GenstarKnap"
@onready var filosofi_guide_knap = $"CanvasLayer/PauseMenu/VBoxContainer/FilosofiGuideKnap"
@onready var guide_panel = $"CanvasLayer/GuidePanel"
@onready var luk_guide_knap = $"CanvasLayer/GuidePanel/LukGuideKnap"
@onready var missionknap2_knap = $"Missionknap2/Button"
@onready var mission_panel = $"CanvasLayer/MissionPanel"
@onready var luk_mission_knap = $"CanvasLayer/MissionPanel/LukMissionKnap"
@onready var m1_tekst = $"CanvasLayer/MissionPanel/ScrollContainer/MissionerVBox/Mission1Panel/Mission1Status"
@onready var m2_tekst = $"CanvasLayer/MissionPanel/ScrollContainer/MissionerVBox/Mission2Panel/Mission2Status"
@onready var m3_tekst = $"CanvasLayer/MissionPanel/ScrollContainer/MissionerVBox/Mission3Panel/Mission3Status"

func _ready() -> void:
	await _load_missioner()
	for i in knapper.size():
		var level_nummer = i + 1
		if level_nummer > MAX_PLAYABLE_LEVEL:
			knapper[i].disabled = true
			sprites[i].modulate = Color(0.3, 0.3, 0.3)
		elif level_nummer < Global.nuværende_level:
			knapper[i].disabled = true
			sprites[i].modulate = Color(0.4, 1.0, 0.4)
		elif level_nummer == Global.nuværende_level:
			knapper[i].disabled = false
			sprites[i].modulate = Color(1, 1, 1)
			knapper[i].button_down.connect(_on_level_knap.bind(i))
		else:
			knapper[i].disabled = true
			sprites[i].modulate = Color(0.3, 0.3, 0.3)
	menuknap.button_down.connect(_åbn_menu)
	fortsæt_knap.button_down.connect(_luk_menu)
	afslut_knap.button_down.connect(_afslut_spil)
	genstar_knap.button_down.connect(_genstart_spil)
	filosofi_guide_knap.button_down.connect(_åbn_guide)
	luk_guide_knap.button_down.connect(_luk_guide)
	missionknap2_knap.button_down.connect(_åbn_missioner)
	luk_mission_knap.button_down.connect(_luk_missioner)

func _on_level_knap(index: int):
	Transition.fade_to(LEVELS[index])

func _load_missioner() -> void:
	if Global.valgt_karakter == null or Global.valgt_karakter == "Gæst":
		return
	var req = HTTPRequest.new()
	req.timeout = 3.0
	add_child(req)
	req.request("http://127.0.0.1:8000/load_missions/" + Global.valgt_karakter,
		[], HTTPClient.METHOD_GET, "")
	var results = await req.request_completed
	req.queue_free()
	var body = results[3].get_string_from_utf8()
	var data = JSON.parse_string(body)
	if data and data.has("missions"):
		for mission_id in data["missions"]:
			Global.missions_fuldført[mission_id] = true

func _åbn_menu():
	pause_menu.visible = true

func _luk_menu():
	pause_menu.visible = false

func _åbn_guide():
	guide_panel.visible = true

func _luk_guide():
	guide_panel.visible = false

func _åbn_missioner():
	_opdater_mission_status()
	mission_panel.visible = true

func _luk_missioner():
	mission_panel.visible = false

func _opdater_mission_status():
	if Global.missions_fuldført.get("m1", false):
		m1_tekst.text = "Fuldført"
		m1_tekst.add_theme_color_override("font_color", Color(0.2, 0.9, 0.2, 1))
	else:
		m1_tekst.text = "Ikke fuldført"
		m1_tekst.add_theme_color_override("font_color", Color(0.5, 0.5, 0.5, 1))

	if Global.missions_fuldført.get("m2", false):
		m2_tekst.text = "Fuldført"
		m2_tekst.add_theme_color_override("font_color", Color(0.2, 0.9, 0.2, 1))
	else:
		m2_tekst.text = "Ikke fuldført"
		m2_tekst.add_theme_color_override("font_color", Color(0.5, 0.5, 0.5, 1))

	if Global.missions_fuldført.get("m3", false):
		m3_tekst.text = "Fuldført"
		m3_tekst.add_theme_color_override("font_color", Color(0.2, 0.9, 0.2, 1))
	else:
		m3_tekst.text = "Ikke fuldført"
		m3_tekst.add_theme_color_override("font_color", Color(0.5, 0.5, 0.5, 1))

func _afslut_spil():
	Global.valgt_karakter = null
	Global.nuværende_level = 1
	Global.option_valgt = 0
	Global.problem_2_valg = 0
	Global.level_2_valg = 0
	Global.level_3_valg = 0
	Global.level_4_valg = 0
	Global.level_3_vælger = 0
	Global.level_4_vælger = 0
	Global.levende = 0
	Global.død = 0
	Global.tidsgrænse_nået = false
	Global.intro_main_vist = false
	Global.intro_problem2_vist = false
	Global.overført_karakter_texture = null
	Global.overført_p3_texture_1 = null
	Global.overført_p3_texture_2 = null
	Transition.fade_to("res://faktiske_startscene.tscn")

func _genstart_spil():
	_nulstil_fremskridt()
	Transition.fade_to("res://level_vælger.tscn")

func _nulstil_fremskridt():
	if Global.valgt_karakter != null and Global.valgt_karakter != "Gæst":
		var req = HTTPRequest.new()
		req.timeout = 3.0
		add_child(req)
		req.request("http://127.0.0.1:8000/reset_progress",
			["Content-Type: application/json"], HTTPClient.METHOD_POST,
			JSON.stringify({"username": Global.valgt_karakter}))
	Global.nuværende_level = 1
	Global.option_valgt = 0
	Global.problem_2_valg = 0
	Global.levende = 0
	Global.død = 0
