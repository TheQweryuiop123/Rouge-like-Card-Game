extends Card

var energy = 2

func apply_effects(targets: Array[Node], secondary_targets: Array[Node], modifiers: ModifierHandler) -> void:
	var energy_effect := EnergyEffect.new()
	energy_effect.amount = energy
	energy_effect.execute(targets)

func upgrade_card(upgrade_type: UpgradeType) -> void:
	match upgrade_type:
		UpgradeType.ALPHA:
			pass
		UpgradeType.BETA:
			pass
		UpgradeType.GAMMA:
			pass
		_:
			pass

func get_default_tooltips() -> String:
	return tooltip_text
	
func get_updated_tooltips(_player_modifiers: ModifierHandler, _enemy_modifiers: ModifierHandler) -> String:
	return tooltip_text
