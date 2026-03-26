extends Relic

var MUSCLE := preload("res://status_effects/muscle.tres")

func activate_relic(owner: RelicUI) -> void:
	#TODO: add more events for better granularity (ideal is relic triggers AFTER block/mana resets)
	Events.player_hand_drawn.connect(_add_muscle.bind(owner), CONNECT_ONE_SHOT)

func _add_muscle(owner: RelicUI) -> void:
	owner.flash()
	var player := owner.get_tree().get_first_node_in_group("player") as Player
	if player:
		var status := StatusEffect.new()
		var muscle := MUSCLE.duplicate()
		muscle.stacks = 2
		status.status = muscle
		player.status_handler.add_status(muscle)
