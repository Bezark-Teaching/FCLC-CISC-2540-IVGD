extends Node2D
class_name Player

@export var health := 50
@export var title: String

@export var held_item : Item

func gain_health(amount):
	health += amount
	prints(title, "has", health, "health")
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		gain_health(5)
	if Input.is_action_just_pressed("ui_left"):
		pickup()
	if Input.is_action_just_pressed("ui_right"):
		attack()
		
	


func pickup():
	var new_item = ResourceLoader.load("res://Items/Stick.tres")
	held_item = new_item
	
func attack():
	prints('swung',held_item.title)
	held_item.strength -= 1
	ResourceSaver.save(held_item, "res://Saved_Item.tres")
