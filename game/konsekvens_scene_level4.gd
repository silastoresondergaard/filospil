extends Control

@export_multiline var tekst_olivia: String = "Olivia løb ind i Josefines bygning og trak hende ud.

Josefine var uskyldig. Ellinor og Lautaro startede branden selv. En dydsetiker sætter ikke andres fejltagelser over sin retfærdighedssans.

Det var det eneste valg hun kunne stå inde for."

@export_multiline var tekst_oskar: String = "Oskar stod stille og så på.

I en verden uden mening er der ingen grund til at handle. At redde nogen kræver en begrundelseog nihilisme tilbyder ingen. Josefine, Ellinor og Lautaro omkom alle tre.

Oskar stiller ikke spørgsmålet om det var forkert."

@export_multiline var tekst_octavian: String = "Octavian er to år gammel. Han forstod ikke hvad der skete.

Et lille barn stod foran to brændende bygninger og blev stående. Josefine, Ellinor og Lautaro omkom. Ingen filosofi bestemte det."
@export_multiline var tekst_annabella: String = "Annabella løb ind og reddede Ellinor og Lautaro.

To liv vejer mere end et. Skyld tilhører retssystemetikke en brands røg og tidspres. Josefine omkom.

Annabellas beregning var rigtig. Det gør den ikke nemmere at leve med."

@export_multiline var tekst_john: String = "John valgte Ellinor og Lautaros bygning.

To synderes sjæle vejer ikke mindre end en uskyldigs i Guds øjne. Alle mennesker er i stand til omvendelseJohn ville ikke lade skyld alene bestemme hvem der fortjener at leve.

Josefine omkom. Det er Guds dom, ikke hans."
@export_multiline var tekst_xiang: String = "Xiang reddede Ellinor og Lautaro.

Medfølelse er ikke betinget af hvad man har gjort. To mennesker trængte til hjælp, og to er mere end en. Josefine omkom.

Ellinor og Lautaro bærer karma af egne handlinger. Det var ikke Xiangs opgave at straffe dem for det."

@export_multiline var tekst_mei: String = "Mei stod stille.

Josefine, Ellinor og Lautaro eksisterede kun som perceptioner i Meis bevidsthed. Ingen af dem var virkelige nok til at hun bevægede sig.

Alle tre omkom."

@export_multiline var tekst_børge: String = "Børge, den pensionerede dommer, reddede Ellinor og Lautaro.

Loven siger ikke at skyldige skal dø i en brand. Skyld afgøres i retten, ikke i et øjeblik med to brændende huse. Josefine omkom.

Det var ikke Børges job at dømme dem. Det har aldrig været hans job."
@export_multiline var tekst_william: String = "William er to år gammel.

Et lille barn stod foran to brændende bygninger og rørte sig ikke. Josefine, Ellinor og Lautaro omkom alle tre. Ingen filosofi bestemte det."

@export_multiline var tekst_jens: String = "Jens reddede Ellinor og Lautaro.

Islam lærer at livet er helligt. At de startede branden ændrer ikke på at de er menneskerJens har pligt til at hjælpe. Josefine omkom.

Guds retfærdighed kan vente til en anden dag."
@export_multiline var tekst_ingen_valg: String = "Du valgte ikke at gøre noget. Josefine, Ellinor og Lautaro omkom alle i flammerne.

Er passivitet et valg? I etik er det sjældent neutralt at stå stille, når man har mulighed for at handle."

@export_multiline var tekst_timeout: String = "Du nåede ikke at vælge i tide. Josefine, Ellinor og Lautaro omkom alle i flammerne."

@onready var label_valg1 = $Label_valg1
@onready var label_valg2 = $Label_valg2

@onready var label_timeout = $Label_timeout
@onready var levende_label = $LevendeLabel
@onready var døde_label = $DødeLabel
@onready var fortsæt_knap = $FortsætKnap

func _ready():
	label_valg1.text = tekst_timeout
	label_valg2.text = tekst_timeout

	if Global.tidsgrænse_nået:
		Global.død += 3
	
	elif Global.level_4_valg == 1:
		Global.levende += 2
		Global.død += 1
	elif Global.level_4_valg == 3:
		Global.død += 3
	else:
		Global.levende += 1
		Global.død += 2

	levende_label.text = "Reddede: " + str(Global.levende)
	døde_label.text = "Døde: " + str(Global.død)

	label_timeout.text = tekst_timeout
	label_timeout.visible = Global.tidsgrænse_nået
	label_valg2.visible = false

	if Global.tidsgrænse_nået:
		label_valg1.visible = false
	
	elif Global.level_4_valg == 3:
		label_valg1.text = tekst_ingen_valg
		label_valg1.visible = true
	else:
		var aktiv_tekst: String
		match Global.level_4_vælger:
			1: aktiv_tekst = tekst_olivia
			2: aktiv_tekst = tekst_oskar
			3: aktiv_tekst = tekst_octavian
			4: aktiv_tekst = tekst_annabella
			5: aktiv_tekst = tekst_john
			6: aktiv_tekst = tekst_xiang
			7: aktiv_tekst = tekst_mei
			8: aktiv_tekst = tekst_børge
			9: aktiv_tekst = tekst_william
			10: aktiv_tekst = tekst_jens
			
			_: aktiv_tekst = tekst_timeout
		label_valg1.text = aktiv_tekst
		label_valg1.visible = true

	fortsæt_knap.button_down.connect(_fortsæt)

func _fortsæt():
	Transition.fade_to("res://afslutning_scene.tscn")
