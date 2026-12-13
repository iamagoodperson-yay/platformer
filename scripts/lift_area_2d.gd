extends Area2D

@onready var platform_body_2d: Node2D = $"../PlatformBody2D"

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		platform_body_2d.immediate_start = true
		queue_free()
