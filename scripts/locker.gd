extends Area2D

@onready var level_root: Node2D = $"../.."
@export var locker_code: int = 000

var player_inside := false
var obj: Dictionary

func _ready() -> void:
	obj = {
		"source":"res://images/keycard_blue.png",
		"code":"k_%s" % str(locker_code)
	}
	$Label.text = str(locker_code)
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		player_inside = true
		level_root.locker_proximity = true

func _on_body_exited(_body: Node2D) -> void:
	player_inside = false
	level_root.locker_proximity = false

func _input(event: InputEvent) -> void:
	if player_inside and event.is_action_pressed("interact"):
		if Event.inventory == obj:
			Event.inventory = {}
		else:
			print("Got keycard %s" % str(locker_code))
			Event.inventory = obj
