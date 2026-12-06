extends Node


@onready var stamina_timer := Timer.new()

var energy := 0.0
var has_energy: bool:
	get:
		return energy > 0
var player_moving := false
var energy_decay := 0.2 # %/10ms

signal level_change(level: int)

var curr_level = 1:
	set(value):
		curr_level = value
		level_change.emit(curr_level)

func _ready():
	stamina_timer.wait_time = 0.01
	stamina_timer.timeout.connect(_on_stamina_timer_timeout)
	stamina_timer.autostart = false
	add_child(stamina_timer)
	stamina_timer.start()

func _process(_delta: float) -> void:
	energy_decay = 0.2 if player_moving else 0.01

func activate_zero_boost() -> void:
	energy = 100
	stamina_timer.start()

func _on_stamina_timer_timeout() -> void:
	if energy > 0:
		energy -= energy_decay
		stamina_timer.start()
	else:
		stamina_timer.stop()
