# meta-name: Card Logic
# meta-description: What happens when a card is played.
extends Card

@export var optional_sound: AudioStream


func apply_effects(targets: Array[Node], secondary_targets: Array[Node], modifiers: ModifierHandler) -> void:
	print (" something happened")
	print ("Targets: %s" % targets)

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
