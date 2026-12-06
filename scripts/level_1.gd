extends Node2D

@onready var door_sprite: Sprite2D = $DoorBody2D/Sprite2D
@onready var door_collision: CollisionShape2D = $DoorBody2D/CollisionShape2D

@onready var canvas_layer: CanvasLayer = $"../CanvasLayer"
@onready var interact_label: Label = $"../CanvasLayer/InteractLabel"


var note_proximity = false
var collected = {
	"blue": false
}

func _ready() -> void:
	door_unlocked()

func _process(_delta: float) -> void:
	if note_proximity:
		interact_label.visible = true
		if Input.is_action_just_pressed("interact"):
			canvas_layer.toggle_popup("Notice","Due to security reasons, the door will be locked.\nUse your employee keycard to unlock.")
	else:
		interact_label.visible = false

func door_unlocked() -> void:
	while not collected["blue"]:
		await get_tree().physics_frame
	
	door_sprite.modulate.a = 0.2
	door_collision.disabled = true
