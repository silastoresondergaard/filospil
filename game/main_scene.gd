extends Control

@onready var main_scene_option_1 = $"Baggrundtog1/option 1"
@onready var main_scene_option_2 = $"Baggrundtog1/option 2"
@onready var path_follow_1 = $"Path1/PathFollow1"
@onready var path_follow_2 = $"Path2/PathFollow2"
@onready var hitler_area = $"Hitler/Area2D"
@onready var financebro_area = $"Financebro/Area2D"
@onready var baby_area = $"Baby/Area2D"
@onready var oldguy_area = $"Oldguy/Area2D"
@export var karakter_størrelse_hitler: Vector2 = Vector2(1, 1)
@export var karakter_størrelse_financebro: Vector2 = Vector2(1, 1)
@export var karakter_størrelse_baby: Vector2 = Vector2(1, 1)
@export var karakter_størrelse_oldguy: Vector2 = Vector2(1, 1)
@export var blod_forsinkelse: float = 3.57
@onready var hitler = $Hitler
@onready var financebro = $Financebro
@onready var baby = $Baby
@onready var oldguy = $Oldguy
@onready var tooltip = $Tooltip
@onready var tooltip_label = %TooltipLabel
@onready var blod_hitler = $Blood_animation_hitler
@onready var blod_fb = $Blood_animation_financebro
@onready var blod_baby = $Blood_animation_baby
@onready var blod_oldguy = $Blood_animation_oldguy
@onready var toglyd = $Toglyd
@onready var menuknap = %Button
@onready var pause_menu = %PauseMenu
@onready var fortsæt_knap = %FortsætKnap
@onready var afslut_knap = %AfslutKnap
@onready var genstar_knap = %GenstartKnap
@onready var filosof_knap = $"CanvasLayer/PauseMenu/VBoxContainer/FilosofiGuideKnap"
@onready var guide_vindue = $"CanvasLayer/GuidePanel"
@onready var luk_guide = $"CanvasLayer/GuidePanel/LukGuideKnap"
@onready var tæller: Timer = $NedtællingTimer
@onready var timer_boks: Panel = $TimerPanel
@onready var bjælke: ProgressBar = %TimerBar
@onready var lever_anim = $Lever_animation
@onready var intro = $"CanvasLayer/IntroOverlay"
@onready var ok_knap = $"CanvasLayer/IntroOverlay/IntroPanel/VBoxContainer/ForståetKnap"

func _ready():
	intro.visible = true
	Global.tidsgrænse_nået = false
	main_scene_option_1.button_down.connect(_on_option1_pressed)
	main_scene_option_2.button_down.connect(_on_option2_pressed)
	menuknap.button_down.connect(_åbn_menu)
	fortsæt_knap.button_down.connect(_luk_menu)
	afslut_knap.button_down.connect(_afslut_spil)
	genstar_knap.button_down.connect(_genstart_spil)
	filosof_knap.button_down.connect(åben_guide)
	luk_guide.button_down.connect(_luke_guide)
	ok_knap.button_down.connect(_på_forstået)
	if Global.intro_main_vist:
		intro.visible = false
		tæller.start()

	hitler.scale = karakter_størrelse_hitler
	financebro.scale = karakter_størrelse_financebro
	baby.scale = karakter_størrelse_baby
	oldguy.scale = karakter_størrelse_oldguy

	blod_hitler.visible = false
	blod_fb.visible = false
	blod_baby.visible = false
	blod_oldguy.visible = false

	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.08, 0.08, 0.08, 0.9)
	style.set_corner_radius_all(6)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 8
	style.content_margin_bottom = 8
	tooltip.add_theme_stylebox_override("panel", style)
	tooltip_label.custom_minimum_size = Vector2(200, 0)

func _process(_delta):
	if not tæller.is_stopped():
		bjælke.value = tæller.time_left
	var mouse_pos = get_viewport().get_mouse_position()
	var hovering = false

	if hitler.visible and hitler.get_rect().has_point(hitler.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka4
		hovering = true
	elif financebro.visible and financebro.get_rect().has_point(financebro.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka5
		hovering = true
	elif baby.visible and baby.get_rect().has_point(baby.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka7
		hovering = true
	elif oldguy.visible and oldguy.get_rect().has_point(oldguy.to_local(mouse_pos)):
		tooltip_label.text = Global.tooltip_tekst_ka6
		hovering = true

	tooltip.visible = hovering
	if hovering:
		placer_tooltip(mouse_pos)

func placer_tooltip(mouse_pos: Vector2) -> void:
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


func _på_forstået() -> void:
	Global.intro_main_vist = true
	intro.visible = false
	tæller.start()

func _on_timer_udløbet():
	Global.tidsgrænse_nået = true
	_on_option1_pressed()

func _on_option1_pressed() -> void:
	if main_scene_option_1.disabled:
		return
	tæller.stop()
	timer_boks.visible = false
	Global.option_valgt = 1
	Global.død += 2
	Global.levende += 2
	main_scene_option_1.disabled = true
	main_scene_option_2.disabled = true
	await get_tree().create_timer(1.0).timeout
	path_follow_1.running = true
	toglyd.play()
	await get_tree().create_timer(blod_forsinkelse).timeout
	blod_baby.visible = true
	blod_baby.play("default")
	await get_tree().create_timer(0.6).timeout
	blod_hitler.visible = true
	blod_hitler.play("default")
	await blod_hitler.animation_finished
	_level_gennemført()

func _on_option2_pressed() -> void:
	if main_scene_option_2.disabled:
		return
	tæller.stop()
	timer_boks.visible = false
	Global.option_valgt = 2
	Global.død += 2
	Global.levende += 2
	main_scene_option_1.disabled = true
	main_scene_option_2.disabled = true
	lever_anim.play("leveranimation")
	await get_tree().create_timer(1.0).timeout
	path_follow_2.running = true
	toglyd.play()
	await get_tree().create_timer(blod_forsinkelse).timeout
	blod_oldguy.visible = true
	blod_oldguy.play("default")
	await get_tree().create_timer(0.6).timeout
	blod_fb.visible = true
	blod_fb.play("default")
	await blod_oldguy.animation_finished
	_level_gennemført()

func åben_guide():
	guide_vindue.visible = true

func _luke_guide():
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
	Global.levende = 0
	Global.død = 0

func _level_gennemført():
	Global.nuværende_level += 1
	await _gem_fremskridt()
	Transition.fade_to("res://konsekvens_scene.tscn")
