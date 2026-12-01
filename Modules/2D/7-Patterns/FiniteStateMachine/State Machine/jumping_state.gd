extends State
## One hop. Steers in the air, then hands control back to Moving on landing.

const JUMP_VELOCITY := -340.0
## How long to wait before the next hop, so it is a hop and not a vibrate.
const HOP_INTERVAL := 0.55


func enter() -> void:
	enemy.velocity.y = JUMP_VELOCITY
	enemy.jump_cooldown = HOP_INTERVAL
	enemy.animations.play("jump")


func physics_update(_delta: float) -> void:
	# Air control: keep heading for the player at walking speed, even if the
	# navigation path is pointing straight up. The dead zone stops it jittering
	# left and right when the player is directly above.
	if is_instance_valid(enemy.player):
		var dx: float = enemy.player.global_position.x - enemy.global_position.x
		enemy.velocity.x = signf(dx) * enemy.speed if absf(dx) > 4.0 else 0.0
	else:
		enemy.velocity.x = 0.0

	# On the way down, show the falling pose.
	if enemy.velocity.y > 0.0:
		enemy.animations.play("fall")

	# velocity.y >= 0 keeps us from re-landing on the frame we take off.
	if enemy.is_on_floor() and enemy.velocity.y >= 0.0:
		state_machine.transition_to("moving")
