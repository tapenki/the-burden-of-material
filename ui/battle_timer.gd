extends Label

var time = 0.0

func _on_game_battle_initiated() -> void:
	#visible = true
	time = 0.0

func _on_game_tick(_tick) -> void:
	time += 1.0 ## prevent floating point jank by assuming every tick is 0.05 seconds
	var miliseconds = int(time * 5) % 100
	var miliseconds_string = str(miliseconds)
	if miliseconds < 10:
		miliseconds_string = "0" + miliseconds_string
	var seconds = int(time / 20) % 60
	var seconds_string = str(seconds)
	if seconds < 10:
		seconds_string = "0" + seconds_string
	var minutes = int(time / 1200)
	var minutes_string = str(minutes)
	if minutes < 10:
		minutes_string = "0" + minutes_string
	text = minutes_string + ":" + seconds_string + ":" + miliseconds_string
