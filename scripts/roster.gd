extends Area2D

@onready var level_root: Node2D = $"../.."

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		level_root.roster_proximity = true

func _on_body_exited(_body: Node2D) -> void:
	level_root.roster_proximity = false
