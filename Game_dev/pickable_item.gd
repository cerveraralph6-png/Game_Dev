extends Area3D

@export_enum("swords", "torches", "bottles") var item_type: String = "bottles"

func _ready():

	add_to_group("quest_items")

	if not GameManager.quest_active:
		hide()
		monitoring = false 
	
	body_entered.connect(_on_body_entered)


func reveal():
	show()
	monitoring = true
	print("Item revealed!")

func _on_body_entered(body):
	if body.is_in_group("player"):
		GameManager.add_item(item_type)
		queue_free()

func _process(delta):
	if visible:
		rotate_y(2.0 * delta)
