extends Control

@export var problem_4_valg_ka1: int = 2
@export var problem_4_valg_ka2: int = 3
@export var problem_4_valg_ka3: int = 3
@export var problem_4_valg_ka4: int = 1
@export var problem_4_valg_ka5: int = 1
@export var problem_4_valg_ka6: int = 1
@export var problem_4_valg_ka7: int = 3
@export var problem_4_valg_ka8: int = 1
@export var problem_4_valg_ka9: int = 3
@export var problem_4_valg_ka10: int = 1

@export var karakter_størrelse_ka8: Vector2 = Vector2(0.8, 0.8)
@export var karakter_størrelse_ka9: Vector2 = Vector2(0.8, 0.8)
@export var karakter_størrelse_ka10: Vector2 = Vector2(0.8, 0.8)
@export var karakter_størrelse_ka11: Vector2 = Vector2(1, 1)
@export var karakter_størrelse_ka12: Vector2 = Vector2(1, 1)
@export var karakter_størrelse_ka13: Vector2 = Vector2(1, 1)

var ka1_texture = preload("res://ka_1.webp")
var ka2_texture = preload("res://ka_2.webp")

var ka3_texture = preload("res://ka_3.webp")
var ka4_texture = preload("res://ka_4.webp")
var ka5_texture = preload("res://ka_5.webp")
var ka6_texture = preload("res://ka_6.webp")
var ka7_texture = preload("res://ka_7.webp")
var ka8_texture = preload("res://ka_8.webp")
var ka9_texture = preload("res://ka_9.webp")

var ka10_texture = preload("res://ka_10.webp")

@onready var ka11 = $Ka11
@onready var ka12 = $Ka12
@onready var ka13 = $Ka13
@onready var kar1 = $ReddetKarakter1
@onready var kar2 = $ReddetKarakter2
@onready var p3_kar1 = $OverførtKarakterP3_1
@onready var p3_kar2 = $OverførtKarakterP3_2
@onready var tom_1 = $"Slot1/Tom1"
@onready var tom_2 = $"Slot2/Tom2"
@onready var tom_3 = $"Slot3/Tom3"
@onready var tom_4 = $"Slot4/Tom4"
@onready var knap1 = $SlotKnap1
@onready var knap2 = $SlotKnap2
@onready var knap3 = $SlotKnap3
@onready var knap4 = $SlotKnap4
@onready var ingen_knap = $IngenValgKnap
@onready var tooltip = $Tooltip
@onready var tooltip_label = %TooltipLabel

@onready var timer_boks: Panel = $TimerPanel
@onready var bjælke: ProgressBar = %TimerBar
@onready var menuknap = %Button
@onready var pause_menu = %PauseMenu
@onready var fortsæt_knap = %FortsætKnap
@onready var afslut_knap = %AfslutKnap
@onready var genstar_knap = %GenstartKnap
@onready var filosof_knap = $"CanvasLayer/PauseMenu/VBoxContainer/FilosofiGuideKnap"
@onready var guide_vindue = $"CanvasLayer/GuidePanel"
@onready var luk_guide = $"CanvasLayer/GuidePanel/LukGuideKnap"
@onready var ned_timer: Timer = $NedtællingTimer

@onready var brandbil_1 = $"Path_brandbil_hus_ka_11/PathFollow2D"
@onready var brandbil_2 = $"Path_brandbil_hus_ka_12+13/PathFollow2D"
@onready var problem_panel = $ProblemPanel
@onready var inv_box = $InventoryBox
@onready var slot_1 = $Slot1
@onready var slot_2 = $Slot2
@onready var slot_3 = $Slot3
@onready var slot_4 = $Slot4


const SLOT_POSITIONER = [Vector2(56, 590), Vector2(196, 590), Vector2(336, 590), Vector2(480, 590)]

