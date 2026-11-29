extends CharacterBody2D

const SPEED = 30.0

@export var range: float = 50.0

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var playback: AnimationNodeStateMachinePlayback = animation_tree.get("parameters/StateMachine/playback")
@onready var ray_cast_2d: RayCast2D = $RayCast2D

func _ready() -> void:
	animation_tree.active = true

func _physics_process(_delta: float) -> void:
	var player = get_player()
	if not player is Player:
		velocity = Vector2.ZERO
		move_and_slide()
		return
	match playback.get_current_node():
		"Idle":
			velocity = Vector2.ZERO
			if can_see_player():
				playback.travel("Chase")
		"Chase":
			if can_see_player():
				velocity = global_position.direction_to(player.global_position) * SPEED
				if velocity.x != 0:
					sprite_2d.scale.x = abs(sprite_2d.scale.x) * sign(velocity.x)
			else:
				velocity = Vector2.ZERO
				playback.travel("Idle")
			move_and_slide()

func get_player() -> Player:
	return get_tree().get_first_node_in_group("player") as Player

func is_player_in_range() -> bool:
	var player = get_player()
	if player == null:
		return false
	return global_position.distance_to(player.global_position) < range

func can_see_player() -> bool:
	if not is_player_in_range():
		return false
	var player = get_player()
	if player == null:
		return false
	ray_cast_2d.target_position = ray_cast_2d.to_local(player.global_position)
	ray_cast_2d.force_raycast_update()
	return not ray_cast_2d.is_colliding()
