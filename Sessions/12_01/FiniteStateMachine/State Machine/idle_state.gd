extends State
## Standing still until the player walks into the Vision area.

func enter() -> void:
	enemy.animations.play("idle")


func physics_update(_delta: float) -> void:
	# No sliding: the enemy is parked.
	enemy.velocity.x = 0.0

	if is_instance_valid(enemy.player):
		state_machine.transition_to("moving")
