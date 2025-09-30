extends Node

@export var astroid_scene: PackedScene
var score: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	new_game()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func game_over() -> void:
	$ScoreTimer.stop()
	$MobTimer.stop()
	
func new_game() -> void:
	score = 0
	$Player.start_new($StartPosition.position)
	$StartTimer.start()

func _on_start_timer_timeout() -> void:
	$AstroidTimer.start()
	$ScoreTimer.start()


func _on_score_timer_timeout() -> void:
	score += 0.1


func _on_astroid_timer_timeout() -> void:
	var astroid = astroid_scene.instantiate()
	
	var astroid_spawn_location = $AstroidPath/AstroidSpawn
	astroid_spawn_location.progress_ratio = randf()
	
	astroid.position = astroid_spawn_location.position
	
	var direction = astroid_spawn_location.rotation + PI/2
	
	direction += randf_range(-PI/4, PI/4)
	astroid.rotation = direction
	
	var velocity = Vector2(randf_range(150, 250), 0)
	astroid.linear_velocity = velocity.rotated(direction)
	
	add_child(astroid)
