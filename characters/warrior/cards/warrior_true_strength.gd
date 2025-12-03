extends Card


func apply_effects(targets: Array[Node], secondary_targets: Array[Node]) -> void:
	print ("Do a cool effect to us")

func upgrade_card(upgrade_type: UpgradeType) -> void:
	match upgrade_type:
		UpgradeType.ALPHA:
			#tooltip_text = "[center]Deal [color=red]8[/color] damage.[/center]"
			is_upgraded = true
			is_alpha_upgraded = true
		UpgradeType.BETA:
			pass
		UpgradeType.GAMMA:
			pass
		_:
			pass
