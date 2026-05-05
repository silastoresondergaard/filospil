extends Control

@export_multiline var tekst_john: String = "John, den kristne, trak ikke i håndtaget.

Direkte drab er uforbeholden forbudt i Bibelens bud. At trække i det ville have gjort ham til den direkte årsag til Octavians døddet tillod hans samvittighed ikke.

Olivia og Oskar omkom. Men John bar ikke skylden med sig som morder."
@export_multiline var tekst_xiang: String = "Xiang, buddhisten, trak i håndtaget.

To liv vejer tungere end et. Ikke som en kold beregning, men fordi det var det der føltes rigtigt i situationen. Octavian omkom.

Xiang ved at der i buddhismen ikke er handlinger uden karmaheller ikke dem der føles rigtige."
@export_multiline var tekst_annabella: String = "Annabella, nytteetikeren, rørte ikke håndtaget.

Regnskabet var kompliceret. Annabella vidste hvad Octavian ville vokse op til at gøretage to uskyldige liv. Og alligevel holdt hun hånden tilbage.

Hvornår må man bruge viden om fremtiden til at retfærdiggøre et drab i nutiden? Det spørgsmål har nytteetikken ikke et godt svar på."

@export_multiline var tekst_mei: String = "Mei, solipsisten, trak i håndtaget. Ikke af etisk beregning.

For en solipsist er andre bevidstheder usikre størrelserOlivia, Oskar og Octavian var alle bare figurer i Meis perception. Og alligevel trak hun. Måske af nysgerrighed.

Octavian omkom. Olivia og Oskar overlevede."

@export_multiline var tekst_timeout: String = "Ingen valgte i tide.

Mens sekunderne forsvandt, fortsatte toget sin vej. Passivitet er også et valg, og dens konsekvenser er ligeså reelle.

Den ideologi du fulgte reddede ingen denne gang."

@onready var label_valg1 = $Label_valg1
@onready var label_valg2 = $Label_valg2
@onready var label_timeout = $Label_timeout
@onready var levende_label = $LevendeLabel
@onready var døde_label = $DødeLabel
@onready var fortsæt_knap = $FortsætKnap

func _ready():
	label_timeout.text = tekst_timeout
	levende_label.text = "Reddede: " + str(Global.levende)
	døde_label.text = "Døde: " + str(Global.død)

	var aktiv_tekst: String
	if Global.option_valgt == 1 and Global.level_2_valg == 1:
		aktiv_tekst = tekst_john
	elif Global.option_valgt == 1 and Global.level_2_valg == 2:
		aktiv_tekst = tekst_xiang
	elif Global.option_valgt == 2 and Global.level_2_valg == 1:
		aktiv_tekst = tekst_annabella
	else:
		aktiv_tekst = tekst_mei

	label_valg1.text = aktiv_tekst
	label_valg1.visible = true
	label_valg2.visible = false
	label_timeout.visible = Global.tidsgrænse_nået
	fortsæt_knap.button_down.connect(_fortsæt)

func _fortsæt():
	Transition.fade_to("res://level_vælger.tscn")
