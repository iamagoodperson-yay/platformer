extends CanvasLayer

@onready var progress_bar: ProgressBar = $ProgressBar
@onready var interact_label: Label = $InteractLabel
@onready var area_label: Label = $AreaLabel
@onready var timer_label: Label = $TimerLabel
@onready var popup: Popup = $Popup
@onready var rich_text_label: RichTextLabel = $Popup/RichTextLabel

const WIDTH = 300
const HEIGHT = 200

func _ready() -> void:
	popup.visible = false

func _process(_delta: float) -> void:
	progress_bar.value = Event.energy
	area_label.text = Event.area_name
	timer_label.text = "Train leaves in %d:%02d" % [floori(Event.time_left/60.0), floori(Event.time_left) % 60]

func toggle_popup(toggle: bool, title: String, text: String, scale: float = 1.0) -> void:
	if popup.visible and toggle:
		popup.visible = false
	else:
		popup.size = Vector2(WIDTH * scale, HEIGHT * scale)
		popup.visible = true
		popup.title = title
		rich_text_label.text = text

func toggle_interact(text: String) -> void:
	if text == "":
		interact_label.visible = false
	else:
		interact_label.visible = true
		interact_label.text = text 
