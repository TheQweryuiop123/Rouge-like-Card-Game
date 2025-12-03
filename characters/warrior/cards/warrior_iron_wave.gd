extends Card

func apply_effects(targets: Array[Node], secondary_targets: Array[Node]) -> void:
	var damage_effect := DamageEffect.new()
	damage_effect.amount = 5
	damage_effect.sound = sound
	damage_effect.execute(targets)
	var block_effect := BlockEffect.new()
	block_effect.amount = 5
	block_effect.execute(secondary_targets)
