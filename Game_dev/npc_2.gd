extends Node3D

# --- SETTINGS ---
@export var is_sitting: bool = false
@export var welcome_text: String = "Welcome, to our village! It's a fine night! \nYou are free to roam around and when you see\na man sitting you must talk to him.\nGo!\n\n\n Press [E] to close"
@export var mission_text: String = "I am tired. Go find me 3 red rocks!"
@export var idle_animation: String = "Idle_Torch"
@export var talk_animation: String = "Idle_Talking"
@export var sit_idle_animation: String = "Sitting_Talking"

@onready var anim = $AnimationLibrary_Godot_Standard/AnimationPlayer2
var player_in_range := false
var player_ref: Node3D = null

func _ready() -> void:
	if anim:
		anim.play(sit_idle_animation if is_sitting else idle_animation)
	
	var area = get_node_or_null("Area3D")
	if area:
		if area.body_entered.is_connected(_on_area_3d_body_entered): area.body_entered.disconnect(_on_area_3d_body_entered)
		if area.body_exited.is_connected(_on_area_3d_body_exited): area.body_exited.disconnect(_on_area_3d_body_exited)
		area.body_entered.connect(_on_area_3d_body_entered)
		area.body_exited.connect(_on_area_3d_body_exited)


func _unhandled_input(event):
	if player_in_range and event.is_action_pressed("interact"):
		interact()

func _process(_delta: float) -> void:

	if player_in_range and player_ref and not is_sitting:
		var target_pos = player_ref.global_position
		target_pos.y = global_position.y 
		look_at(target_pos, Vector3.UP)


func interact():
	var ui = get_tree().root.find_child("DialougeUI", true, false)
	
	if ui and ui.is_active:
		return

	if ui: ui.set_prompt(false)
	

	if player_ref:
		player_ref.look_at(global_position, Vector3.UP)

	
	var text_to_show = mission_text if is_sitting else welcome_text
	if anim: anim.play(talk_animation)
	
	if ui:
		ui.show_dialogue(text_to_show)
		

		while ui.is_active:
			await get_tree().process_frame
	

	if anim: 
		anim.play(sit_idle_animation if is_sitting else idle_animation)
	
	if player_in_range and ui:
		ui.set_prompt(true)
		
		
func _on_area_3d_body_entered(body):
	if body.is_in_group("player"):
		player_in_range = true
		player_ref = body
		var ui = get_tree().root.find_child("DialougeUI", true, false)
		if ui: ui.set_prompt(true)

func _on_area_3d_body_exited(body):
	if body.is_in_group("player"):
		player_in_range = false
		player_ref = null
		var ui = get_tree().root.find_child("DialougeUI", true, false)
		if ui: ui.set_prompt(false)
