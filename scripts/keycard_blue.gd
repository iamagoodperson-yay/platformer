extends Area2D

@onready var level_root: Node2D = $"../.."

const BOB_HEIGHT = 5.0
var BOB_SPEED = 2.0
var start_y: float

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	start_y = position.y
	
func _process(_delta):
	var time = Time.get_ticks_msec() / 1000.0
	position.y = start_y + sin(time * BOB_SPEED) * BOB_HEIGHT

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		print("Keycard Collected")
		level_root.collected["blue"] = true
		queue_free()
