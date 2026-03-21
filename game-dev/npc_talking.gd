extends Node3D

@onready var anim = $AnimationLibrary_Godot_Standard/AnimationPlayer2


func _ready() -> void:
	pass # Replace with function body.



func _process(delta: float) -> void:
	anim.play("Idle_Talking")


func play_anim(anim_name):
	if anim.current_animation != anim_name:
		anim.play(anim_name)
