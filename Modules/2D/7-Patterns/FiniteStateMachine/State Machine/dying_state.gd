extends State
## Dead: stop, go red, fade out, then leave the scene.

## How long the death takes, in seconds.
@export var duration := 0.8

var _timer := 0.0


func enter() -> void:
	_timer = 0.0
	enemy.velocity = Vector2.ZERO
	# A corpse should not be walked through, and should not see anything.
	enemy.set_deferred("collision_layer", 0)
	enemy.get_node("Vision").set_deferred("monitoring", false)
	enemy.animations.play("hit")
	enemy.animations.modulate = Color(1.0, 0.45, 0.45)


func physics_update(delta: float) -> void:
	enemy.velocity.x = 0.0

	_timer += delta
	enemy.modulate.a = clampf(1.0 - _timer / duration, 0.0, 1.0)
	if _timer >= duration:
		enemy.queue_free()
