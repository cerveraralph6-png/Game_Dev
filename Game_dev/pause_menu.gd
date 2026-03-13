extends CanvasLayer

func _ready():
	hide() 

func _input(event):

	if event.is_action_pressed("ui_cancel"):
		if get_tree().paused:
			continue_game()
		else:
			pause_game()

func pause_game():
	show()
	get_tree().paused = true 
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

func continue_game():
	hide()
	get_tree().paused = false 
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _on_continue_button_pressed():
	continue_game()

func _on_quit_button_pressed():
	get_tree().quit()
