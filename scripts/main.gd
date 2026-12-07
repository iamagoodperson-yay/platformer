extends Node

@onready var color_rect: ColorRect = $ColorRect
@onready var center_container: CenterContainer = $CenterContainer
@onready var canvas_layer: CanvasLayer = $CanvasLayer

const lvl_1_scene = preload("res://scenes/level1.tscn")
const lvl_2_scene = preload("res://scenes/level2.tscn")
var lvl_node: Node2D

func _ready() -> void:
	canvas_layer.visible = false

	Event.level_change.connect(_on_level_change)
	Event.timer_timeout.connect(_on_timer_timeout)

func _on_level_change(level: int) -> void:
	match level:
		1:
			lvl_node = lvl_1_scene.instantiate()
			add_child(lvl_node)
		2:
			remove_child(lvl_node)
			lvl_node = lvl_2_scene.instantiate()
			add_child(lvl_node)
		3:
			game_done()

func _on_button_pressed() -> void:
	color_rect.visible = false
	center_container.visible = false
	canvas_layer.visible = true
	_on_level_change(Event.curr_level)
	Event.on_game_start()

func _on_timer_timeout() -> void:
	Event.curr_level = 1
	remove_child(lvl_node)
	color_rect.visible = true
	canvas_layer.toggle_popup(false,"FAILED", "You missed the last train, and now you can't get home\nVery sad.")
	center_container.visible = true
	canvas_layer.visible = false

func game_done() -> void:
	Event.curr_level = 1
	remove_child(lvl_node)
	color_rect.visible = true
	canvas_layer.toggle_popup(false,"SUCCEED", "You catched the last train!\nVery happy.\n\n Thanks for playing!")
	center_container.visible = true
	canvas_layer.visible = false