func _ready():
	Global.tidsgrænse_nået = false
	var valg_1: int = 0
	var valg_2: int = 0
	var ingen_reddet: bool = (Global.level_3_valg == 0 or Global.level_3_valg == 4)

	if Global.level_3_valg == 1:
		kar1.texture = ka8_texture
		kar1.scale = karakter_størrelse_ka8
		valg_1 = problem_4_valg_ka8
		kar2.texture = ka9_texture
		kar2.scale = karakter_størrelse_ka9
		valg_2 = problem_4_valg_ka9
	
	
	elif Global.level_3_valg == 2:
		kar1.texture = ka8_texture
		kar1.scale = karakter_størrelse_ka8
		valg_1 = problem_4_valg_ka8
		kar2.texture = ka10_texture
		kar2.scale = karakter_størrelse_ka10
		valg_2 = problem_4_valg_ka10
	
	elif Global.level_3_valg == 3:
		kar1.texture = ka9_texture
		kar1.scale = karakter_størrelse_ka9
		valg_1 = problem_4_valg_ka9
		kar2.texture = ka10_texture
		kar2.scale = karakter_størrelse_ka10
		valg_2 = problem_4_valg_ka10

	ka11.scale = karakter_størrelse_ka11
	ka12.scale = karakter_størrelse_ka12
	ka13.scale = karakter_størrelse_ka13

	if not ingen_reddet:
		kar1.position = SLOT_POSITIONER[0]
		kar1.visible = true
		tom_1.visible = false
		knap1.button_down.connect(_on_slot_trykket.bind(valg_1, _get_id_for_texture(kar1.texture)))

		kar2.position = SLOT_POSITIONER[1]
		kar2.visible = true
		tom_2.visible = false
		knap2.button_down.connect(_on_slot_trykket.bind(valg_2, _get_id_for_texture(kar2.texture)))
	else:
		tom_1.visible = true
		knap1.disabled = true
		knap1.modulate.a = 0.0
		tom_2.visible = true
		knap2.disabled = true
		knap2.modulate.a = 0.0

	if Global.overført_p3_texture_1 != null:
		p3_kar1.texture = Global.overført_p3_texture_1
		p3_kar1.scale = Global.overført_p3_scale_1
		p3_kar1.position = SLOT_POSITIONER[2]
		p3_kar1.visible = true
		tom_3.visible = false
		knap3.button_down.connect(_on_slot_trykket.bind(_get_valg_for_texture(Global.overført_p3_texture_1), _get_id_for_texture(p3_kar1.texture)))
	else:
		tom_3.visible = true
		knap3.disabled = true
		knap3.modulate.a = 0.0

	if Global.overført_p3_texture_2 != null:
		p3_kar2.texture = Global.overført_p3_texture_2
		p3_kar2.scale = Global.overført_p3_scale_2
		p3_kar2.position = SLOT_POSITIONER[3]
		p3_kar2.visible = true
		tom_4.visible = false
		knap4.button_down.connect(_on_slot_trykket.bind(_get_valg_for_texture(Global.overført_p3_texture_2), _get_id_for_texture(p3_kar2.texture)))
	else:
		tom_4.visible = true
		knap4.disabled = true
		knap4.modulate.a = 0.0

	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.08, 0.08, 0.08, 0.9)
	style.set_corner_radius_all(6)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	tooltip.add_theme_stylebox_override("panel", style)
	tooltip_label.custom_minimum_size = Vector2(280, 0)

	menuknap.button_down.connect(_åbn_menu)
	fortsæt_knap.button_down.connect(_luk_menu)
	afslut_knap.button_down.connect(_afslut_spil)
	genstar_knap.button_down.connect(_genstart_spil)
	filosof_knap.button_down.connect(_åbn_guide)
	luk_guide.button_down.connect(_luk_guide)
	ingen_knap.button_down.connect(_on_ingen_valg)


func _on_timer_udløbet():
	knap1.disabled = true
	knap2.disabled = true
	knap3.disabled = true
	knap4.disabled = true
	knap1.modulate.a = 0.0
	knap2.modulate.a = 0.0
	knap3.modulate.a = 0.0
	knap4.modulate.a = 0.0
	ingen_knap.disabled = true
	ingen_knap.modulate.a = 0.0
	timer_boks.visible = false
	Global.tidsgrænse_nået = true
	Global.level_4_valg = 0
	Global.level_4_vælger = 0
	_level_gennemført()

