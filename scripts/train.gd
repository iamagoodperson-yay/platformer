extends Node2D

@onready var level_root: Node2D = $"../.."
@onready var animatable_body_2d: AnimatableBody2D = $AnimatableBody2D
@onready var label: Label = $AnimatableBody2D/Label
@onready var area_2d: Area2D = $Area2D

const ACCELERATION := 5
const MAX_SPEED := 100
var speed := 0.0
var on_train := false

func _ready() -> void:
	area_2d.body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	if on_train:
		speed = minf(speed + ACCELERATION, MAX_SPEED)
		animatable_body_2d.position.x += speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		on_train = true
		level_root.on_train = true
		Event.timer.stop()
		label.queue_free()
		area_2d.queue_free()
