extends Card

func apply_effects(targets: Array[Node], secondary_targets: Array[Node], modifiers: ModifierHandler) -> void:
	var damage_effect := DamageEffect.new()
	damage_effect.amount = modifiers.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	damage_effect.sound = sound
	damage_effect.execute(targets)

func upgrade_card(upgrade_type: UpgradeType) -> void:
	match upgrade_type:
		UpgradeType.ALPHA:
			self.is_alpha_upgraded = true
			self.is_upgraded = true
			damage = 15
		UpgradeType.BETA:
			self.is_beta_upgraded = true
			self.is_upgraded = true
			cost = cost - 1
		UpgradeType.GAMMA:
			pass
		_:
			pass

func get_default_tooltips() -> String:
	return tooltip_text % damage
	
func get_updated_tooltips(_player_modifiers: ModifierHandler, _enemy_modifiers: ModifierHandler) -> String:
	var modified_dmg := _player_modifiers.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	
	if _enemy_modifiers:
		modified_dmg = _enemy_modifiers.get_modified_values(modified_dmg,Modifier.Type.DMG_TAKEN)
	
	return tooltip_text % modified_dmg
