extends Card

const FLOPPY_STATUS := preload("res://status_effects/floppy.tres")

var floppy_stacks := 2

func apply_effects(targets: Array[Node], secondary_targets: Array[Node], modifiers: ModifierHandler) -> void:
	var damage_effect := DamageEffect.new()
	damage_effect.amount = modifiers.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	damage_effect.sound = sound
	damage_effect.execute(targets)
	
	var status_effect := StatusEffect.new()
	var floppy := FLOPPY_STATUS.duplicate()
	floppy.duration = floppy_stacks
	status_effect.status = floppy
	status_effect.execute(targets)
	for target: Enemy in targets:
		target.update_intent()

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
	return tooltip_text % damage
	
func get_updated_tooltips(_player_modifiers: ModifierHandler, _enemy_modifiers: ModifierHandler) -> String:
	var modified_dmg := _player_modifiers.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	
	if _enemy_modifiers:
		modified_dmg = _enemy_modifiers.get_modified_values(modified_dmg,Modifier.Type.DMG_TAKEN)
	
	return tooltip_text % modified_dmg
