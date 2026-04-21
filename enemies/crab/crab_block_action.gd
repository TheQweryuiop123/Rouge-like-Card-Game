extends EnemyAction

@export var block := 6

const SpikyStatus =  preload("res://status_effects/spiky.tres")

func perform_action() -> void:
	if not enemy or not target:
		return
	var block_effect := BlockEffect.new()
	block_effect.amount = block
	block_effect.sound = sound
	block_effect.execute([enemy])
	var status_effect := StatusEffect.new()
	var spiky := SpikyStatus.duplicate()
	spiky.stacks = 3
	status_effect.status = spiky
	status_effect.execute([enemy])
	
	get_tree().create_timer(0.6,false).timeout.connect(
		func():
			Events.enemy_action_completed.emit(enemy)
	)
