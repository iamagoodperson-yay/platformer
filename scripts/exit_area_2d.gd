extends Area2D

@onready var level_root: Node2D = $".."

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		level_root.exited = true
		queue_free()
