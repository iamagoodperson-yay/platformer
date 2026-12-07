extends Node

signal level_change(level: int)
var curr_level := 1:
	set(value):
		curr_level = value
		level_change.emit(curr_level)

var top_dict = {
	1: 264.0,
	2: -56.0
}
var top:
	get:
		return top_dict[curr_level]

var timer: SceneTreeTimer
var time_left: float:
	get:
		return timer.time_left

var energy := 0.0

func _ready() -> void:
	timer = get_tree().create_timer(200.0)

func _on_timer_timeout() -> void:
	pass
