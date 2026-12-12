extends Node

signal level_change(level: int)
var curr_level := 1:
	set(value):
		curr_level = value
		level_change.emit(curr_level)
var area_name: String:
	get:
		match curr_level:
			1:
				return "Office"
			2:
				return "Street"
			_:
				return ""

var camera_top_dict = {
	1: -100.0,
	2: -56.0
}
var camera_top:
	get:
		return camera_top_dict[curr_level]

signal timer_timeout()
var timer: SceneTreeTimer
var time_left: int:
	get:
		return floori(timer.time_left) + 1 if timer else 0

var energy := 0.0
var area_state = {
	1: {
		"spawn": Vector2(356.0,318.0),
		"blue_keycard": false,
	},
	2: {
		"spawn": Vector2(548.0,318.0)
	}
}

func on_game_start() -> void:
	timer = get_tree().create_timer(120.0)
	timer.timeout.connect(_on_timer_timeout)

func _on_timer_timeout() -> void:
	timer_timeout.emit()
