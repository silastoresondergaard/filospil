extends Control

const max_redede = 8

@onready var score_label = $Panel/VBoxContainer/ScoreLabel
@onready var detalje_label = $Panel/VBoxContainer/DetaljeLabel
@onready var besked_label = $Panel/VBoxContainer/BeskedLabel
@onready var spil_igen_knap = $Panel/VBoxContainer/SpilIgenKnap
@onready var missionknap2_knap = $"Missionknap2/Button"
@onready var mission_panel = $MissionPanel
@onready var luk_mission_knap = $"MissionPanel/LukMissionKnap"
@onready var m1_tekst = $"MissionPanel/ScrollContainer/MissionerVBox/Mission1Panel/Mission1Status"
@onready var m2_tekst = $"MissionPanel/ScrollContainer/MissionerVBox/Mission2Panel/Mission2Status"
@onready var m3_tekst = $"MissionPanel/ScrollContainer/MissionerVBox/Mission3Panel/Mission3Status"

func _ready():
	score_label.text = "Du reddede " + str(Global.levende) + " ud af " + str(max_redede) + " mulige"
	detalje_label.text = str(Global.død) + " personer omkom"

	var andel = float(Global.levende) / float(max_redede)
	if andel >= 1.0:
		score_label.add_theme_color_override("font_color", Color(0.2, 0.75, 0.2, 1))
		besked_label.text = "Du reddede alle der var muligt at redde.
		
		Men var det de rigtige valg eller bare de mest effektive?"
	elif andel >= 0.7:
		score_label.add_theme_color_override("font_color", Color(0.7, 0.85, 0.3, 1))
		besked_label.text = "Du reddede de fleste. Dine valg var en blanding af ideologi og intuition.
		
		Ville du vælge det samme igen, vidende hvad du ved nu?"
	elif andel >= 0.5:
		score_label.add_theme_color_override("font_color", Color(0.9, 0.65, 0.2, 1))
		besked_label.text = "Lidt over halvdelen overlevede. Filosofierne bag dine valg har konsekvenser, i spillet ligesåvel som i livet.
		
		Er der en ideologi her du faktisk er enig i?"
	else:
		score_label.add_theme_color_override("font_color", Color(0.75, 0.2, 0.2, 1))
		besked_label.text = "Mange omkom. Måske var det ideologiernes skyld, eller måske dine.
		
		I etik er passivitet sjældent neutral."

	await _tjek_missioner()
	spil_igen_knap.button_down.connect(_spil_igen)
	missionknap2_knap.button_down.connect(_åbn_missioner)
	luk_mission_knap.button_down.connect(_luk_missioner)

func _tjek_missioner() -> void:
	if Global.levende == 8 and not Global.missions_fuldført.get("m1", false):
		Global.missions_fuldført["m1"] = true
		await _gem_mission("m1")
	if Global.levende == 3 and not Global.missions_fuldført.get("m2", false):
		Global.missions_fuldført["m2"] = true
		await _gem_mission("m2")
	var ka10_reddet = (Global.level_3_valg == 2 or Global.level_3_valg == 3)
	var ka12_13_reddet = (Global.level_4_valg == 1)
	if Global.option_valgt == 1 and ka10_reddet and ka12_13_reddet and not Global.missions_fuldført.get("m3", false):
		Global.missions_fuldført["m3"] = true
		await _gem_mission("m3")

func _gem_mission(mission_id: String) -> void:
	if Global.valgt_karakter == null or Global.valgt_karakter == "Gæst":
		return
	var req = HTTPRequest.new()
	add_child(req)
	req.request("http://127.0.0.1:8000/save_mission",
		["Content-Type: application/json"], HTTPClient.METHOD_POST,
		JSON.stringify({"username": Global.valgt_karakter, "mission_id": mission_id}))
	await req.request_completed
	req.queue_free()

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

func _spil_igen():
	Global.levende = 0
	Global.død = 0
	Global.nuværende_level = 1
	Global.option_valgt = 0
	Global.problem_2_valg = 0
	Global.level_2_valg = 0
	Global.level_3_valg = 0
	Global.level_4_valg = 0
	Global.level_3_vælger = 0
	Global.level_4_vælger = 0
	Global.tidsgrænse_nået = false
	Global.overført_karakter_texture = null
	Global.overført_p3_texture_1 = null
	Global.overført_p3_texture_2 = null
	Transition.fade_to("res://level_vælger.tscn")
