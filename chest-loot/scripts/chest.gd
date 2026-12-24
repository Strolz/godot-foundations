extends Area2D

## cache node references
@onready var canvas_group: CanvasGroup = $CanvasGroup
@onready var animation_player: AnimationPlayer = $AnimationPlayer

## define the pool of scenes available to loot
@export var possible_items: Array[PackedScene] = []

func _ready() -> void:
	# connect mouse signals and initialize the outline shader
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)
	canvas_group.material.set_shader_parameter("line_thickness", 3.0)

func _on_mouse_entered() -> void:
	# animate the outline thickness to highlight the chest
	canvas_group.material.set_shader_parameter("line_thickness", 6.0)
	
	var tween := create_tween()
	tween.tween_method(set_outline_thickness, 3.0, 6.0, .08)

func _on_mouse_exited() -> void:
	# restore the outline thickness when the cursor leaves
	canvas_group.material.set_shader_parameter("line_thickness", 3.0)
	
	var tween := create_tween()
	tween.tween_method(set_outline_thickness, 6.0, 3.0, .08)
	
func set_outline_thickness(new_thickness: float) -> void:
	# apply thickness to the outline shader
	canvas_group.material.set_shader_parameter("line_thickness", new_thickness)

func _input_event(viewport: Viewport, event: InputEvent, shape_idx: int) -> void:
	# validate a left mouse-button press before opening the chest
	var event_is_mouse_click: bool = (
		event is InputEventMouseButton and 
		event.button_index == MOUSE_BUTTON_LEFT and
		event.is_pressed()
	)
	
	if event_is_mouse_click:
		open()
		
func open() -> void:
	# play the opening animation and prevent further interaction
	animation_player.play("open")
	input_pickable = false
	
	# skip loot generation when no iteam scenes are configured
	if possible_items.is_empty():
		return
		
	# spawn a randomized number of loot items
	for current_index in range(randi_range(1, 3)):
		_spawn_random_item()

func _spawn_random_item() -> void:
	# instantiate a randomly selected loot scene
	var loot_item: Area2D = possible_items.pick_random().instantiate()
	
	# define the total flight duration and its midpoint
	const FLIGHT_TIME := 0.4
	const HALF_FLIGHT_TIME := FLIGHT_TIME / 2.0
	
	# calculate a randomized landing position around the chest
	var random_angle := randf_range(0.0, 2.0 * PI)
	var random_direction := Vector2(1.0, 0.0).rotated(random_angle)
	var random_distance := randf_range(60.0, 100.0)
	var land_position := random_direction * random_distance
	
	# animate horizontal movement and scale simultaneously
	var tween := create_tween()
	
	tween.set_parallel()
	loot_item.scale = Vector2(0.25, 0.25)
	
	tween.tween_property(loot_item, "scale", Vector2(1.0, 1.0), HALF_FLIGHT_TIME)
	tween.tween_property(loot_item, "position:x", land_position.x, FLIGHT_TIME)
	
	# animate a vertical arc using separate ascent and descent easing
	tween = create_tween()
	var jump_height := randf_range(30.0, 80.0)
	
	tween.set_trans(tween.TRANS_QUAD)
	tween.set_ease(tween.EASE_OUT)
	
	tween.tween_property(loot_item, "position:y", land_position.y - jump_height, HALF_FLIGHT_TIME)
	tween.set_ease(tween.EASE_IN)
	tween.tween_property(loot_item, "position:y", land_position.y, HALF_FLIGHT_TIME)
	
	# add loot item to scene tree
	add_child(loot_item)
