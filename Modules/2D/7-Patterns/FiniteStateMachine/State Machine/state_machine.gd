class_name StateMachine
extends Node
## A tiny finite state machine: every child node that is a State is a state.
##
## One of them is current at a time, and only the current one gets the per-frame
## update, so the enemy can never be running and dying at the same time.

## Which state to start in. Defaults to the first child state if left empty.
@export var initial_state: State

## The state that is running right now.
var current_state: State

var _states: Dictionary[String, State] = {}


## Called once by the enemy body. Hands itself to every state and starts one.
func start(host: Enemy) -> void:
	# Collect the child nodes instead of hard-coding every state name.
	for child in get_children():
		if child is State:
			child.state_machine = self
			child.enemy = host
			_states[child.name.to_lower()] = child

	current_state = initial_state if initial_state else _states.values()[0]
	current_state.enter()


## Switch states by (case-insensitive) node name: "idle", "moving", "dying"...
func transition_to(state_name: String) -> void:
	var key := state_name.to_lower()
	if not _states.has(key):
		push_error("StateMachine: no state named '%s'" % state_name)
		return

	current_state.exit()
	current_state = _states[key]
	current_state.enter()


func physics_update(delta: float) -> void:
	current_state.physics_update(delta)
