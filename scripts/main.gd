extends Node

@onready var level_container: Node2D = $LevelContainer
@onready var start_screen: CanvasLayer = $StartScreen
@onready var canvas_layer: CanvasLayer = $CanvasLayer

const office_scene = preload("res://scenes/office.tscn")
const street_scene = preload("res://scenes/street.tscn")
const station_scene = preload("res://scenes/station.tscn")
var lvl_node: Node2D

var reset = false

func _ready() -> void:
	canvas_layer.visible = false

	Event.level_change.connect(_on_level_change)
	Event.timer_timeout.connect(_on_timer_timeout)

func remove_level_nodes() -> void:
	for child in level_container.get_children():
		child.queue_free()

func _on_level_change(level: int) -> void:
	if reset:
		reset = false
		return
	match level:
		1:
			remove_level_nodes()
			lvl_node = office_scene.instantiate()
			level_container.add_child(lvl_node)
		2:
			remove_level_nodes()
			lvl_node = street_scene.instantiate()
			level_container.add_child(lvl_node)
		3:
			remove_level_nodes()
			lvl_node = station_scene.instantiate()
			level_container.add_child(lvl_node)
		4:
			game_done()  

func _on_button_pressed() -> void:
	Event.curr_level = 1
	Event.energy = 0.0
	Event.inventory = {}
	start_screen.visible = false
	canvas_layer.visible = true
	_on_level_change(Event.curr_level)
	Event.on_game_start()

func reset_helper() -> void:
	remove_level_nodes()
	reset = true
	Event.curr_level = 1
	start_screen.visible = true
	canvas_layer.visible = false
	Event.area_state = {
		1: {
			"spawn": Vector2(356.0,318.0),
			"unlock": false
		},
		2: { "spawn": Vector2(548.0,318.0) },
		3: {
			"spawn": Vector2(1034.0,318.0),
			"unlock": false
		}
	}

func _on_timer_timeout() -> void:
	reset_helper()
	canvas_layer.toggle_popup(false,"FAILED", "You missed the last train, and now you can't get home\nVery sad.")

func game_done() -> void:
	reset_helper()
	if Event.inventory.get("code","") == "t_106":
		canvas_layer.toggle_popup(false,"SUCCEED", "You caught the last train!\n You get off at your station, and go home to collapse into bed.\nVery happy.\n\n Thanks for playing!")
	else:
		canvas_layer.toggle_popup(false,"SUCCEED?", "You caught the last train...\nBut when you got to your station, the station staff told you that you bought the ticket to the [b]wrong station[/b].\nNow you are stuck with a fine of ¥10,000.\nVery sad.")
