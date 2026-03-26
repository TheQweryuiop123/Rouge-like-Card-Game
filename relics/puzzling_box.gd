extends Relic

var relic_ui: RelicUI


func initialize_relic(owner: RelicUI) -> void:
	Events.card_drawn.connect(shuffle_card_cost)
	Events.player_hand_drawn.connect(draw_card.bind(owner))
	relic_ui = owner

func deactivate_relic(_owner: RelicUI) -> void:
	Events.card_drawn.disconnect(shuffle_card_cost)
	Events.player_hand_drawn.disconnect(draw_card)


func shuffle_card_cost(card: CardUI) -> void:
	relic_ui.flash()
	if card.card.is_xcost():
		return
	else:
		var new_cost = randi_range(0, 3)
		card.card.cost = new_cost
		card.card_visuals.cost.text = str(new_cost)

func draw_card(owner: RelicUI) -> void:
	var player := owner.get_tree().get_nodes_in_group("player_handler")
	var player_access := player[0] as PlayerHandler
	player_access.draw_card()
