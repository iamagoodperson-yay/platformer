extends Node2D

@onready var door_sprite: Sprite2D = $ItemsContainer/DoorBody2D/Sprite2D
@onready var door_collision: CollisionShape2D = $ItemsContainer/DoorBody2D/CollisionShape2D
@onready var keycard_area_2d: Area2D = $ItemsContainer/KeycardArea2D
@onready var exit_area_2d: Area2D = $ExitArea2D

@onready var canvas_layer: CanvasLayer = $"../../CanvasLayer"
@onready var interact_label: Label = $"../../CanvasLayer/InteractLabel"

var note_proximity = false
var exited = false

var collected = {
	"blue": false
}

func _ready() -> void:
	Event.timer_timeout.connect(_on_timer_timeout)
	keycard_area_2d.collected.connect(_on_collect)
	exit_area_2d.exit.connect(_on_exit)

func _process(_delta: float) -> void:
	if note_proximity:
		interact_label.visible = true
		if Input.is_action_just_pressed("interact"):
			canvas_layer.toggle_popup(true, "Notice","Due to security reasons, the door will be locked tonight.\nUse your employee keycard to unlock.")
	else:
		interact_label.visible = false

func _on_collect(key: String) -> void:
	if key == "blue":
		door_sprite.modulate.a = 0.2
		door_collision.queue_free()

func _on_exit() -> void:
	interact_label.visible = false
	Event.curr_level += 1

func _on_timer_timeout() -> void:
	queue_free()
