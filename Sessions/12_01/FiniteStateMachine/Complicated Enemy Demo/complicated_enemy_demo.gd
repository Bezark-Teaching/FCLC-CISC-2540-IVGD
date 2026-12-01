extends Node2D
## Debug helper for showing off the enemy's state machine.
## Press K to kill the enemy and watch the Dying state run.


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_K:
		var enemy := get_node_or_null("Complex Enemy") as Enemy
		if enemy:
			enemy.die()
