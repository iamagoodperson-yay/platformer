extends Area2D

@onready var level_root: Node2D = $"../.."

const BOB_HEIGHT = 5.0
const BOB_SPEED = 2.0
var start_y: float

func _ready() -> void:
	add_to_group("keycard_blue")
	body_entered.connect(_on_body_entered)
	start_y = position.y + randf_range(-BOB_HEIGHT, BOB_HEIGHT)

func _process(_delta):
	position.y = start_y + sin(Time.get_ticks_msec() / 1000.0 * BOB_SPEED) * BOB_HEIGHT

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		print("Keycard Collected")
		level_root.collected["blue"] = true
		queue_free()
