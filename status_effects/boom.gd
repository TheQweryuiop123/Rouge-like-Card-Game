class_name boom
extends Status

var damage := 10

func get_tooltip() -> String:
	return tooltip % stacks

func apply_status(_target: Node) -> void:
	var damage_effect := DamageEffect.new()
	damage_effect.amount = 10
	damage_effect.reciever_modifier_type = Modifier.Type.NO_MODIFIER
	damage_effect.execute([_target])
	
	status_applied.emit(self)
