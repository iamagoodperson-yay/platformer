extends Camera2D

@onready var player: CharacterBody2D = $"../Player"

const KP = 30.0
const KD = 15.0
const LEADING = 200.0
const LEFT = 32.0 * 20
const BOTTOM = 378.0

var lead := 0.0
var direction := 0
var velocity := Vector2(0.0,0.0)
var top: float
var right: float

func _ready() -> void:
	position = Event.area_state[Event.curr_level].spawn
	top = Event.camera_top
	right = Event.camera_right

func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("left"):
		direction = -1
		lead = LEADING
	elif Input.is_action_pressed("right"):
		direction = 1
		lead = LEADING
	else:
		lead = LEADING/2

	var error = player.global_position - global_position + Vector2(direction * lead, 0.0)
	var acceleration = KP * error - KD * velocity

	velocity += acceleration * delta
	global_position += velocity * delta
	global_position.x = clamp(global_position.x, LEFT, right)
	global_position.y = clamp(global_position.y, top, BOTTOM)
