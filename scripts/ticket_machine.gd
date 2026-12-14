extends Area2D

@onready var level_root: Node2D = $"../.."
@onready var buy_ticket_popup: Popup = $BuyTicketPopup
@onready var v_box_container: VBoxContainer = $BuyTicketPopup/VBoxContainer/VBoxContainer


var player_inside := false
var code: String
var obj: Dictionary:
	get:
		return {
			"source": "res://images/note.png",
			"code": code
		}

func _ready() -> void:
	buy_ticket_popup.visible = false
	code = "t_XXX"
	
	for i in range(len(Event.station_names)):
		var station = Event.station_names[i]
		i += 1
		var container := HBoxContainer.new()

		var button := Button.new()
		button.text = "Buy"
		button.set_meta("station_code", i)
		button.pressed.connect(_on_unlock_pressed.bind(i))
		container.add_child(button)
		
		var label := Label.new()
		label.text = "to (%s) %s" % [str(i).lpad(2, "0"), station]
		container.add_child(label)

		v_box_container.add_child(container)

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group('player'):
		player_inside = true
		level_root.ticket_proximity = true

func _on_body_exited(_body: Node2D) -> void:
	player_inside = false
	level_root.ticket_proximity = false

func _input(event: InputEvent) -> void:
	if player_inside and event.is_action_pressed("interact"):
		if Event.inventory.get("code","").substr(0,1) == "t":
			print("Returned %s" % code)
			Event.inventory = {}
		else:
			buy_ticket_popup.visible = true

func _on_unlock_pressed(station_code: int) -> void:
	code = "t_1%s" % str(station_code).lpad(2, "0")
	buy_ticket_popup.visible = false
	print("Got ticket %s" % code)
	Event.inventory = obj
