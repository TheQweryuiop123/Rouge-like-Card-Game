class_name  Hand
extends HBoxContainer

@export var char_stats: CharacterStats

const card_ui := preload("res://Scenes/card-ui/card_ui.tscn")


func add_card(card: Card) -> void:
	var new_card_ui := card_ui.instantiate()
	add_child(new_card_ui)
	new_card_ui.reparent_requested.connect(_on_card_ui_reparent_requested)
	new_card_ui.card = card
	new_card_ui.parent = self
	new_card_ui.char_stats = char_stats
	Events.card_drawn.emit(new_card_ui)
	#print(get_child_count())
	Events.hand_size.emit(get_child_count())
	#print(get_child_count())
	
	#testing code
	#new_card_ui.card.upgrade_card(Card.UpgradeType.ALPHA)
	#new_card_ui.card.upgrade_card(Card.UpgradeType.BETA)
	#new_card_ui.card.upgrade_card(Card.UpgradeType.GAMMA)
	#for drawcard: CardUI in new_card_ui.get_children():
	#	drawcard.upgrade_card(Card.UpgradeType.ALPHA)
	#print(new_card_ui.card.id)
	#print(new_card_ui.card.is_upgraded)
	#new_card_ui.card.cost = 100

func discard_card(card:CardUI) -> void:
	card.queue_free()
	Events.hand_size.emit(get_child_count())


func disable_hand() -> void:
	for card in get_children():
		card.disabled = true


func _on_card_ui_reparent_requested(child: CardUI) -> void:
	child.disabled = true
	child.reparent(self)
	var new_index := clampi(child.original_index, 0, get_child_count())
	move_child.call_deferred(child, new_index)
	child.set_deferred("disabled", false)

func _input(event: InputEvent) -> void:
	Events.hand_size.emit(get_child_count())
