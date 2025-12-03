extends Card

var damage = 6

func apply_effects(targets: Array[Node], secondary_targets: Array[Node]) -> void:
	var damage_effect := DamageEffect.new()
	damage_effect.amount = damage
	damage_effect.sound = sound
	damage_effect.execute(targets)

func upgrade_card(upgrade_type: UpgradeType) -> void:
	match upgrade_type:
		UpgradeType.ALPHA:
			damage = 8
			tooltip_text = "[center]Deal [color=red]8[/color] damage.[/center]"
			is_upgraded = true
			is_alpha_upgraded = true
		UpgradeType.BETA:
			pass
		UpgradeType.GAMMA:
			pass
		_:
			pass
