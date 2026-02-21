extends Relic


func activate_relic(owner: RelicUI) -> void:
	var player := owner.get_tree().get_first_node_in_group("player") as Player
	if player:
		owner.flash()
		player.stats.heal(6) #can use an export variable, but this seems smoother
