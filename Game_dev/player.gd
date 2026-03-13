extends CharacterBody3D

const SPEED = 5.0
const SPRINT_MULTIPLIER = 1.8
const JUMP_VELOCITY = 4.5
const GRAVITY = 9.8

var sensitivity = 0.003

var is_rolling := false
var roll_duration := 1.0
var roll_timer := 0.0

var is_attacking := false
var attack_duration := 0.4
var attack_timer := 0.0

var punch_index := 0
var combo_reset_time := 0.8
var combo_timer := 0.0

@onready var spring_arm = $SpringArm3D
@onready var camera = $SpringArm3D/Camera3D
@onready var anim = $AnimationLibrary_Godot_Standard/AnimationPlayer2
@onready var walk_sound = get_node_or_null("WalkSound")
@onready var run_sound = get_node_or_null("RunSound")

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	print(anim)

func _unhandled_input(event):
	if event is InputEventMouseMotion:
		rotate_y(-event.relative.x * sensitivity)
		spring_arm.rotate_x(-event.relative.y * sensitivity)
		spring_arm.rotation.x = clamp(
			spring_arm.rotation.x,
			deg_to_rad(-30),
			deg_to_rad(45)
		)



func _physics_process(_delta):
	var ui = get_tree().root.find_child("DialougeUI", true, false)
	var trans = get_tree().root.find_child("TransitionUI", true, false)
	
	if (ui and ui.is_active) or (trans and trans.visible):
		velocity.x = 0
		velocity.z = 0
		play_anim("Idle")
		move_and_slide()
		return

	if is_rolling:
		roll_timer -= _delta
		velocity.x = -transform.basis.z.x * SPEED * 2
		velocity.z = -transform.basis.z.z * SPEED * 2

		if roll_timer <= 0:
			is_rolling = false

		move_and_slide()
		return

	if is_attacking:
		attack_timer -= _delta
		combo_timer -= _delta
		velocity.x = 0
		velocity.z = 0

		if attack_timer <= 0:
			is_attacking = false

		move_and_slide()
		return

	if combo_timer > 0:
		combo_timer -= _delta
	else:
		punch_index = 0

	if not is_on_floor():
		velocity.y -= GRAVITY * _delta

	var input_dir = Vector3.ZERO
	if Input.is_action_pressed("up"):
		input_dir.z -= 1
	if Input.is_action_pressed("down"):
		input_dir.z += 1
	if Input.is_action_pressed("left"):
		input_dir.x -= 1
	if Input.is_action_pressed("right"):
		input_dir.x += 1

	input_dir = input_dir.normalized()
	var direction = transform.basis * input_dir

	var is_sprinting = Input.is_action_pressed("run")
	var speed = SPEED * (SPRINT_MULTIPLIER if is_sprinting else 1.0)

	velocity.x = direction.x * speed
	velocity.z = direction.z * speed

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		play_anim("Jump")

	if Input.is_action_just_pressed("attack") and is_on_floor() and not is_rolling:
		is_attacking = true
		attack_timer = attack_duration
		combo_timer = combo_reset_time

		if punch_index == 0:
			play_anim("Punch_Jab")
			punch_index = 1
		else:
			play_anim("Punch_Cross")
			punch_index = 0

	if Input.is_action_just_pressed("crawl") and is_on_floor() and not is_rolling and not is_attacking:
		is_rolling = true
		roll_timer = roll_duration
		play_anim("Roll")

	if is_rolling or is_attacking:
		pass
	elif not is_on_floor():
		play_anim("Jump")
	elif input_dir != Vector3.ZERO:
		if is_sprinting:
			play_anim("Sprint")
		else:
			play_anim("Walk_Formal")
	else:
		play_anim("Idle")
	
	handle_sounds(input_dir, is_sprinting)

	move_and_slide()





func handle_sounds(input_dir, is_sprinting):

	if walk_sound == null or run_sound == null:
		if Engine.get_frames_drawn() % 60 == 0:
			print("SOUND ERROR: Cannot find 'WalkSound' or 'RunSound' nodes. Check your scene tree names!")
		return


	var ui = get_tree().root.find_child("DialougeUI", true, false)
	var trans = get_tree().root.find_child("TransitionUI", true, false)
	
	var is_talking = ui and ui.is_active
	var is_transitioning = trans and trans.visible
	
	if is_talking or is_transitioning or not is_on_floor() or input_dir == Vector3.ZERO:
		if walk_sound.playing: walk_sound.stop()
		if run_sound.playing: run_sound.stop()
		return


	if is_sprinting:
		if not run_sound.playing:
			run_sound.play()
		if walk_sound.playing:
			walk_sound.stop()

	else:
		if not walk_sound.playing:
			walk_sound.play()
		if run_sound.playing:
			run_sound.stop()
			

			
			
			
			
func play_anim(anim_name):
	if anim.current_animation != anim_name:
		anim.play(anim_name)
