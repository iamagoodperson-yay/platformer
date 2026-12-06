extends Node

const lvl_1_scene = preload("res://scenes/level1.tscn")
var lvl_1: Node2D
const lvl_2_scene = preload("res://scenes/level2.tscn")
var lvl_2: Node2D

func _ready() -> void:
	Event.level_change.connect(_on_level_change)
	_on_level_change(Event.curr_level)

func _on_level_change(level: int) -> void:
	match level:
		1:
			lvl_1 = lvl_1_scene.instantiate()
			add_child(lvl_1)
		2:
			remove_child(lvl_1)
			lvl_2 = lvl_2_scene.instantiate()
			add_child(lvl_2)
