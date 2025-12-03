extends Card

var block = 5
var damage = 5

func apply_effects(targets: Array[Node], secondary_targets: Array[Node]) -> void:
	var damage_effect := DamageEffect.new()
	damage_effect.amount = damage
	damage_effect.sound = sound
	damage_effect.execute(targets)
	var block_effect := BlockEffect.new()
	block_effect.amount = block
	block_effect.execute(secondary_targets)

func upgrade_card(upgrade_type: UpgradeType) -> void:
	match upgrade_type:
		UpgradeType.ALPHA:
			damage = 7
			block = 5
			tooltip_text = "[center]Deal [color=red]7[/color] damage and gain [color=blue] 7[/color] block. [/center]"
			is_upgraded = true
			is_alpha_upgraded = true
		UpgradeType.BETA:
			pass
		UpgradeType.GAMMA:
			pass
		_:
			pass
