class_name EnergyEffect
extends Effect

var amount := 0

func execute(targets: Array[Node]) -> void:
	for target in targets:
		if not target:
			continue
		if target is Enemy:
			print("something is wrong")
			continue
		if target is Player:
			target.stats.mana += amount
