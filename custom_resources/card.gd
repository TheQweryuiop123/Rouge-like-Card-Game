class_name Card
extends Resource

enum Type {ATTACK, SKILL, POWER}
enum Rarity {COMMON, UNCOMMON, RARE}
enum Target {SELF, SINGLE_ENEMY, ALL_ENEMIES, EVERYONE, SELF_AND_ENEMY}
enum UpgradeType {ALPHA, BETA, GAMMA}

const RARITY_COLOURS := {
	Card.Rarity.COMMON: Color.GRAY,
	Card.Rarity.UNCOMMON: Color.CORNFLOWER_BLUE,
	Card.Rarity.RARE: Color.GOLD,
}
#TODO Add rarity Shapes too for visial clarity

@export_group("Card Attributes")
@export var id: String
@export var type: Type
@export var target: Target
@export var cost : int
@export var capacity : int
@export var rarity: Rarity
@export var xcost : bool
@export var exhausts : bool = false
@export var damage : int
@export var block : int

@export_group("Upgrades")
@export var has_alpha_upgrade : bool
@export var has_beta_upgrade : bool
@export var has_gamma_upgrade : bool
@export var is_upgraded : bool
@export_multiline var alpha_tooltip_text: String
@export_multiline var beta_tooltip_text: String
@export_multiline var gamma_tooltip_text: String
@export var is_alpha_upgraded: bool
@export var is_beta_upgraded: bool
@export var is_gamma_upgraded: bool

@export_group("Card Visuals")
@export var icon: Texture
@export_multiline var tooltip_text: String
@export var sound: AudioStream

@export_group("Shop")
@export var price: int = 100


func is_single_targeted() -> bool:
	return target == Target.SINGLE_ENEMY or target == Target.SELF_AND_ENEMY

func is_xcost() -> bool:
	return xcost == true


func _get_targets(targets: Array[Node]) -> Array[Node]:
	if not targets:
		return []
	var tree := targets[0].get_tree()
	
	
	match target:
		Target.SELF:
			return tree.get_nodes_in_group("player")
		Target.ALL_ENEMIES:
			return tree.get_nodes_in_group("enemies")
		Target.EVERYONE:
			return tree.get_nodes_in_group("player") + tree.get_nodes_in_group("enemies")
		_:
			return []


func play(targets: Array[Node], char_stats: CharacterStats, modifiers: ModifierHandler) -> void:
	Events.card_played.emit(self)
	char_stats.mana -= cost
	if is_xcost():
		while char_stats.mana > 0:
			if is_single_targeted():
				match target:
					Target.SINGLE_ENEMY:
						apply_effects(targets, targets[0].get_tree().get_nodes_in_group("player"), modifiers)
						char_stats.mana -= cost
					Target.SELF_AND_ENEMY:
						apply_effects(targets, targets[0].get_tree().get_nodes_in_group("player"), modifiers)
						char_stats.mana -= cost
					_:
						return
			else:
				apply_effects(_get_targets(targets), targets[0].get_tree().get_nodes_in_group("player"), modifiers)
				char_stats.mana -= cost
				
	if is_xcost() and is_alpha_upgraded == true:
		if is_single_targeted():
			match target:
				Target.SINGLE_ENEMY:
					apply_effects(targets, targets[0].get_tree().get_nodes_in_group("player"), modifiers)
				Target.SELF_AND_ENEMY:
					apply_effects(targets, targets[0].get_tree().get_nodes_in_group("player"), modifiers)
				_:
					return
		else:
			apply_effects(_get_targets(targets), targets[0].get_tree().get_nodes_in_group("player"), modifiers)
		
	if is_single_targeted():
		match target:
			Target.SINGLE_ENEMY:
				apply_effects(targets, targets[0].get_tree().get_nodes_in_group("player"), modifiers)
			Target.SELF_AND_ENEMY:
				apply_effects(targets, targets[0].get_tree().get_nodes_in_group("player"), modifiers)
			_:
				return
	else:
		apply_effects(_get_targets(targets), targets[0].get_tree().get_nodes_in_group("player"), modifiers)


func apply_effects(_targets: Array[Node], _secondtargets: Array[Node], modifiers: ModifierHandler) -> void:
	pass

func upgrade_card(upgrade_type: UpgradeType) -> void:
	pass

func get_default_tooltips() -> String:
	return tooltip_text
	
func get_updated_tooltips(_player_modifiers: ModifierHandler, _enemy_modifiers: ModifierHandler) -> String:
	return tooltip_text

func _on_drawn() -> void:
	pass
