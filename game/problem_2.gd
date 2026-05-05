extends Node

@export var karakter_storrelse_hitler: Vector2 = Vector2(0.8, 0.8)
@export var karakter_storrelse_financebro: Vector2 = Vector2(0.8, 0.8)
@export var karakter_storrelse_baby: Vector2 = Vector2(0.8, 0.8)
@export var karakter_storrelse_oldguy: Vector2 = Vector2(0.8, 0.8)


@export var problem_2_valg_financebro: int = 1
@export var problem_2_valg_oldguy: int = 2


@export var problem_2_valg_hitler: int = 1

@export var problem_2_valg_baby: int = 2

var v1: int
var v2: int

@onready var aktiv_kar = $valgt_karakter
@onready var passiv_kar = $valgt_karakter_2
@onready var tooltip = $Tooltip
@onready var tooltip_label = %TooltipLabel
@onready var togsti_1 = %PathFollow1
@onready var togsti_2 = %PathFollow2
@onready var knap_1 = $Knap1
@onready var knap_2 = $Knap2
@onready var toglyd = $Toglyd
@onready var menuknap = %Button
@onready var menu = %PauseMenu
@onready var timer_boks: Panel = $TimerPanel
@onready var bjælke: ProgressBar = %TimerBar
@onready var fortsæt_knap = %FortsætKnap
@onready var afslut_knap = %AfslutKnap
@onready var genstar_knap = %GenstartKnap
@onready var filosof_knap = $"CanvasLayer/PauseMenu/VBoxContainer/FilosofiGuideKnap"
@onready var guide = $"CanvasLayer/GuidePanel"
@onready var luk_guide = $"CanvasLayer/GuidePanel/LukGuideKnap"

@onready var problem_panel = $ProblemPanel
@onready var timer: Timer = $NedtællingTimer

@onready var ka1 = $Ka1
@onready var ka2 = $Ka2
@onready var ka3 = $Ka3

@export var blod_forsinkelse: float = 3.7
@onready var blod_1 = $Blood_animation_1
@onready var blod_2 = $Blood_animation_2
@onready var blod_3 = $Blood_animation_3
@onready var lever_anim = $Lever_animation
@onready var intro = $"CanvasLayer/IntroOverlay"
@onready var ok_knap = $"CanvasLayer/IntroOverlay/IntroPanel/VBoxContainer/ForståetKnap"





var financebro_texture = preload("res://ka_5.webp")
var hitler_texture = preload("res://ka_4.webp")
var baby_texture = preload("res://ka_7.webp")
var oldguy_texture = preload("res://ka_6.webp")

func _ready():
	intro.visible = true
	Global.tidsgrænse_nået = false
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.08, 0.08, 0.08, 0.9)
	style.set_corner_radius_all(6)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	tooltip.add_theme_stylebox_override("panel", style)
	tooltip_label.custom_minimum_size = Vector2(280, 0)
	tooltip_label.size.x = 280

	if Global.option_valgt == 1:
		aktiv_kar.texture = financebro_texture
		aktiv_kar.scale = karakter_storrelse_financebro
		passiv_kar.texture = oldguy_texture
		passiv_kar.scale = karakter_storrelse_oldguy
		v1 = problem_2_valg_financebro
		v2 = problem_2_valg_oldguy
	elif Global.option_valgt == 2:
		aktiv_kar.texture = hitler_texture
		aktiv_kar.scale = karakter_storrelse_hitler
		passiv_kar.texture = baby_texture
		passiv_kar.scale = karakter_storrelse_baby
		v1 = problem_2_valg_hitler
		v2 = problem_2_valg_baby



	blod_1.visible = false
	blod_2.visible = false
	blod_3.visible = false


	knap_1.button_down.connect(_on_knap_1_trykket)
	knap_2.button_down.connect(_on_knap_2_trykket)
	menuknap.button_down.connect(_åbn_menu)
	fortsæt_knap.button_down.connect(_luk_menu)
	afslut_knap.button_down.connect(_afslut_spil)
	genstar_knap.button_down.connect(_genstart_spil)
	filosof_knap.button_down.connect(func(): guide.visible = true)
	luk_guide.button_down.connect(func(): guide.visible = false)
	ok_knap.button_down.connect(_on_forstået)
	if Global.intro_problem2_vist:
		intro.visible = false
		timer.start()