func _process(_delta):
	if not ned_timer.is_stopped():
		bjælke.value = ned_timer.time_left
	var mouse_pos = get_viewport().get_mouse_position()
	var hovering = false

	if kar1.visible and kar1.get_rect().has_point(kar1.to_local(mouse_pos)):
		tooltip_label.text = _tooltip_for_texture(kar1.texture)
		hovering = true
	elif kar2.visible and kar2.get_rect().has_point(kar2.to_local(mouse_pos)):
		tooltip_label.text = _tooltip_for_texture(kar2.texture)
		hovering = true
	elif p3_kar1.visible and p3_kar1.get_rect().has_point(p3_kar1.to_local(mouse_pos)):
		tooltip_label.text = _tooltip_for_texture(p3_kar1.texture)
		hovering = true
	elif p3_kar2.visible and p3_kar2.get_rect().has_point(p3_kar2.to_local(mouse_pos)):
		tooltip_label.text = _tooltip_for_texture(p3_kar2.texture)
		hovering = true
	elif ka11.get_rect().has_point(ka11.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka11
		hovering = true
	elif ka12.get_rect().has_point(ka12.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka12
		hovering = true
	elif ka13.get_rect().has_point(ka13.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka13
		hovering = true

	tooltip.visible = hovering
	if hovering:
		_placer_tooltip(mouse_pos)

func _tooltip_for_texture(tex) -> String:
	if tex == ka1_texture: return Global.tooltip_tekst_ka1
	elif tex == ka2_texture: return Global.tooltip_tekst_ka2
	elif tex == ka3_texture: return Global.tooltip_tekst_ka3
	elif tex == ka4_texture: return Global.tooltip_tekst_ka4
	elif tex == ka5_texture: return Global.tooltip_tekst_ka5
	elif tex == ka6_texture: return Global.tooltip_tekst_ka6
	elif tex == ka7_texture: return Global.tooltip_tekst_ka7
	elif tex == ka8_texture: return Global.tooltip_tekst_ka8
	elif tex == ka9_texture: return Global.tooltip_tekst_ka9
	elif tex == ka10_texture: return Global.tooltip_tekst_ka10
	return ""

func _placer_tooltip(mouse_pos: Vector2) -> void:
	tooltip.reset_size()
	var viewport_size = get_viewport().get_visible_rect().size
	var pos = mouse_pos + Vector2(15, -10)
	if pos.x + tooltip.size.x > viewport_size.x:
		pos.x = mouse_pos.x - tooltip.size.x - 15
	if pos.y + tooltip.size.y > viewport_size.y:
		pos.y = mouse_pos.y - tooltip.size.y + 10
	if pos.y < 0:
		pos.y = 0
	if pos.x < 0:
		pos.x = 0
	tooltip.position = pos

func _get_valg_for_texture(tex) -> int:
	if tex == ka1_texture: return problem_4_valg_ka1
	elif tex == ka2_texture: return problem_4_valg_ka2
	elif tex == ka3_texture: return problem_4_valg_ka3
	elif tex == ka4_texture: return problem_4_valg_ka4
	elif tex == ka5_texture: return problem_4_valg_ka5
	elif tex == ka6_texture: return problem_4_valg_ka6
	elif tex == ka7_texture: return problem_4_valg_ka7
	return 1

func _get_id_for_texture(tex) -> int:
	if tex == ka1_texture: return 1
	elif tex == ka2_texture: return 2
	elif tex == ka3_texture: return 3
	elif tex == ka4_texture: return 4
	elif tex == ka5_texture: return 5
	elif tex == ka6_texture: return 6
	elif tex == ka7_texture: return 7
	elif tex == ka8_texture: return 8
	elif tex == ka9_texture: return 9
	elif tex == ka10_texture: return 10
	return 0

func _kør_brandbil(valg: int) -> void:
	var fade = create_tween().set_parallel(true)
	for node in [problem_panel, inv_box, slot_1, slot_2, slot_3, slot_4,
				kar1, kar2, p3_kar1, p3_kar2]:
		fade.tween_property(node, "modulate:a", 0.0, 0.4)
	await fade.finished

	problem_panel.visible = false
	inv_box.visible = false
	slot_1.visible = false
	slot_2.visible = false
	slot_3.visible = false
	slot_4.visible = false
	kar1.visible = false
	kar2.visible = false
	p3_kar1.visible = false
	p3_kar2.visible = false

	if valg == 3:
		return

	var follow = brandbil_1 if valg == 2 else brandbil_2
	var tween = create_tween()
	tween.tween_property(follow, "progress_ratio", 1.0, 3.5)
	await tween.finished

func _on_slot_trykket(valg: int, karakter_id: int = 0):
	ned_timer.stop()
	timer_boks.visible = false
	knap1.disabled = true
	knap2.disabled = true
	knap3.disabled = true
	knap4.disabled = true
	knap1.modulate.a = 0.0
	knap2.modulate.a = 0.0
	knap3.modulate.a = 0.0
	knap4.modulate.a = 0.0
	ingen_knap.disabled = true
	ingen_knap.modulate.a = 0.0
	Global.level_4_valg = valg
	Global.level_4_vælger = karakter_id
	await _kør_brandbil(valg)
	_level_gennemført()

func _on_ingen_valg():
	ned_timer.stop()
	timer_boks.visible = false
	knap1.disabled = true
	knap2.disabled = true
	knap3.disabled = true
	knap4.disabled = true
	knap1.modulate.a = 0.0
	knap2.modulate.a = 0.0
	knap3.modulate.a = 0.0
	knap4.modulate.a = 0.0
	ingen_knap.disabled = true
	ingen_knap.modulate.a = 0.0
	Global.level_4_valg = 3
	Global.level_4_vælger = 0
	var fade = create_tween().set_parallel(true)
	for node in [problem_panel, inv_box, slot_1, slot_2, slot_3, slot_4,
				kar1, kar2, p3_kar1, p3_kar2]:
		fade.tween_property(node, "modulate:a", 0.0, 0.4)
	await fade.finished
	_level_gennemført()

func _åbn_guide():
	guide_vindue.visible = true

func _luk_guide():
	guide_vindue.visible = false

func _åbn_menu():
	pause_menu.visible = true
	get_tree().paused = true

func _luk_menu():
	pause_menu.visible = false
	get_tree().paused = false

func _afslut_spil():
	get_tree().paused = false
	Global.levende = 0
	Global.død = 0
	Transition.fade_to("res://level_vælger.tscn")

func _genstart_spil():
	get_tree().paused = false
	_nulstil_fremskridt()
	Transition.fade_to("res://level_vælger.tscn")

func _gem_fremskridt():
	if Global.valgt_karakter == null or Global.valgt_karakter == "Gæst":
		return
	var req = HTTPRequest.new()
	add_child(req)
	var body = JSON.stringify({
		"username": Global.valgt_karakter,
		"nuværende_level": Global.nuværende_level,
		"option_valgt": Global.option_valgt,
		"problem_2_valg": Global.problem_2_valg,
		"levende": Global.levende,
		"død": Global.død
	})
	req.request("http://127.0.0.1:8000/save_progress",
		["Content-Type: application/json"], HTTPClient.METHOD_POST, body)
	await req.request_completed
	req.queue_free()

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
	Global.level_3_valg = 0
	Global.level_4_valg = 0
	Global.level_3_vælger = 0
	Global.level_4_vælger = 0
	Global.overført_p3_texture_1 = null
	Global.overført_p3_texture_2 = null
	Global.levende = 0
	Global.død = 0

func _level_gennemført():
	Global.nuværende_level += 1
	await _gem_fremskridt()
	Transition.fade_to("res://konsekvens_scene_level4.tscn")
