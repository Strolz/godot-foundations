extends Node2D

# preload collectible items
var item_scenes := [
	preload("res://scenes/gem.tscn"),
	preload("res://scenes/health_pack.tscn")
]

# track rendered items in the UI
var rendered_items := []

func _ready() -> void:
	# connect timer on scene load
	get_node("Timer").timeout.connect(_on_timer_timeout)

func _on_timer_timeout() -> void:
	# select random item and instantiate
	var random_item_scene: PackedScene = item_scenes.pick_random()
	var item_instance := random_item_scene.instantiate()
	
	# prevent rendering random items once there are 7 in the UI 
	if rendered_items.size() < 7:
		add_child(item_instance)
		rendered_items.push_back(item_instance)
	
	# update tracking when an item exits the scene tree
	item_instance.tree_exited.connect(_on_item_removed)
	
	# randomize item placement within the viewport 
	var viewport_size := get_viewport_rect().size
	
	var random_position := Vector2(0, 0)
	random_position.x = randf_range(0.0, viewport_size.x)
	random_position.y = randf_range(0.0, viewport_size.y)
	
	item_instance.position = random_position
	
func _on_item_removed() -> void:
	rendered_items.pop_front()
