
class_name Player
extends CharacterBody2D

const SPEED = 100.0
const ROLL_SPEED = 125.0

@export var stats: Stats

# Existing movement variables
var input_vector: Vector2 = Vector2.ZERO
var last_input_vector: Vector2 = Vector2.DOWN

# Point-and-click movement
var move_target: Vector2 = Vector2.ZERO
var has_move_target: bool = false

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var playback = animation_tree.get("parameters/StateMachine/playback") as AnimationNodeStateMachinePlayback
@onready var hurtbox: Hurtbox = $Hurtbox
@onready var blink_animation_player: AnimationPlayer = $BlinkAnimationPlayer
@onready var hurt_audio_stream_player: AudioStreamPlayer = $HurtAudioStreamPlayer


func _ready() -> void:
	add_to_group("player")
	hurtbox.hurt.connect(take_hit.call_deferred)
	stats.no_health.connect(die)


# Detect mouse clicks and mobile touches
func _unhandled_input(event: InputEvent) -> void:

	# PC: Right-click to move
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			move_to(get_global_mouse_position())

	# Mobile: Tap to move
	elif event is InputEventScreenTouch:
		if event.pressed:
			var world_position = get_viewport().get_canvas_transform().affine_inverse() * event.position
			move_to(world_position)


func move_to(position: Vector2) -> void:
	move_target = position
	has_move_target = true


func _physics_process(delta: float) -> void:
	var state = playback.get_current_node()

	match state:
		"MoveState":
			move_state(delta)
		"AttackState":
			pass
		"RollState":
			roll_state(delta)


func die() -> void:
	hide()
	remove_from_group("player")
	process_mode = Node.PROCESS_MODE_DISABLED


func take_hit(other_hitbox: Hitbox) -> void:
	hurt_audio_stream_player.play()
	stats.health -= other_hitbox.damage
	blink_animation_player.play("blink")


func move_state(delta: float) -> void:

	# Keep keyboard movement as an alternative
	var keyboard_input = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
        "move_down"
	)

	if keyboard_input != Vector2.ZERO:
		input_vector = keyboard_input
		has_move_target = false

	# Point-and-click movement
	elif has_move_target:

		var distance = global_position.distance_to(move_target)

		if distance > 5.0:
			input_vector = global_position.direction_to(move_target)
		else:
			input_vector = Vector2.ZERO
			has_move_target = false

	else:
		input_vector = Vector2.ZERO

	# Update directional animations
	if input_vector != Vector2.ZERO:
		last_input_vector = input_vector.normalized()

		var direction_vector = Vector2(
			input_vector.x,
			-input_vector.y
		)

		update_blend_positions(direction_vector)

	# Attack
	if Input.is_action_just_pressed("attack"):
		playback.travel("AttackState")

	# Roll
	if Input.is_action_just_pressed("roll"):
		playback.travel("RollState")

	velocity = input_vector * SPEED
	move_and_slide()


func roll_state(delta: float) -> void:
	velocity = last_input_vector.normalized() * ROLL_SPEED
	move_and_slide()


func update_blend_positions(direction_vector: Vector2) -> void:
	animation_tree.set(
		"parameters/StateMachine/MoveState/RunState/blend_position",
		direction_vector
	)

	animation_tree.set(
		"parameters/StateMachine/MoveState/StandState/blend_position",
		direction_vector
	)

	animation_tree.set(
		"parameters/StateMachine/AttackState/blend_position",
		direction_vector
	)

	animation_tree.set(
		"parameters/StateMachine/RollState/blend_position",
		direction_vector
	)
