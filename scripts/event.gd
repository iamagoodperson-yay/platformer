extends Node

signal level_change(level: int)
var curr_level := 0:
	set(value):
		curr_level = value
		level_change.emit(curr_level)
var area_name: String:
	get:
		match curr_level:
			1:
				return "Office"
			2:
				return "Street"
			3:
				return "Station"
			_:
				return ""

var camera_top:
	get:
		match curr_level:
			1: return -184.0
			2: return -56.0
			3: return 0
			_: return 0
var camera_right:
	get:
		match curr_level:
			1: return 32.0 * 24
			2: return 32.0 * 47
			3: return 32.0 * 48
			_: return 32.0 * 20

signal timer_timeout()
var timer: Timer
var time_left: int:
	get:
		return floori(timer.time_left) + 1 if timer else 0

var energy := 0.0
var area_state = {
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

signal inventory_change
var inventory: Dictionary:
	set(value):
		inventory = value
		inventory_change.emit()
# format: { "source":"[img]link_to_img[/img]", "code":"X_XXX" }
var inv_type: String:
	get:
		if inventory:
			match inventory.get("code", "")[0]:
				"k":
					return "Keycard"
				"t":
					return "Ticket"
				_:
					return ""
		else:
			return ""
var inv_code: String:
	get:
		if inventory:
			return inventory.get("code", "").substr(2)
		else:
			return ""
var temp_inventory: Dictionary

var station_names := [
	"Machigawa North",
	"Kita-enoshima",
	"Machigawa Riverbank",
	"Machigawa Central",
	"Yamayama Hill",
	"Machigawa South"
]

func on_game_start() -> void:
	timer = Timer.new()
	timer.wait_time = 180.0
	timer.one_shot = true
	timer.timeout.connect(_on_timer_timeout)
	
	add_child(timer)
	timer.start()

func _on_timer_timeout() -> void:
	timer_timeout.emit()
