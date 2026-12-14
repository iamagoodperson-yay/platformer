extends Camera2D

@onready var level_root: Node2D = $".."
@onready var player: CharacterBody2D = %Player
@onready var train_body: Node2D = get_node_or_null("../ItemsContainer/Train/AnimatableBody2D")

const KP = 30.0
const KD = 15.0
const LEADING = 200.0
const LEFT = 32.0 * 20
const BOTTOM = 378.0

const CARTESIAN_ZOOM = 300.0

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
	if Event.curr_level == 3 and level_root.on_train:
		zoom.x = move_toward(zoom.x, 2.0, delta * 0.5)
		zoom.y = move_toward(zoom.y, 2.0, delta * 0.5)
		global_position.x = move_toward(global_position.x, train_body.global_position.x, CARTESIAN_ZOOM * delta)
		global_position.y = move_toward(global_position.y, train_body.global_position.y, CARTESIAN_ZOOM * delta)
	else:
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
