extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var stamina_timer := Timer.new()

const SPEED = 250.0
const JUMP_VELOCITY = -800.0

var has_energy: bool:
	get:
		return Event.energy > 0
var sprint : bool:
	get:
		return Input.is_action_pressed("sprint")

var facing_left := false
var time_scale := 1.0
var player_moving:= false

func _ready():
	position = Event.area_state[Event.curr_level].spawn
	add_to_group('player')

func _physics_process(delta: float) -> void:
	time_scale = 1.5 if sprint and has_energy else 1.0
	
	var local_delta = delta * time_scale

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * local_delta * time_scale

	# Handle jump.
	if Input.is_action_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY * time_scale

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED * time_scale
		facing_left = direction < 0.0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * time_scale)

	player_moving = velocity != Vector2.ZERO
	sprite_2d.flip_h = facing_left
	move_and_slide()
	position.y = min(position.y, 340.0)

func _process(delta: float) -> void:
	var decay_rate = 20.0 if sprint and player_moving else -8.0
	
	Event.energy -= decay_rate * delta
	Event.energy = clamp(Event.energy, 0.0, 100.0)

func activate_zero_boost() -> void:
	Event.energy = 100
