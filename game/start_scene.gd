extends Control

@onready var brugernavn_input = $BrugernavnInput
@onready var adgangskode_input = $AdgangskodeInput
@onready var login_knap = $LoginKnap
@onready var register_knap = $RegisterKnap
@onready var status_label = $StatusLabel
@onready var http_request = $HTTPRequest
@onready var start_buton = $TextureRect/start_buton
@onready var gæst_knap = $GæstKnap

var logger_ind = false
var venter_på_fremskridt = false

func _ready():
	start_buton.button_down.connect(_on_start_pressed)
	login_knap.button_down.connect(_on_login_pressed)
	register_knap.button_down.connect(_on_register_pressed)
	gæst_knap.button_down.connect(_on_gæst_pressed)
	http_request.request_completed.connect(_on_svar)

func _on_start_pressed():
	Global.nuværende_level = 1
	Transition.fade_to("res://level_vælger.tscn")

func _on_gæst_pressed():
	Global.valgt_karakter = "Gæst"
	Global.nuværende_level = 1
	Transition.fade_to("res://level_vælger.tscn")

func _on_login_pressed():
	logger_ind = true
	_send("http://127.0.0.1:8000/login")

func _on_register_pressed():
	logger_ind = false
	_send("http://127.0.0.1:8000/register")

func _send(url):
	var body = JSON.stringify({
		"username": brugernavn_input.text,
		"password": adgangskode_input.text
	})
	http_request.timeout = 5.0
	http_request.request(url, ["Content-Type: application/json"], HTTPClient.METHOD_POST, body)

func _on_svar(result, code, _headers, body):
	if result != HTTPRequest.RESULT_SUCCESS or code == 0:
		if venter_på_fremskridt:
			venter_på_fremskridt = false
			Global.nuværende_level = 1
			Transition.fade_to("res://level_vælger.tscn")
		else:
			status_label.text = "Serveren er ikke tilgængelig. Prøv som gæst."
		return

	var svar = JSON.parse_string(body.get_string_from_utf8())
	if svar == null:
		status_label.text = "Ugyldigt svar fra serveren."
		return

	if venter_på_fremskridt:
		venter_på_fremskridt = false
		if svar.get("found"):
			Global.nuværende_level = svar.get("nuværende_level", 1)
			Global.option_valgt = svar.get("option_valgt", 0)
			Global.problem_2_valg = svar.get("problem_2_valg", 0)
			Global.levende = svar.get("levende", 0)
			Global.død = svar.get("død", 0)
		else:
			Global.nuværende_level = 1
		Transition.fade_to("res://level_vælger.tscn")
		return

	if svar.get("ok"):
		if logger_ind:
			Global.valgt_karakter = svar.get("username")
			status_label.text = "Logger ind..."
			venter_på_fremskridt = true
			http_request.request(
				"http://127.0.0.1:8000/load_progress/" + Global.valgt_karakter,
				[], HTTPClient.METHOD_GET, ""
			)
		else:
			status_label.text = "Bruger oprettet! Log nu ind."
	else:
		status_label.text = svar.get("error", "Noget gik galt")
