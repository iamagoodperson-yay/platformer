extends CanvasLayer

@onready var progress_bar: ProgressBar = $ProgressBar
@onready var popup: Popup = $Popup
@onready var rich_text_label: RichTextLabel = $Popup/RichTextLabel

func _process(_delta: float) -> void:
	progress_bar.value = Event.energy

func toggle_popup(toggle: bool, title: String, text: String) -> void:
	if popup.visible and toggle:
		popup.visible = false
	else:
		popup.visible = true
		popup.title = title
		rich_text_label.text = text
