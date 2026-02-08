extends Card

func get_default_tooltips() -> String:
	return tooltip_text % block
	
func get_updated_tooltips(_player_modifiers: ModifierHandler, _enemy_modifiers: ModifierHandler) -> String:
	return tooltip_text % block

func apply_effects(targets: Array[Node], secondary_targets: Array[Node], modifiers: ModifierHandler) -> void:
	var block_effect := BlockEffect.new()
	block_effect.amount = block
	block_effect.sound = sound
	block_effect.execute(targets)

func upgrade_card(upgrade_type: UpgradeType) -> void:
	match upgrade_type:
		UpgradeType.ALPHA:
			block = 8
			tooltip_text = "[center]Gain [color=blue]8[/color] block.[/center]"
			is_upgraded = true
			is_alpha_upgraded = true
		UpgradeType.BETA:
			pass
		UpgradeType.GAMMA:
			pass
		_:
			pass
