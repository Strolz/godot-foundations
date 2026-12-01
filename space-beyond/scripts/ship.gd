extends Area2D

var normal_speed := 800.0
var max_speed := normal_speed
var boost_speed := 2000.0

var velocity := Vector2(0, 0)
var steering_factor := 3.0

var health := 100
var gem_count := 0

func _ready() -> void:
	get_node("UI/HealthBar").value = health
	area_entered.connect(_on_area_entered)
	get_node("BoostTimer").timeout.connect(_on_boost_timer_timeout)
	get_node("HealthTimer").timeout.connect(_on_health_timer_timeout)

func _process(delta: float) -> void:
	var direction := Vector2(0, 0)
	direction.x = Input.get_axis("move_left", "move_right")
	direction.y = Input.get_axis("move_up", "move_down")

	if direction.length() > 1.0:
		direction = direction.normalized()
	if velocity.length() > 0.0:
		get_node("Sprite2D").rotation = velocity.angle()
	if Input.is_action_just_pressed("boost"):
		max_speed = boost_speed
		get_node("BoostTimer").start()

	var desired_velocity := max_speed * direction
	var steering_vector := desired_velocity - velocity
	velocity += steering_vector * steering_factor * delta
	position += velocity * delta
	
	var viewport_size := get_viewport_rect().size
	position.x = wrapf(position.x, 0, viewport_size.x)
	position.y = wrapf(position.y, 0, viewport_size.y)

func _on_area_entered(area_that_entered: Area2D) -> void:
	if area_that_entered.is_in_group("gem"):
		set_gem_count(gem_count + 1)
	elif area_that_entered.is_in_group("healing_item"):
		set_health(health + 10)

func set_gem_count(new_gem_count: int) -> void:
	gem_count = new_gem_count
	get_node("UI/GemCount").text = "x" + str(gem_count)

func set_health(new_health: int) -> void:
	health = new_health
	get_node("UI/HealthBar").value = health
	if health <= 0:
		health = 0

func _on_boost_timer_timeout() -> void:
	max_speed = normal_speed
func _on_health_timer_timeout() -> void:
	set_health(health - 10)
