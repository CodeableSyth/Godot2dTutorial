extends Sprite2D

var speed: int = 400
var angular_speed: float = PI


func _ready():
	var timer = get_node("Timer")
	timer.timeout.connect(_on_timer_timeout)


func _process(delta):
	rotation += angular_speed * delta
	var velocity = Vector2.UP.rotated(rotation) * speed
	position += velocity * delta	

func _on_button_pressed() -> void:
	set_process(not is_processing())

func _on_timer_timeout():
	visible = not visible

	#var velocity = Vector2.ZERO
	#if Input.is_action_pressed("ui_up"):
		#velocity += Vector2.UP * speed
	#if Input.is_action_pressed("ui_down"):
		#velocity += Vector2.DOWN * speed
	#if Input.is_action_pressed("ui_left"):
		#velocity += Vector2.LEFT * speed
	#if Input.is_action_pressed("ui_right"):
		#velocity += Vector2.RIGHT * speed
	#
	#position += velocity * delta
