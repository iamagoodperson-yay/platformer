extends Node

signal level_change(level: int)
var curr_level = 1:
	set(value):
		curr_level = value
		level_change.emit(curr_level)

var energy := 0.0
