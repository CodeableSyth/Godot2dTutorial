extends Area2D

@export var speed: int = 400
@export var angular_speed: float = PI
var screen_size
var velocity = Vector2.ZERO
var angular_velocity: float = 0
signal hit


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# print(rotation)
	# print(Vector2.RIGHT.rotated(rotation))
	
	var frameVelocity = Vector2.ZERO
	var frameRotation: int = 0 
	
	if Input.is_action_pressed("stop"):
		frameVelocity += -velocity.limit_length()
		frameRotation += -clampf(angular_velocity, -1, 1)
	else:
		if Input.is_action_pressed("move_right"):
			frameVelocity += Vector2.RIGHT.rotated(rotation)
		if Input.is_action_pressed("move_left"):
			frameVelocity += Vector2.LEFT.rotated(rotation)
		if Input.is_action_pressed("move_down"):
			frameVelocity += Vector2.DOWN.rotated(rotation)
		if Input.is_action_pressed("move_up"):
			frameVelocity += Vector2.UP.rotated(rotation)
		if Input.is_action_pressed("rotate_left"):
			frameRotation -= 1
		if Input.is_action_pressed("rotate_right"):
			frameRotation += 1
		
	velocity += frameVelocity.limit_length()
	angular_velocity += frameRotation
		
	position += velocity * speed * delta
	rotation += angular_velocity * angular_speed * delta
	#rotation = fmod(rotation, PI * 2)
	position = position.clamp(Vector2.ZERO, screen_size)


func collision(body: Node2D) -> void:
	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled", true)

func start_new(startPosition):
	angular_velocity = 0
	rotation = 0
	velocity = Vector2.ZERO
	position = startPosition
	show()
	$CollisionShape2D.disabled = false
