extends Node2D

@onready var exit_area_2d: Area2D = $ExitArea2D

@onready var canvas_layer: CanvasLayer = $"../../CanvasLayer"
@onready var interact_label: Label = $"../../CanvasLayer/InteractLabel"

var enter_proximity := false
const on_train = false

func _ready() -> void:
	Event.inventory = {}
	Event.timer_timeout.connect(_on_timer_timeout)
	exit_area_2d.exit.connect(_on_exit)

func _process(_delta: float) -> void:
	if enter_proximity:
		canvas_layer.toggle_interact("Press [E] to go back to Office")
		if Input.is_action_just_pressed("interact"):
			on_enter()
	else:
		canvas_layer.toggle_interact("")

func on_enter() -> void:
	Event.curr_level -= 1


func _on_exit() -> void:
	call_deferred("_advance_level")

func _advance_level() -> void:
	interact_label.visible = false
	Event.curr_level += 1

func _on_timer_timeout() -> void:
	queue_free()
