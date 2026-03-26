extends Relic


func activate_relic(owner: RelicUI) -> void:
	_add_block(owner)

func _add_block(owner: RelicUI) -> void:
	var block_amount
	var player := owner.get_tree().get_nodes_in_group("player")
	var block_effect := BlockEffect.new()
	var player_access := player[0] as Player
	if player_access.stats.block == 0:
		block_amount = 7
	else:
		block_amount = 3
	block_effect.amount = block_amount
	block_effect.execute(player)
	owner.flash()
