extends Node

@export var offset = Vector2(512, 0)
@export var duration = 8.0

@onready var animatable: AnimatableBody2D = $AnimatableBody2D

func _ready():
	start_tween()

func start_tween():
	var tween = get_tree().create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_loops().set_parallel(false)
	tween.tween_property(animatable, "position", offset, duration / 2)
	tween.tween_property(animatable, "position", Vector2.ZERO, duration / 2)
