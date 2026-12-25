# Script for pickable items. I chose not to use inheritance here, just composition: an item is any Area2D scene with a child sprite and this script attached. See gem.tscn and health_pack.tscn.
extends Area2D

## cache node references 
@onready var chest = get_parent()
@onready var dungeon = chest.get_parent()

# define the supported collectible item types 
enum itemType {
	APPLE,
	KEY,
	POTION
}

# expose the collectible tyoe for inspector configuration
@export var item_type: itemType

func _ready() -> void:
	# start floating animation
	play_floating_animation()


func play_floating_animation() -> void:
	# configure continuously looping tween
	var tween := create_tween()
	tween.set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	
	# animate the sprite between opposite vertical offsets
	var sprite_2d := get_node("Sprite2D")
	var target_position := Vector2(0.0, 4.0)
	var duration = randf_range(0.8, 1.2)
	sprite_2d.position = -1.0 * target_position
	tween.tween_property(sprite_2d, "position", target_position, duration)
	tween.tween_property(sprite_2d, "position",  -1.0 * target_position, duration)

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	# validate a left mouse-button press before collecting item
	var event_is_mouse_click: bool = (
		event is InputEventMouseButton 
		and event.button_index == MOUSE_BUTTON_LEFT 
		and event.is_pressed()
	)
	
	if event_is_mouse_click:
		collect()

func collect():
	# update matching inventory count and refresh the UI
	match item_type:
		itemType.APPLE:
			dungeon.apple_count += 1
			dungeon.update_UI()
			queue_free()
		itemType.KEY:
			dungeon.key_count += 1
			dungeon.update_UI()
			queue_free()
		itemType.POTION:
			dungeon.potion_count += 1
			dungeon.update_UI()
			queue_free()
