class_name TrueStrengthFormStatus
extends Status

const MUSCLE_STATUS = preload("res://status_effects/muscle.tres")

var stacks_per_turn := 2

func apply_status(_target: Node) -> void:

	var status_effect := StatusEffect.new()
	var muscle := MUSCLE_STATUS.duplicate()
	var player := _target.get_tree().get_nodes_in_group("player")
	var player_access := player[0] as Player
	var _current_true_strength_stacks = player_access.status_handler._get_status("true_strength_form").stacks
	muscle.stacks = stacks_per_turn * _current_true_strength_stacks
	status_effect.status = muscle
	status_effect.execute([_target])
	
	status_applied.emit(self)
