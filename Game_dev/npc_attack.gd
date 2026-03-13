extends Node3D

@onready var anim = $AnimationLibrary_Godot_Standard/AnimationPlayer2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		anim.play("Sword_Idle")
	

func play_anim(anim_name):
	if anim.current_animation != anim_name:
		anim.play(anim_name)
	
