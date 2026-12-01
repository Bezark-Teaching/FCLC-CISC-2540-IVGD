class_name Enemy
extends CharacterBody2D
## A ground enemy driven by a finite state machine.
##
## This script is the enemy's *body and data*: speed, gravity, the navigation
## agent, and the single move_and_slide() call per frame. What the enemy
## actually *does* lives in the state nodes under $StateMachine.

## Walking speed, in pixels per second.
@export var speed := 150.0

# Gravity from the project settings, so it matches RigidBody nodes.
var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

## The player we are chasing, or null. Set by the Vision area.
var player: Node2D = null

## Seconds left before the enemy may hop again. Set by the Jumping state.
var jump_cooldown := 0.0

@onready var animations: AnimatedSprite2D = $Animations
@onready var navigation: NavigationAgent2D = $Navigation
@onready var state_machine: StateMachine = $StateMachine


func _ready() -> void:
	# Smaller than the defaults, so the enemy hugs the path instead of
	# wandering around every corner.
	navigation.path_desired_distance = 8.0
	navigation.target_desired_distance = 8.0
	state_machine.start(self)


func _physics_process(delta: float) -> void:
	jump_cooldown = maxf(jump_cooldown - delta, 0.0)

	# Gravity belongs to the body, so no single state has to remember it.
	if not is_on_floor():
		velocity.y += gravity * delta

	# The current state picks a velocity; the body moves once, right here.
	state_machine.physics_update(delta)
	move_and_slide()

	# Face the way we are actually moving.
	if velocity.x < -1.0:
		animations.flip_h = true
	elif velocity.x > 1.0:
		animations.flip_h = false


## Unit vector toward the next point on the navigation path (Vector2.ZERO when
## the path has nothing left to walk).
func path_direction() -> Vector2:
	var offset := navigation.get_next_path_position() - global_position
	if offset.length() < 1.0:
		return Vector2.ZERO
	return offset.normalized()


## How far away the player is. INF when there is no player.
func distance_to_player() -> float:
	if not is_instance_valid(player):
		return INF
	return global_position.distance_to(player.global_position)


## Kill the enemy. Call this from a hitbox, a trap, a debug key...
func die() -> void:
	state_machine.transition_to("dying")


func _on_vision_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player = body


func _on_vision_body_exited(body: Node2D) -> void:
	if body.is_in_group("player") and player == body:
		player = null
