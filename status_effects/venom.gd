class_name Venom
extends Status

#known issue is that this effect is blockable, this can be fixed by either changing timings
#or by having it directly reduce enemy hp, possibly creating a new unblockable effect
#for the time being though its fine to be blockable as enemy hp is far too low

var member_var := 0

func get_tooltip() -> String:
	return tooltip % duration

func apply_status(_target: Node) -> void:
	print("applied stronk")
	
	var damage_effect := DamageEffect.new()
	damage_effect.amount = duration
	damage_effect.reciever_modifier_type = Modifier.Type.NO_MODIFIER
	damage_effect.execute([_target])
	
	status_applied.emit(self)
