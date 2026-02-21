extends Relic

func activate_relic(owner: RelicUI) -> void:
	var enemies := owner.get_tree().get_nodes_in_group("enemies")
	var damage_effect := DamageEffect.new()
	damage_effect.amount = 3
	damage_effect.reciever_modifier_type = Modifier.Type.NO_MODIFIER # this makes the damage unmodifiable
	damage_effect.execute(enemies)
	
	owner.flash()
