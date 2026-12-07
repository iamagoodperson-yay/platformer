extends Node2D

@onready var door_sprite: Sprite2D = $ItemsContainer/DoorBody2D/Sprite2D
@onready var door_collision: CollisionShape2D = $ItemsContainer/DoorBody2D/CollisionShape2D

@onready var canvas_layer: CanvasLayer = $"../CanvasLayer"
@onready var interact_label: Label = $"../CanvasLayer/InteractLabel"

var note_proximity = false
var exited = false

var collected = {
	"blue": false
}

func _ready() -> void:
	door()
	exit()
	Event.timer_timeout.connect(_on_timer_timeout)

func _process(_delta: float) -> void:
	if note_proximity:
		interact_label.visible = true
		if Input.is_action_just_pressed("interact"):
			canvas_layer.toggle_popup(true, "Notice","Due to security reasons, the door will be locked tonight.\nUse your employee keycard to unlock.")
	else:
		interact_label.visible = false

func door() -> void:
	while not collected["blue"]:
		await get_tree().physics_frame

	door_sprite.modulate.a = 0.2
	door_collision.disabled = true

func exit() -> void:
	while not exited:
		await get_tree().physics_frame

	interact_label.visible = false
	Event.curr_level += 1

func _on_timer_timeout() -> void:
	queue_free()
