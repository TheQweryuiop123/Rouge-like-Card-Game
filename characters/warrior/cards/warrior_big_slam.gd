extends Card

func apply_effects(targets: Array[Node], secondary_targets: Array[Node]) -> void:
	var damage_effect := DamageEffect.new()
	damage_effect.amount = 10
	damage_effect.sound = sound
	damage_effect.execute(targets)
	print("adds vuln once that works")
