extends Node2D

#track collected item counts in the main scene
@export var apple_count := 0
@export var key_count := 0
@export var potion_count := 0

# sync inventory labels with the current item counts
func update_UI():
	get_node("UI/Apple/apple_count_label").text = str(apple_count)
	get_node("UI/Key/key_count_label").text = str(key_count)
	get_node("UI/Potion/potion_count_label").text = str(potion_count)
