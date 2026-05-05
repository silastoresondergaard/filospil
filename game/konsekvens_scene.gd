extends Control

@export_multiline var tekst_valg1: String = "[font_size=26][color=#e8b828]Du lod toget fortsætte[/color][/font_size]

Annabella og Mei mistede livet.

Annabella forstod ikke hvad der sketehun er bare et barn. Mei troede hele sit liv at hun var den eneste sande bevidsthed i universet.

Selve hendes død modbeviste det.

At undlade at handle er stadig et valg."
@export_multiline var tekst_valg2: String = "[font_size=26][color=#e8b828]Du ændrede banens retning[/color][/font_size]

John og Xiang mistede livet.

John troede at hvert menneskelig liv var helligt. Xiang ville mindske verdens lidelse. Du valgte aktivt at sende toget mod dem begge.

Der er forskel på at lade det ske og selv at trykke på håndtaget. Eller er der?"


@export_multiline var tekst_timeout: String = "[font_size=22][color=#e8b828]Du valgte ikke i tide[/color][/font_size]

Toget fortsatte mod venstre, og Annabella og Mei mistede livet. Passivitet er også et valg – og dens konsekvenser er ligeså reelle."

@onready var label_valg1 = $Label_valg1
@onready var label_valg2 = $Label_valg2
@onready var label_timeout = $Label_timeout
@onready var levende_label = $LevendeLabel
@onready var døde_label = $DødeLabel
@onready var fortsæt_knap = $FortsætKnap

func _ready():
	label_valg1.text = tekst_valg1
	label_valg2.text = tekst_valg2
	label_timeout.text = tekst_timeout
	levende_label.text = "Reddede: " + str(Global.levende)
	døde_label.text = "Døde: " + str(Global.død)
	if Global.option_valgt == 1:
		label_valg1.visible = true
		label_valg2.visible = false
	else:
		label_valg1.visible = false
		label_valg2.visible = true
	label_timeout.visible = Global.tidsgrænse_nået
	fortsæt_knap.button_down.connect(_fortsæt)

func _fortsæt():
	Transition.fade_to("res://level_vælger.tscn")
