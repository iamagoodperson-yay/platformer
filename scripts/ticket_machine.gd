extends Area2D

@onready var level_root: Node2D = $"../.."

var player_inside := false
var num_code := 101
var code: String
var obj: Dictionary

func _ready() -> void:
	code = "t_%s" % str(num_code)
	obj = {
		"source": "res://images/note.png",
		"code": code
	}
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		player_inside = true
		level_root.ticket_proximity = true

func _on_body_exited(_body: Node2D) -> void:
	player_inside = false
	level_root.ticket_proximity = false

func _input(event: InputEvent) -> void:
	if player_inside and event.is_action_pressed("interact"):
		if Event.inventory.get("code") == code:
			print("Returned %s" % code)
			Event.inventory = {}
		else:
			print("Got ticket %s" % code)
			Event.inventory = obj
