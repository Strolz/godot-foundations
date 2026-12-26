extends Node2D

@export var gem_count := 0
@export var health := 100 

func _ready() -> void:
	get_node("UI/HealthBar").value = health

func update_UI():
	get_node("UI/GemCount").text = "x" + str(gem_count)
	get_node("UI/HealthBar").value = health
	if health <= 0:
		health = 0
