extends Node2D

@onready var door_sprite: Sprite2D = $ItemsContainer/DoorBody2D/Sprite2D
@onready var door_collision: CollisionShape2D = $ItemsContainer/DoorBody2D/CollisionShape2D

var collected = {
	"blue": false
}

func _ready() -> void:
	door_unlocked()

func door_unlocked() -> void:
	while not collected["blue"]:
		await get_tree().physics_frame
	
	door_sprite.modulate.a = 0.2
	door_collision.disabled = true
