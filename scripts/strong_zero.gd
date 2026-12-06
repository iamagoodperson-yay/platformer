extends Area2D

var bob_height := 5.0
var bob_speed := 2.0
var start_y: float

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	start_y = position.y
	
func _process(_delta):
	position.y = start_y + sin(Time.get_ticks_msec() / 1000.0 * bob_speed) * bob_height

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		print("Strong Zero Collected")
		Event.activate_zero_boost()
		queue_free()
