class_name SpikyStatus
extends Status

var member_var := 3

func get_tooltip() -> String:
	return tooltip % stacks

func apply_status(_target: Node) -> void:
	status_applied.emit(self)
