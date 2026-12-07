extends CanvasLayer

@onready var progress_bar: ProgressBar = $ProgressBar
@onready var timer_label: Label = $TimerLabel
@onready var popup: Popup = $Popup
@onready var rich_text_label: RichTextLabel = $Popup/RichTextLabel

func _ready() -> void:
	popup.visible = false

func _process(_delta: float) -> void:
	progress_bar.value = Event.energy
	timer_label.text = "Time Left: %d:%02d" % [floori(Event.time_left/60.0), floori(Event.time_left) % 60]

func toggle_popup(toggle: bool, title: String, text: String) -> void:
	if popup.visible and toggle:
		popup.visible = false

	else:
		popup.visible = true
		popup.title = title
		rich_text_label.text = text
