extends Node

signal quest_updated

var quest_active: bool = false
var quest_finished: bool = false 

var items = {
	"swords": 0,
	"torches": 0,
	"bottles": 0
}

func start_quest():
	quest_active = true
	get_tree().call_group("quest_items", "reveal")

func add_item(type: String):
	if items.has(type):
		items[type] += 1
		quest_updated.emit()
