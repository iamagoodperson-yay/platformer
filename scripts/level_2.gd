extends Node2D


@onready var canvas_layer: CanvasLayer = $"../../CanvasLayer"
@onready var interact_label: Label = $"../../CanvasLayer/InteractLabel"
@onready var exit_area_2d: Area2D = $ExitArea2D

var note_proximity = false
var exited = false

var collected = {
	"blue": false
}

func _ready() -> void:
	Event.timer_timeout.connect(_on_timer_timeout)
	exit_area_2d.exit.connect(_on_exit)

func _on_exit() -> void:
	interact_label.visible = false
	Event.curr_level += 1

func _on_timer_timeout() -> void:
	queue_free()
