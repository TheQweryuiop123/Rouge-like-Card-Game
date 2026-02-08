extends Card

func get_default_tooltips() -> String:
	return tooltip_text % damage
	
func get_updated_tooltips(_player_modifiers: ModifierHandler, _enemy_modifiers: ModifierHandler) -> String:
	var modified_dmg := _player_modifiers.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	
	if _enemy_modifiers:
		modified_dmg = _enemy_modifiers.get_modified_values(modified_dmg,Modifier.Type.DMG_TAKEN)
	
	return tooltip_text % modified_dmg

func apply_effects(targets: Array[Node], secondary_targets: Array[Node], modifiers: ModifierHandler) -> void:
	#print(is_alpha_upgraded)
	var damage_effect := DamageEffect.new()
	damage_effect.amount = modifiers.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	damage_effect.sound = sound
	damage_effect.execute(targets)
	#for target: Enemy in targets:
	#	if target.stats.health + target.stats.block <= _get_damage():
	#		print("killed target")
	#		_on_kill(secondary_targets[0])

func upgrade_card(upgrade_type: UpgradeType) -> void:
	match upgrade_type:
		UpgradeType.ALPHA:
			damage = 8
			tooltip_text = "[center]Deal [color=red] %s [/color] damage.[/center]"
			is_upgraded = true
			is_alpha_upgraded = true
		UpgradeType.BETA:
			pass
		UpgradeType.GAMMA:
			pass
		_:
			pass

func _on_kill(player: Player) -> void:
	#for card : Card in player.stats.deck.cards:
	#	if card.id == self.id:
	#		card.upgrade_card(Card.UpgradeType.ALPHA)
	#self.upgrade_card(Card.UpgradeType.ALPHA)
	#self.tooltip_text = "[center]Deal [color=red] %s [/color] damage.[/center]" %_get_damage()
	pass

func _get_damage() -> int:
	return damage
