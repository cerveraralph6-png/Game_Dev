extends CanvasLayer

@onready var panel = find_child("Panel*", true, false)
@onready var label = find_child("Label", true, false)
@onready var prompt = find_child("InteractPrompt", true, false)

var is_active: bool = false 

func _ready():
	if panel: panel.hide()
	if prompt: prompt.hide()

func show_dialogue(text: String):
	is_active = true
	if prompt: prompt.hide()
	if label: label.text = text
	if panel: panel.show()

func _input(event):
	if is_active and event.is_action_pressed("interact"):

		get_viewport().set_input_as_handled()
		close_dialogue()

func close_dialogue():
	is_active = false
	if panel: panel.hide()

func set_prompt(is_visible: bool):
	if prompt:
		prompt.visible = is_visible and not is_active
