extends State
## Chase: walk the navigation path to the player at a constant speed.

## Close enough to swing.
const ATTACK_RANGE := 26.0
## If the next path point is this far above us, hop instead of walking.
const JUMP_ANGLE := -0.6


func enter() -> void:
	enemy.animations.play("run")


func physics_update(_delta: float) -> void:
	if not is_instance_valid(enemy.player):
		state_machine.transition_to("idle")
		return

	enemy.navigation.target_position = enemy.player.global_position
	var direction: Vector2 = enemy.path_direction()

	if enemy.is_on_floor() and enemy.distance_to_player() <= ATTACK_RANGE:
		state_machine.transition_to("attacking")
		return

	# The path climbs steeply (the player is up a ledge): hop instead of
	# grinding into the wall. The cooldown stops it hopping every single frame.
	if enemy.is_on_floor() and enemy.jump_cooldown <= 0.0 and direction.y < JUMP_ANGLE:
		state_machine.transition_to("jumping")
		return

	# Constant speed: take the *direction*, then scale it. Using the raw offset
	# here makes the speed shrink with the distance left, so the enemy creeps
	# to a halt just before it arrives.
	enemy.velocity.x = direction.x * enemy.speed

	# Leave height to the floor. move_and_slide() already slides a horizontal
	# velocity up and down a slope; adding our own upward push only lifts the
	# enemy off the floor and makes it stutter on the ramp.
	if enemy.is_on_floor():
		enemy.velocity.y = 0.0
