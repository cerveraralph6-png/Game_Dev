extends CanvasLayer

@onready var swords_label = find_child("SwordsLabel", true, false)
@onready var torches_label = find_child("TorchesLabel", true, false)
@onready var bottles_label = find_child("BottlesLabel", true, false)

func _ready():

	hide() 
	

	GameManager.quest_updated.connect(update_ui)
	update_ui()

func update_ui():
	if swords_label: swords_label.text = "Swords: " + str(GameManager.items["swords"]) + " / 2"
	if torches_label: torches_label.text = "Torches: " + str(GameManager.items["torches"]) + " / 3"
	if bottles_label: bottles_label.text = "Bottles: " + str(GameManager.items["bottles"]) + " / 15"
