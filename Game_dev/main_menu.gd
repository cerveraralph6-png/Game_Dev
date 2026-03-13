extends Control

# Find the panels we just made
@onready var settings_panel = find_child("SettingsPanel", true, false)
@onready var about_panel = find_child("AboutPanel", true, false)

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	# Setup graphics options
	var graphics_btn = find_child("OptionButton", true, false)
	if graphics_btn:
		graphics_btn.add_item("Low")
		graphics_btn.add_item("Medium")
		graphics_btn.add_item("High")

func _on_button_pressed() -> void:
	print("--- Attempting to start game ---")
	var target_scene = "res://World.tscn" 
	if FileAccess.file_exists(target_scene):
		get_tree().change_scene_to_file(target_scene)
	else:
		print("CRITICAL ERROR: Godot cannot find a file at: ", target_scene)

func _on_button_2_pressed() -> void:
	get_tree().quit()

func _on_button_3_pressed() -> void:
	if settings_panel: settings_panel.show() # Show Settings

func _on_button_4_pressed() -> void:
	if about_panel: about_panel.show() # Show About

# --- NEW SETTINGS LOGIC ---

# Connect this to the HSlider's 'value_changed' signal
func _on_h_slider_value_changed(value: float) -> void:
	var bus_index = AudioServer.get_bus_index("Master")
	# Converts 0-100 to volume decibels
	AudioServer.set_bus_volume_db(bus_index, linear_to_db(value / 100.0))

# Connect this to the OptionButton's 'item_selected' signal
func _on_option_button_item_selected(index: int) -> void:
	if index == 0: # Low
		get_viewport().msaa_3d = Viewport.MSAA_DISABLED
	elif index == 1: # Medium
		get_viewport().msaa_3d = Viewport.MSAA_2X
	elif index == 2: # High
		get_viewport().msaa_3d = Viewport.MSAA_4X

# Connect these to your Back Buttons inside the panels
func _on_settings_back_button_pressed() -> void:
		settings_panel.hide()

func _on_about_back_button_pressed() -> void:
	about_panel.hide()
