extends Node2D


@onready var canvas_layer: CanvasLayer = $"../CanvasLayer"
@onready var interact_label: Label = $"../CanvasLayer/InteractLabel"

var note_proximity = false
var exited = false

var collected = {
	"blue": false
}

func _ready() -> void:
	exit()

func exit() -> void:
	while not exited:
		await get_tree().physics_frame

	Event.curr_level += 1
