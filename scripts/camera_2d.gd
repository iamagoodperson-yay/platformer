extends Camera2D

@onready var player: CharacterBody2D = $"../Player"

const left = 32.0 * 20
const right = 32.0 * 47
const kp = 30.0
const kd = 15.0
const leading = 200.0

var lead  = 0.0
var direction = 0
var velocity = 0.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("left"):
		direction = -1
		lead = leading
	elif Input.is_action_pressed("right"):
		direction = 1
		lead = leading
	else:
		lead = leading/2
	var error = player.global_position.x - global_position.x + direction * lead
	var acceleration = kp * error - kd * velocity
	
	velocity += acceleration * delta
	global_position.x += velocity * delta
	global_position.x = clamp(global_position.x, left, right)
