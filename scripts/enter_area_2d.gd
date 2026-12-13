extends Area2D

@onready var level_root: Node2D = $".."
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		
		level_root.enter_proximity = true
		sprite.animation = "open"

func _on_body_exited(_body: Node2D) -> void:
	level_root.enter_proximity = false
	sprite.animation = "default"
