extends Node2D

## cache node references 
@onready var sparrow: Sprite2D = $Sparrow
@onready var wait_timer: Timer = $WaitTimer
@onready var shadow: Sprite2D = $Sparrow/Shadow

func _ready() -> void:
	# intialize a randomized, one-shot timer to trigger hopping
	wait_timer.wait_time = randf_range(1.0, 3.0)
	wait_timer.one_shot = true
	wait_timer.timeout.connect(_animate_one_hop)
	wait_timer.start()
	
func _animate_one_hop() -> void:
	# define the hop duration and its midpoint
	const HOP_DURAITON := 0.25
	const HALF_HOP_DURATION := HOP_DURAITON / 2.0
	
	# calculate a randomized direction and landing offset
	var random_direction := Vector2(1.0, 0.0).rotated(randf() * 2.0 * PI)
	var land_position := random_direction * randf_range(0.0, 30.0)
	
	# animate horizontal movement during the hop
	var tween := create_tween().set_parallel()
	tween.tween_property(sparrow, "position:x", land_position.x, HOP_DURAITON)
	
	# animate vertical movement using separate ascent and descent easing 
	tween = create_tween()
	tween.set_trans(Tween.TRANS_QUAD)
	tween.set_ease(Tween.EASE_OUT)
	
	const JUMP_HEIGHT := 16.0
	
	tween.tween_property(sparrow, "position:y", land_position.y - JUMP_HEIGHT, HALF_HOP_DURATION)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(sparrow, "position:y", land_position.y, HALF_HOP_DURATION)
	
	# randomize the next delay and restart the timer after landing
	wait_timer.wait_time = randf_range(1.0, 3.0)
	tween.finished.connect(wait_timer.start)
