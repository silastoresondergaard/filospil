extends Control
@export_multiline var tekst_olivia: String = "Olivia kastede kransene til Børge og Jens.

En dydsetiker handler som en god person ville. Børge har pligter der skal opfyldes. Jens er far til tre børn der venter hjemme. William ville vokse op til noget mørktdet vejede tungest."

@export_multiline var tekst_oskar: String = "Oskar kastede ingen kranse.

En nihilist anerkender ingen iboende værdi i menneskeliv. Børge, William og Jens sank. For Oskar var det hverken ondt eller godtbare noget der skete."

@export_multiline var tekst_octavian: String = "Octavian er to år gammel. Han forstod ikke hvad der foregik.

Ingen filosofi, ingen beregningbare et lille barn ved kanten der ikke kunne nå. Tre mennesker druknede. Octavian vil aldrig vide hvad han ikke gjorde."
@export_multiline var tekst_annabella: String = "Annabella valgte William og Jens.

Jens har tre børn. William har et helt liv foran sig. Børge er 72. Den kolde nytteetiske beregning var rimelig ligetil.

Det er den slags logik der virker fornuftig, indtil man tænker på Børge."
@export_multiline var tekst_john: String = "John rakte ud til William og Jens.

Hvert menneske er skabt i Guds billede. Men John valgte barnet og faren over den gamle mand. Børge var 72 og tæt på sin naturlige hjemkomst.

Han bad for Børge. Det var alt han havde tilbage at give ham."


@export_multiline var tekst_xiang: String = "Xiang kastede kransene til Børge og Jens.

Medfølelse for hvem? Jens' tre børn ville miste deres far. Børge fortjente ikke at drukne efter et langt liv. William var to år gammel.

Xiang valgte. Hun bærer det."
@export_multiline var tekst_mei: String = "Mei kastede kransene til to af figurerne i sin perception.

En solipsist er aldrig helt sikker på at andre bevidstheder er virkelige. Der var ingen klar etisk kalkule bag detog alligevel handlede hun. Hvad det siger om etikken er hun ikke sikker på."
@export_multiline var tekst_timeout: String = "Du nåede ikke at vælge i tide. Alle tre druknede.

Børge, William og Jenstre vidt forskellige verdensbilleder, alle ens i det øjeblik de sank. At undlade at handle er ikke neutralt."

@onready var label_valg1 = $Label_valg1
@onready var label_valg2 = $Label_valg2
@onready var label_valg3 = $Label_valg3
@onready var label_valg4 = $Label_valg4
@onready var label_timeout = $Label_timeout
@onready var levende_label = $LevendeLabel
@onready var døde_label = $DødeLabel
@onready var fortsæt_knap = $FortsætKnap

func _ready():
	levende_label.text = "Reddede: " + str(Global.levende)
	døde_label.text = "Døde: " + str(Global.død)
	
	label_valg2.visible = false
	label_valg3.visible = false
	label_valg4.visible = false

	label_timeout.text = tekst_timeout
	label_timeout.visible = Global.tidsgrænse_nået
	
	var aktiv_tekst: String
	match Global.level_3_vælger:
		1: aktiv_tekst = tekst_olivia
		2: aktiv_tekst = tekst_oskar
		3: aktiv_tekst = tekst_octavian
		4: aktiv_tekst = tekst_annabella
		5: aktiv_tekst = tekst_john
		6: aktiv_tekst = tekst_xiang
		7: aktiv_tekst = tekst_mei
		_: aktiv_tekst = tekst_timeout

	label_valg1.text = aktiv_tekst
	
	label_valg1.visible = not Global.tidsgrænse_nået

	fortsæt_knap.button_down.connect(_fortsæt)

func _fortsæt():
	Transition.fade_to("res://level_vælger.tscn")
