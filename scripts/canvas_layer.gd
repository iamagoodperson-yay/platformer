extends CanvasLayer

@onready var progress_bar: ProgressBar = $ProgressBar
@onready var interact_label: Label = $InteractLabel
@onready var area_label: Label = $AreaLabel
@onready var timer_label: Label = $TimerLabel
@onready var enter_label: Label = $EnterLabel
@onready var popup: Popup = $Popup
@onready var popup_label: RichTextLabel = $Popup/RichTextLabel
@onready var inventory: ColorRect = $Inventory
@onready var item_img: RichTextLabel = $Inventory/RichTextLabel

const WIDTH = 300
const HEIGHT = 200
var bg = StyleBoxFlat.new()
var tween: Tween

var animation_state := 0
var animation_timer := 0.0

func _ready() -> void:
	popup.visible = false
	inventory.visible = false
	progress_bar.add_theme_stylebox_override("background", bg)

	Event.level_change.connect(_on_level_change)
	Event.inventory_change.connect(_on_inventory_change)

func _process(delta: float) -> void:
	progress_bar.value = Event.energy
	if Event.energy <= 0.0 and Input.is_action_pressed("sprint"):
		bg.bg_color = Color("f00")
	else:
		bg.bg_color = Color("999")
	area_label.text = Event.area_name
	timer_label.text = "Train leaves in %d:%02d" % [floori(Event.time_left/60.0), floori(Event.time_left) % 60]
	
	animation_timer += delta
	match animation_state:
		1:
			enter_label.modulate.a = minf(animation_timer / 1.0, 1.0)
			if animation_timer >= 1.0:
				animation_timer = 0.0
				animation_state = 2
		2:
			if animation_timer >= 2.0:
				animation_timer = 0.0
				animation_state = 3
		3:
			enter_label.modulate.a = 1.0 - minf(animation_timer / 1.0, 1.0)
			if animation_timer >= 1.0:
				enter_label.visible = false
				animation_state = 0

func toggle_popup(toggleable: bool, title: String, text: String, dimension_scale: float = 1.0) -> void:
	if popup.visible and toggleable:
		popup.visible = false
	else:
		popup.size = Vector2(WIDTH * dimension_scale, HEIGHT * dimension_scale)
		popup.visible = true
		popup.title = title
		popup_label.text = text

func toggle_interact(text: String) -> void:
	if text == "":
		interact_label.visible = false
	else:
		interact_label.visible = true
		interact_label.text = text 

func _on_level_change(_lvl: int) -> void:
	enter_label.text = Event.area_name.capitalize()
	enter_label.modulate.a = 0.0
	enter_label.visible = true

	animation_timer = 0.0
	animation_state = 1

func _on_inventory_change() -> void:
	if Event.inventory == {}:
		inventory.visible = false
	else:
		inventory.visible = true
		item_img.text = "[img width=48]%s[/img]" % Event.inventory["source"]

func _on_inventory_img_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.is_pressed():
			if event.button_index == 1:
				var desc: String
				if Event.inv_type == "Keycard":
					desc = "%s\nCode: %s" % [Event.inv_type, Event.inv_code]
				else:
					var station_name = Event.station_names[int(Event.inv_code.substr(1))-1]
					desc = "%s\nType: Adult\nTo: %s" % [Event.inv_type, station_name]
				toggle_popup(
					false, 
					"Inventory", 
					"[img width=300]%s[/img]\n\n%s" % [Event.inventory["source"], desc],
					1.5
				)
