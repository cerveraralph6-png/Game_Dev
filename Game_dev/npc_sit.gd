extends Node3D

@onready var anim = find_child("AnimationPlayer2", true, false)

var player_in_range := false
var player_ref: Node3D = null

func _ready() -> void:

	if anim:
		anim.play("Sitting_Talking")
	else:
		print("ERROR: Could not find AnimationPlayer2 inside NPC_SIT!")
	
	var area = get_node_or_null("Area3D")
	if area:
		if area.body_entered.is_connected(_on_area_3d_body_entered): area.body_entered.disconnect(_on_area_3d_body_entered)
		if area.body_exited.is_connected(_on_area_3d_body_exited): area.body_exited.disconnect(_on_area_3d_body_exited)
		area.body_entered.connect(_on_area_3d_body_entered)
		area.body_exited.connect(_on_area_3d_body_exited)

func _unhandled_input(event):
	if player_in_range and event.is_action_pressed("interact"):
		interact()

func interact():
	var ui = get_tree().root.find_child("DialougeUI", true, false)
	if ui and ui.is_active: return
	if ui: ui.set_prompt(false)

	var collected_all = GameManager.items["swords"] >= 2 and \
						GameManager.items["torches"] >= 3 and \
						GameManager.items["bottles"] >= 15

	var text_to_show = ""
	var is_finishing = false
	
	if GameManager.quest_finished:
		text_to_show = "Thanks again! I feel much better now."
	elif collected_all:
		text_to_show = "Congrats! you found them all,\nnow leave this village and\nfind the other NPC to proceed."
		is_finishing = true 
	elif GameManager.quest_active:
		text_to_show = "You haven't found everything yet! \nI need 2 Swords, 3 Torches, and 15 Bottles."
	else:
		text_to_show = "I'm too tired to move... \nPlease find me\n2 Swords,\n3 Torches,\n15 Bottles. \nI'll wait here.\nPress [E] to start"

	if ui:
		ui.show_dialogue(text_to_show)
		while ui.is_active:
			await get_tree().process_frame
	

	if is_finishing:
		GameManager.quest_finished = true
		

		var tracker = get_tree().root.find_child("QuestTracker", true, false)
		if tracker: tracker.hide()
		

		var transition = get_tree().root.find_child("TransitionUI", true, false)
		if transition:
			await transition.play_transition("Stage 1 Accomplished")
		


	elif not GameManager.quest_active:
		var tracker = get_tree().root.find_child("QuestTracker", true, false)
		if tracker: tracker.show()
		GameManager.start_quest()

	if anim: anim.play("Sitting_Talking")
	if player_in_range and ui: ui.set_prompt(true)

func _on_area_3d_body_entered(body):
	if body.is_in_group("player"):
		player_in_range = true
		player_ref = body
		var ui = get_tree().root.find_child("DialougeUI", true, false)
		if ui: ui.set_prompt(true)

func _on_area_3d_body_exited(body):
	if body.is_in_group("player"):
		player_in_range = false
		var ui = get_tree().root.find_child("DialougeUI", true, false)
		if ui: ui.set_prompt(false)
