extends Node2D

# track gems and health 
var gem_count := 0
var health := 100 

func _ready() -> void:
	# intialize UI health
	get_node("UI/HealthBar").value = health

func update_UI():
	# prevent health from dropping below zero
	if health <= 0:
		health = 0
	
	# update UI health and gem count
	get_node("UI/GemCount").text = "x" + str(gem_count)
	get_node("UI/HealthBar").value = health
	
