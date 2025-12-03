class_name CapacityUI
extends HBoxContainer

@export var run_stats: RunStats : set = set_run_stats

@onready var label: Label = $Label


func _ready() -> void:
	label.text = "0"


func set_run_stats(new_value: RunStats) -> void:
	run_stats = new_value
	
	if not run_stats.capacity_changed.is_connected(_update_capacity):
		run_stats.capacity_changed.connect(_update_capacity)
		_update_capacity()

func _update_capacity() -> void:
	label.text = str(run_stats.capacity)
