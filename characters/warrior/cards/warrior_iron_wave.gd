extends Card

func get_default_tooltips() -> String:
	return tooltip_text % damage
	#TODO: figure out how to use multiple magic numbers
func get_updated_tooltips(_player_modifiers: ModifierHandler, _enemy_modifiers: ModifierHandler) -> String:
	var modified_dmg := _player_modifiers.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	
	if _enemy_modifiers:
		modified_dmg = _enemy_modifiers.get_modified_values(modified_dmg,Modifier.Type.DMG_TAKEN)
	
	return tooltip_text % modified_dmg

func apply_effects(targets: Array[Node], secondary_targets: Array[Node], modifiers: ModifierHandler) -> void:
	var damage_effect := DamageEffect.new()
	damage_effect.amount = modifiers.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	damage_effect.sound = sound
	damage_effect.execute(targets)
	var block_effect := BlockEffect.new()
	block_effect.amount = block
	block_effect.execute(secondary_targets)

func upgrade_card(upgrade_type: UpgradeType) -> void:
	match upgrade_type:
		UpgradeType.ALPHA:
			damage = 7
			block = 7
			tooltip_text = "[center]Deal [color=red]%s[/color] damage and gain [color=blue] 7[/color] block. [/center]"
			is_upgraded = true
			is_alpha_upgraded = true
		UpgradeType.BETA:
			pass
		UpgradeType.GAMMA:
			pass
		_:
			pass
