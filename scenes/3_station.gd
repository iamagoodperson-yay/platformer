extends Node2D

@onready var gate: Area2D = $ItemsContainer/GateArea2D
@onready var gate_collision: CollisionShape2D = $ItemsContainer/GateArea2D/StaticBody2D/CollisionShape2D
@onready var gate_lock: ColorRect = $ItemsContainer/GateArea2D/ColorRect
@onready var exit_area_2d: Area2D = $ExitArea2D

@onready var canvas_layer: CanvasLayer = $"../../CanvasLayer"
@onready var interact_label: Label = $"../../CanvasLayer/InteractLabel"

var enter_proximity := false
var ticket_proximity := false
var gate_proximity := false
var on_train := false:
	set(value):
		on_train = value
		if on_train:
			_on_on_train()

func _ready() -> void:
	if Event.temp_inventory:
		Event.inventory = Event.temp_inventory
	if Event.area_state[3]["unlock"]:
		_on_unlock()
	gate.unlock.connect(_on_unlock)
	exit_area_2d.exit.connect(_on_exit)
	Event.timer_timeout.connect(_on_timer_timeout)

func _process(_delta: float) -> void:
	if enter_proximity:
		canvas_layer.toggle_interact("Press [E] to go back to Street")
		if Input.is_action_just_pressed("interact"):
			on_enter()
	elif ticket_proximity:
		if Event.inventory:
			canvas_layer.toggle_interact("Press [E] to refund ticket")
		else:
			canvas_layer.toggle_interact("Press [E] to buy ticket")
	elif gate_proximity:
		canvas_layer.toggle_interact("Press [E] to use ticket")
	else:
		canvas_layer.toggle_interact("")

func on_enter() -> void:
	Event.temp_inventory = Event.inventory
	Event.curr_level -= 1

func _on_unlock() -> void:
	Event.area_state[3]["unlock"] = true
	gate_lock.modulate.a = 0.2
	if gate_collision:
		gate_collision.queue_free()

func _on_on_train() -> void:
	canvas_layer.visible = false

func _on_exit() -> void:
	call_deferred("_advance_level")

func _advance_level() -> void:
	interact_label.visible = false
	Event.curr_level += 1

func _on_timer_timeout() -> void:
	queue_free()
