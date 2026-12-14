extends Node2D

@onready var door: Area2D = $ItemsContainer/DoorArea2D
@onready var door_sprite: Sprite2D = $ItemsContainer/DoorArea2D/Sprite2D
@onready var door_collision: CollisionShape2D = $ItemsContainer/DoorArea2D/StaticBody2D/CollisionShape2D
@onready var exit_area_2d: Area2D = $ExitArea2D

@onready var canvas_layer: CanvasLayer = $"../../CanvasLayer"
@onready var interact_label: Label = $"../../CanvasLayer/InteractLabel"

var note_proximity := false
var roster_proximity := false
var locker_proximity := false
var door_proximity := false

const OBJ = {
	"source": "res://images/keycard_blue.png",
	"code": "k_302"
}

func _ready() -> void:
	if Event.area_state[1]["unlock"]:
		Event.inventory = OBJ
		_on_unlock(true)
	door.unlock.connect(_on_unlock)
	exit_area_2d.exit.connect(_on_exit)
	Event.timer_timeout.connect(_on_timer_timeout)

func _process(_delta: float) -> void:
	if note_proximity:
		canvas_layer.toggle_interact("Press [E] to open note")
		if Input.is_action_just_pressed("interact"):
			canvas_layer.toggle_popup(true, "Notice","Due to security reasons, the door will be locked tonight.\nUse your employee keycard to unlock.")
	elif roster_proximity:
		canvas_layer.toggle_interact("Press [E] to open employee roster")
		if Input.is_action_just_pressed("interact"):
			canvas_layer.toggle_popup(true, "Employee Roster","[img width=600]res://images/employee_roster.png[/img]", 2.0)
	elif locker_proximity:
		if Event.inventory:
			canvas_layer.toggle_interact("Press [E] to return keycard")
		else:
			canvas_layer.toggle_interact("Press [E] to get keycard")
	elif door_proximity:
		canvas_layer.toggle_interact("Press [E] to swipe keycard")
	else:
		canvas_layer.toggle_interact("")

func on_locker_card_chigau(locker_code: int, keycard_code: int) -> void:
	canvas_layer.toggle_popup(
		false,
		"RETURN ERROR",
		"Keycard does not belong to this locker! (Keycard code: %s)\nReturn it to its rightful place. (Locker %s)" % [locker_code, keycard_code]
	)

func _on_unlock(success: bool) -> void:
	if success:
		Event.area_state[1]["unlock"] = true
		door_sprite.modulate.a = 0.2
		if door_collision:
			door_collision.queue_free()
	else:
		canvas_layer.toggle_popup(false, "SWIPE ERROR","Not your keycard!\nUse your own keycard to unlock.")

func _on_exit() -> void:
	call_deferred("_advance_level")

func _advance_level() -> void:
	interact_label.visible = false
	Event.area_state[1].spawn.x = 678.0
	Event.curr_level += 1

func _on_timer_timeout() -> void:
	queue_free()