func _on_forstået() -> void:
	Global.intro_problem2_vist = true
	intro.visible = false
	timer.start()

func _on_timer_udløbet():
	Global.tidsgrænse_nået = true
	_on_knap_1_trykket()

func _on_knap_1_trykket():
	if knap_1.disabled:
		return
	timer.stop()
	timer_boks.visible = false
	knap_1.disabled = true
	knap_2.disabled = true
	knap_1.modulate.a = 0.0
	knap_2.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(problem_panel, "modulate:a", 0.0, 0.5)
	Global.problem_2_valg = v1
	Global.level_2_valg = 1
	
	Global.overført_karakter_texture = passiv_kar.texture
	Global.overført_karakter_scale = passiv_kar.scale
	await get_tree().create_timer(1.0).timeout
	_kør_path(v1)

func _on_knap_2_trykket():
	if knap_2.disabled:
		return
	timer.stop()
	timer_boks.visible = false
	knap_1.disabled = true
	knap_2.disabled = true
	knap_1.modulate.a = 0.0
	knap_2.modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(problem_panel, "modulate:a", 0.0, 0.5)
	Global.problem_2_valg = v2
	Global.level_2_valg = 2
	
	Global.overført_karakter_texture = aktiv_kar.texture
	Global.overført_karakter_scale = aktiv_kar.scale
	await get_tree().create_timer(1.0).timeout
	_kør_path(v2)


func _åbn_menu():
	menu.visible = true
	
	get_tree().paused = true
func _luk_menu():
	menu.visible = false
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
	Global.levende = 0
	Global.død = 0

func _kør_path(valg: int):
	if valg == 1:
		togsti_1.running = true
		toglyd.play()
		await get_tree().create_timer(blod_forsinkelse).timeout
		blod_2.visible = true
		blod_2.play("default")
		
		await get_tree().create_timer(0.5).timeout
		blod_1.visible = true
		blod_1.play("default")
		await blod_1.animation_finished
		Global.død += 2
		Global.levende += 1
	else:
		lever_anim.play("leveranimation")
		togsti_2.running = true
		toglyd.play()
		await get_tree().create_timer(blod_forsinkelse).timeout
		blod_3.visible = true
		blod_3.play("default")
		
		await blod_3.animation_finished
		Global.død += 3
		Global.levende += 2
	Global.nuværende_level += 1
	
	await _gem_fremskridt()
	Transition.fade_to("res://konsekvens_scene_level2.tscn")
	
func _process(_delta):
	if not timer.is_stopped():
		bjælke.value = timer.time_left
	var mouse_pos = get_viewport().get_mouse_position()
	var hovering = false

	if aktiv_kar.texture:
		if aktiv_kar.get_rect().has_point(aktiv_kar.to_local(mouse_pos)):
			tooltip_label.text = Global.tooltip_tekst_ka5 if Global.option_valgt == 1 else Global.tooltip_tekst_ka4
			hovering = true
	
	if passiv_kar.texture:
		if passiv_kar.get_rect().has_point(passiv_kar.to_local(mouse_pos)):
			tooltip_label.text = Global.tooltip_tekst_ka6 if Global.option_valgt == 1 else Global.tooltip_tekst_ka7
			hovering = true

	if ka1.visible and ka1.get_rect().has_point(ka1.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka1
		hovering = true
	if ka2.visible and ka2.get_rect().has_point(ka2.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka2
		hovering = true
	if ka3.visible and ka3.get_rect().has_point(ka3.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka3
		hovering = true

	tooltip.visible = hovering
	if hovering:
		_placer_tooltip(mouse_pos)
	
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
