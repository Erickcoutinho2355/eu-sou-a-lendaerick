
extends Node2D

@export var minutes_per_second: float = 5.0

@onready var canvas_modulate: CanvasModulate = $CanvasModulate
@onready var clock_label: Label = $HUD/ClockLabel
@onready var warning_label: Label = $HUD/WarningLabel

var total_minutes: float = 8.0 * 60.0

const DAY_COLOR = Color(1, 1, 1)
const NIGHT_COLOR = Color(0.15, 0.17, 0.35)

func _process(delta: float) -> void:
	total_minutes += delta * minutes_per_second

	var current_minutes = int(total_minutes) % 1440
	var current_hour = current_minutes / 60
	var current_minute = current_minutes % 60

	var day_number = int(total_minutes / 1440) + 1

	clock_label.text = "Dia %d - %02d:%02d" % [
		day_number,
		current_hour,
		current_minute
	]

	update_lighting(current_hour)
	update_warning(current_hour)


func update_lighting(hour: int) -> void:
	var darkness = 0.0

	if hour >= 18 or hour < 6:
		darkness = 1.0
	elif hour >= 17 and hour < 18:
		darkness = 0.5
	elif hour >= 6 and hour < 7:
		darkness = 0.5

	canvas_modulate.color = DAY_COLOR.lerp(
		NIGHT_COLOR,
		darkness
	)


func update_warning(hour: int) -> void:
	warning_label.visible = hour == 17

	if warning_label.visible:
		warning_label.text = "O anoitecer esta chegando!"
