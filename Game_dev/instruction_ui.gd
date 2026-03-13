extends CanvasLayer


@onready var main_container = get_child(0) 
var is_open: bool = true

func _ready():
	if main_container:
		main_container.modulate.a = 1.0 
		show()
	else:
		print("ERROR: InstructionUI has no child nodes (like a Panel or ColorRect)!")

func _input(event):

	if event.is_action_pressed("interact") and is_open:
		fade_out()
	

	if event.is_action_pressed("toggle_instructions"):
		if is_open:
			fade_out()
		else:
			fade_in()

func fade_out():
	if not main_container: return
	is_open = false
	var tween = create_tween()
	tween.tween_property(main_container, "modulate:a", 0.0, 0.4)
	await tween.finished
	hide()

func fade_in():
	if not main_container: return
	show()
	is_open = true
	var tween = create_tween()
	tween.tween_property(main_container, "modulate:a", 1.0, 0.4)
