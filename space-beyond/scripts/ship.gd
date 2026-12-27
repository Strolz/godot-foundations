extends Area2D

# cache ref to parent scene
@onready var space = get_parent()

# define normal movement speed and temporary boost limits
var normal_speed := 800.0
var max_speed := normal_speed
var boost_speed := 2000.0

# initialize velocity and steering responsiveness
var velocity := Vector2(0, 0)
var steering_factor := 3.0

# initialize player health and collected gem count
var health := 100
var gem_count := 0

func _ready() -> void:
	# connect collision detectin and timer signals
	area_entered.connect(_on_area_entered)
	get_node("BoostTimer").timeout.connect(_on_boost_timer_timeout)
	get_node("HealthTimer").timeout.connect(_on_health_timer_timeout)

func _process(delta: float) -> void:
	# construct movement direction from player input
	var direction := Vector2(0, 0)
	direction.x = Input.get_axis("move_left", "move_right")
	direction.y = Input.get_axis("move_up", "move_down")

	# normalize diagonal input to prevent increased movement speed 
	if direction.length() > 1.0:
		direction = direction.normalized()
		
	# rotate the sprite to face the current velocity direction
	if velocity.length() > 0.0:
		get_node("Sprite2D").rotation = velocity.angle()
	
	# activate temporary movement boost 
	if Input.is_action_just_pressed("boost"):
		max_speed = boost_speed
		get_node("BoostTimer").start()

	# calculate target velocity and gradually steer towards it
	var desired_velocity := max_speed * direction
	var steering_vector := desired_velocity - velocity
	velocity += steering_vector * steering_factor * delta
	position += velocity * delta
	
	# wrap player position across viewport boundaries 
	var viewport_size := get_viewport_rect().size
	position.x = wrapf(position.x, 0, viewport_size.x)
	position.y = wrapf(position.y, 0, viewport_size.y)

func _on_area_entered(area_that_entered: Area2D) -> void:
	# identify collected items by group and apply their effects
	if area_that_entered.is_in_group("gem"):
		set_gem_count()
	elif area_that_entered.is_in_group("healing_item"):
		set_health()

func set_gem_count():
	# increment the shared gem count and refresh the UI
	space.gem_count += 1
	space.update_UI()

func set_health():
	# restore player health and refresh the UI
	space.health += 10
	space.update_UI()

func _on_boost_timer_timeout() -> void:
	# restore normal movement speed when boost expires 
	max_speed = normal_speed
	
func _on_health_timer_timeout() -> void:
	# apply periodic health depletion and refresh the UI
	space.health -= 10
	space.update_UI()
