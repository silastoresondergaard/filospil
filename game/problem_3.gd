extends Control

@export var problem_3_valg_ka1: int = 2
@export var problem_3_valg_ka2: int = 4
@export var problem_3_valg_ka3: int = 4
@export var problem_3_valg_ka4: int = 3
@export var problem_3_valg_ka5: int = 3
@export var problem_3_valg_ka6: int = 2
@export var problem_3_valg_ka7: int = 2

@export var karakter_storrelse_ka1: Vector2 = Vector2(0.8, 0.8)
@export var karakter_storrelse_ka2: Vector2 = Vector2(0.8, 0.8)
@export var karakter_storrelse_ka3: Vector2 = Vector2(0.8, 0.8)
var ka4_texture = preload("res://ka_4.webp")
var ka5_texture = preload("res://ka_5.webp")
var ka6_texture = preload("res://ka_6.webp")
var ka7_texture = preload("res://ka_7.webp")

@onready var overført_karakter = $OverførtKarakter
@onready var tog_ka1 = $Ka1
@onready var tog_ka2 = $Ka2
@onready var tog2 = $Ka3
@onready var tooltip = $Tooltip

@onready var tooltip_label = %TooltipLabel
@onready var tom_1 = $"Slot1/Tom1"
@onready var tom_2 = $"Slot2/Tom2"
@onready var tom_3 = $"Slot3/Tom3"
@onready var tom_4 = $"Slot4/Tom4"
@onready var slot_knap_1 = $SlotKnap1
@onready var slot_knap_2 = $SlotKnap2

@onready var slot_knap_3 = $SlotKnap3
@onready var slot_knap_4 = $SlotKnap4
@onready var anim1 = $"Redningskrans_1/AnimationPlayer"
@onready var anim2 = $"Redningskrans_2/AnimationPlayer"
@onready var krans2 = $Redningskrans_2
@onready var krans3 = $Redningskrans_3
@onready var anim3 = $"Redningskrans_3/AnimationPlayer"
@onready var krans1 = $Redningskrans_1

@onready var ka8_undervand = $Ka8Undervand
@onready var ka9_underwater = $Ka9Underwater
@onready var ka10_undervand = $Ka10Undervand
@onready var menuknap = %Button
@onready var pause_menu = %PauseMenu


@onready var fortsæt_knap = %FortsætKnap
@onready var afslut_knap = %AfslutKnap
@onready var genstar_knap = %GenstartKnap
@onready var filosof_knap = $"CanvasLayer/PauseMenu/VBoxContainer/FilosofiGuideKnap"

@onready var guide_vindue = $"CanvasLayer/GuidePanel"
@onready var luk_guide = $"CanvasLayer/GuidePanel/LukGuideKnap"
@onready var countdown: Timer = $NedtællingTimer
@onready var timer_boks: Panel = $TimerPanel
@onready var bjælke: ProgressBar = %TimerBar


const SLOT_POSITIONER = [Vector2(56, 590), Vector2(196, 590), Vector2(336, 590), Vector2(496, 590)]

var slots: Dictionary = {}

func _ready():
	
	Global.tidsgrænse_nået = false

	
	krans1.visible = false
	krans2.visible = false
	krans3.visible = false

	tog_ka1.scale = karakter_storrelse_ka1
	tog_ka2.scale = karakter_storrelse_ka2
	tog2.scale = karakter_storrelse_ka3

	if Global.problem_2_valg == 1:
		tog2.position = SLOT_POSITIONER[0]
		tog2.visible = true
		tom_1.visible = false
		slots[0] = tog2
		slot_knap_1.button_down.connect(func(): _on_slot_trykket(0, problem_3_valg_ka3))

		if Global.overført_karakter_texture != null:
			overført_karakter.texture = Global.overført_karakter_texture
			overført_karakter.scale = Global.overført_karakter_scale
			overført_karakter.position = SLOT_POSITIONER[1]
			overført_karakter.visible = true
			tom_2.visible = false
			slots[1] = overført_karakter
			var ov = _overført_valg()
			slot_knap_2.button_down.connect(func(): _on_slot_trykket(1, ov))
		else:
			slot_knap_2.disabled = true
			slot_knap_2.modulate.a = 0.0

		tom_3.visible = true
		tom_4.visible = true
		slot_knap_3.disabled = true
		slot_knap_3.modulate.a = 0.0
		slot_knap_4.disabled = true
		slot_knap_4.modulate.a = 0.0
	else:
		tog_ka1.position = SLOT_POSITIONER[0]
		tog_ka1.visible = true
		tom_1.visible = false
		slots[0] = tog_ka1
		slot_knap_1.button_down.connect(func(): _on_slot_trykket(0, problem_3_valg_ka1))

		tog_ka2.position = SLOT_POSITIONER[1]
		tog_ka2.visible = true
		tom_2.visible = false
		slots[1] = tog_ka2
		slot_knap_2.button_down.connect(func(): _on_slot_trykket(1, problem_3_valg_ka2))

		if Global.overført_karakter_texture != null:
			overført_karakter.texture = Global.overført_karakter_texture
			overført_karakter.scale = Global.overført_karakter_scale
			overført_karakter.position = SLOT_POSITIONER[2]
			
			overført_karakter.visible = true
			tom_3.visible = false
			slots[2] = overført_karakter
			var ov = _overført_valg()
			slot_knap_3.button_down.connect(func(): _on_slot_trykket(2, ov))
		else:
			slot_knap_3.disabled = true
			slot_knap_3.modulate.a = 0.0

		tom_4.visible = true
		slot_knap_4.disabled = true
		slot_knap_4.modulate.a = 0.0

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


