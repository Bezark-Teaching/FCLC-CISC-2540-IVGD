extends State
## Swing at the player: stand still, play the hit animation, then chase again.

## How long the swing takes (seconds). Should roughly match the animation.
@export var duration := 0.45

var _timer := 0.0


func enter() -> void:
	_timer = 0.0
	enemy.velocity = Vector2.ZERO
	enemy.animations.play("hit")
	# TODO: switch on an attack hitbox here, and off again in exit().


func physics_update(delta: float) -> void:
	# Stand your ground for the whole swing.
	enemy.velocity.x = 0.0

	_timer += delta
	if _timer < duration:
		return

	if is_instance_valid(enemy.player):
		state_machine.transition_to("moving")
	else:
		state_machine.transition_to("idle")
