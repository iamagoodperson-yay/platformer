extends Node

@export var offset := Vector2(512, 0)
@export var duration := 8.0
@export var immediate_start := true:
	set(value):
		immediate_start = value
		if immediate_start:
			start_tween()

@onready var animatable: AnimatableBody2D = $AnimatableBody2D

func _ready():
	if immediate_start:
		start_tween()

func start_tween():
	var start_pos = animatable.position
	var end_pos = start_pos + Vector2(offset.x, -offset.y)
	
	var tween = get_tree().create_tween().bind_node(self).set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_loops().set_parallel(false)
	tween.tween_property(animatable, "position", end_pos, duration / 2)
	tween.tween_property(animatable, "position", start_pos, duration / 2)