func _on_timer_udløbet():
	Global.tidsgrænse_nået = true
	Global.level_3_vælger = 0
	_on_slot_trykket(-1, 4)

func _process(_delta):
	if not countdown.is_stopped():
		bjælke.value = countdown.time_left
	var mouse_pos = get_viewport().get_mouse_position()
	var hovering = false

	if tog_ka1.visible and tog_ka1.get_rect().has_point(tog_ka1.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka1
		hovering = true
	elif tog_ka2.visible and tog_ka2.get_rect().has_point(tog_ka2.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka2
		hovering = true
	elif tog2.visible and tog2.get_rect().has_point(tog2.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka3
		hovering = true
	elif overført_karakter.visible and overført_karakter.get_rect().has_point(overført_karakter.to_local(mouse_pos)):
		tooltip_label.text = _tooltip_for_overført()
		hovering = true
	
	elif ka8_undervand.get_rect().has_point(ka8_undervand.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka8
		hovering = true
	elif ka9_underwater.get_rect().has_point(ka9_underwater.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka9
		hovering = true
	elif ka10_undervand.get_rect().has_point(ka10_undervand.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka10
		hovering = true

	tooltip.visible = hovering
	if hovering:
		_placer_tooltip(mouse_pos)

func _tooltip_for_overført() -> String:
	if Global.overført_karakter_texture == ka4_texture:
		return Global.tooltip_tekst_ka4
	elif Global.overført_karakter_texture == ka5_texture:
		return Global.tooltip_tekst_ka5
	elif Global.overført_karakter_texture == ka6_texture:
		return Global.tooltip_tekst_ka6
	elif Global.overført_karakter_texture == ka7_texture:
		return Global.tooltip_tekst_ka7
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

func _overført_valg() -> int:
	if Global.overført_karakter_texture == ka4_texture:
		return problem_3_valg_ka4
	elif Global.overført_karakter_texture == ka5_texture:
		return problem_3_valg_ka5
	elif Global.overført_karakter_texture == ka6_texture:
		return problem_3_valg_ka6
	elif Global.overført_karakter_texture == ka7_texture:
		return problem_3_valg_ka7
	return problem_3_valg_ka4

func _vælger_kon(slot_index: int) -> int:
	if slot_index == -1:
		return 0
	var node = slots.get(slot_index)
	if node == tog_ka1:
		return 1
	elif node == tog_ka2:
		return 2
	elif node == tog2:
		return 3
	elif node == overført_karakter:
		if Global.overført_karakter_texture == ka4_texture:
			return 4
		elif Global.overført_karakter_texture == ka5_texture:
			return 5
		elif Global.overført_karakter_texture == ka6_texture:
			return 6
		elif Global.overført_karakter_texture == ka7_texture:
			return 7
	return 0

func _on_slot_trykket(slot_index: int, valg: int):
	if slot_knap_1.disabled:
		return
	countdown.stop()
	timer_boks.visible = false
	slot_knap_1.disabled = true
	slot_knap_2.disabled = true
	slot_knap_3.disabled = true
	slot_knap_4.disabled = true
	slot_knap_1.modulate.a = 0.0
	slot_knap_2.modulate.a = 0.0
	slot_knap_3.modulate.a = 0.0
	slot_knap_4.modulate.a = 0.0
	Global.level_3_valg = valg
	Global.level_3_vælger = _vælger_kon(slot_index)

	
	Global.overført_p3_texture_1 = null
	Global.overført_p3_texture_2 = null
	if slot_index != -1:
		var tæller = 0
		for idx in slots:
			if idx != slot_index:
				var node = slots[idx]
				if tæller == 0:
					Global.overført_p3_texture_1 = node.texture
					Global.overført_p3_scale_1 = node.scale
				else:
					Global.overført_p3_texture_2 = node.texture
					Global.overført_p3_scale_2 = node.scale
				tæller += 1

	await _kør_redningsanimationer(valg)
	if valg == 4:
		Global.død += 3
	else:
		Global.død += 1
		Global.levende += 2
	
	_level_gennemført()
	
	

func _kør_redningsanimationer(valg: int) -> void:
	
	if valg == 1:
		krans1.visible = true
		anim1.play("animation_player_1")
		krans2.visible = true
		anim2.play("animation_player_2")
		await get_tree().create_timer(1.1).timeout
	elif valg == 2:
		krans1.visible = true
		anim1.play("animation_player_1")
		krans3.visible = true
		anim3.play("Animation_3")
		await get_tree().create_timer(1.1).timeout
	elif valg == 3:
		krans2.visible = true
		anim2.play("animation_player_2")
		krans3.visible = true
		anim3.play("Animation_3")
		await get_tree().create_timer(1.1).timeout
	elif valg == 4:
		await get_tree().create_timer(2.0).timeout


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
	Transition.fade_to("res://konsekvens_scene_level3.tscn")
