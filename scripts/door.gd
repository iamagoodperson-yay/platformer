extends Area2D

@onready var level_root: Node2D = $"../.."
signal unlock(success: bool)

var player_inside := false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player') and Event.inventory:
		player_inside = true
		level_root.door_proximity = true

func _on_body_exited(_body: Node2D) -> void:
	player_inside = false
	level_root.door_proximity = false

func _input(event: InputEvent) -> void:
	if player_inside and event.is_action_pressed("interact"):
		if Event.inventory.get("code","") == "k_302":
			unlock.emit(true)
		else:
			unlock.emit(false)
