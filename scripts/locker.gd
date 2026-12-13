extends Area2D

@onready var level_root: Node2D = $"../../.."
@export var locker_code: int = 000

var player_inside := false
var code: String
var obj: Dictionary

func _ready() -> void:
	code = "k_%s" % str(locker_code)
	obj = {
		"source": "res://images/keycard_blue.png",
		"code": code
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
		if Event.inventory.get("code") == code:
			print("Returned %s" % code)
			Event.inventory = {}
		elif not Event.inventory:
			print("Got keycard %s" % code)
			Event.inventory = obj
		else:
			level_root.on_locker_card_chigau(locker_code, int(Event.inventory.get("code").substr(2)))
