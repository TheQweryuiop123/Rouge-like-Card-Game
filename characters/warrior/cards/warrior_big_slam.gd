extends Card

var damage = 10

func apply_effects(targets: Array[Node], secondary_targets: Array[Node]) -> void:
	var damage_effect := DamageEffect.new()
	damage_effect.amount = damage
	damage_effect.sound = sound
	damage_effect.execute(targets)
	print("adds vuln once that works")

func upgrade_card(upgrade_type: UpgradeType) -> void:
	match upgrade_type:
		UpgradeType.ALPHA:
			damage = 12
			tooltip_text = "[center]Deal [color=red]12[/color] damage and apply 2 [color=orange] exposed [/color]. [/center]"
			is_upgraded = true
			is_alpha_upgraded = true
		UpgradeType.BETA:
			pass
		UpgradeType.GAMMA:
			pass
		_:
			pass
