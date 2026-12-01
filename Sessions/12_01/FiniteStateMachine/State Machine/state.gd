class_name State
extends Node
## Base class for one behaviour of the enemy.
##
## A state is a plain node under $StateMachine. It is handed the machine and the
## enemy body, and overrides only the hooks it needs. The body does the moving,
## so a state just has to pick a velocity.

## The machine that owns this state. Set by StateMachine.start().
var state_machine: StateMachine

## The body this state drives. Set by StateMachine.start().
var enemy: Enemy


## Runs once, when this state becomes the current one.
func enter() -> void:
	pass


## Runs once, when this state stops being the current one (clean-up goes here).
func exit() -> void:
	pass


## Runs every physics frame, before the body moves. Set enemy.velocity here.
func physics_update(_delta: float) -> void:
	pass
