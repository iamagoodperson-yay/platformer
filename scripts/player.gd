extends CharacterBody2D


const SPEED = 250.0
const JUMP_VELOCITY = -800.0

var time_scale := 1.0

func _ready():
	add_to_group('player')

func _physics_process(delta: float) -> void:
	time_scale = 1.5 if Event.has_energy else 1.0
	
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
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * time_scale)
	
	Event.player_moving = velocity != Vector2(0,0)
	move_and_slide()
