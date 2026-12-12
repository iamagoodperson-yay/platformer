extends Button

func _ready() -> void:
	if not OS.is_debug_build():
		visible = false

func _on_pressed() -> void:
	Event.curr_level += 1
