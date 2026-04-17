# Player turn order:
#Start of turn relics
#start of turn statuses
#draw hand
#end turn
#end of turn relics
#end of turn statuses
#discard hand
class_name PlayerHandler
extends Node

const HAND_DRAW_INTERVAL := 0.25
const HAND_DISCARD_INTERVAL := 0.25
const MAX_HAND_SIZE := 7

@export var player: Player
@export var hand: Hand
@export var relics: RelicHandler

var character: CharacterStats
var can_draw: bool

func _ready() -> void:
	Events.card_played.connect(_on_card_played)
	Events.hand_size.connect(_can_draw)

func start_battle(char_stats: CharacterStats) -> void:
	character = char_stats
	character.draw_pile = character.deck.duplicate(true)
	character.draw_pile.shuffle()
	character.discard = CardPile.new()
	#TODO make an exhaust pile (not sure if need a visual for it)
	can_draw = true
	relics.relics_activated.connect(_on_relics_activated)
	player.status_handler.statuses_applied.connect(_on_statuses_applied)
	start_turn()


func start_turn() -> void:
	character.block = 0
	character.reset_mana()
	relics.activate_relics_by_type(Relic.Type.START_OF_TURN)
	Events.turn_started.emit()


func end_turn() -> void:
	hand.disable_hand()
	relics.activate_relics_by_type(Relic.Type.END_OF_TURN)



func draw_card() -> void:
	if can_draw == true:
		reshuffle_deck_from_discard()
		hand.add_card(character.draw_pile.draw_card())
		#return if desired to shuffle after drawing too 
		#reshuffle_deck_from_discard()
		#pass

func draw_cards(amount: int) -> void:
	if can_draw == true:
		var tween := create_tween()
		for i in range(amount):
			tween.tween_callback(draw_card)
			tween.tween_interval(HAND_DRAW_INTERVAL)
		
		tween.finished.connect(
			func(): Events.player_hand_drawn.emit()
		)

func draw_cards_no_signal(amount: int) -> void:
	if can_draw == true:
		var tween := create_tween()
		for i in range(amount):
			tween.tween_callback(draw_card)
			tween.tween_interval(HAND_DRAW_INTERVAL)


func _can_draw(cards: int) -> void:
	if cards < MAX_HAND_SIZE:
		#print("space in hand")
		can_draw = true
		return
	else:
		#print ("hand full")
		can_draw = false
		#print(can_draw)
		return


func discard_cards() -> void:
	if hand.get_child_count() == 0:
		Events.player_hand_discarded.emit()
		return
		
	var tween := create_tween()
	for card_ui in hand.get_children():
		tween.tween_callback(character.discard.add_card.bind(card_ui.card))
		tween.tween_callback(hand.discard_card.bind(card_ui))
		tween.tween_interval(HAND_DISCARD_INTERVAL)
		
	tween.finished.connect(
		func(): Events.player_hand_discarded.emit()
	)

func discard_cards_no_signal() -> void:
	if hand.get_child_count() == 0:
		return
		
	var tween := create_tween()
	for card_ui in hand.get_children():
		tween.tween_callback(character.discard.add_card.bind(card_ui.card))
		tween.tween_callback(hand.discard_card.bind(card_ui))
		tween.tween_interval(HAND_DISCARD_INTERVAL)


func reshuffle_deck_from_discard() -> void:
	if not character.draw_pile.empty():
		return
	while not character.discard.empty():
		character.draw_pile.add_card(character.discard.draw_card())
	character.draw_pile.shuffle()


func _on_card_played(card: Card) -> void:
	if card.exhausts or card.type == Card.Type.POWER:
		return
		
	character.discard.add_card(card)

func _on_statuses_applied(type: Status.Type) -> void:
	match type:
		Status.Type.START_OF_TURN:
			draw_cards(character.cards_per_turn)
		Status.Type.END_OF_TURN:
			discard_cards()	


func _on_relics_activated(type: Relic.Type) -> void:
	match type:
		Relic.Type.START_OF_TURN:
			player.status_handler.apply_statuses_by_type(Status.Type.START_OF_TURN)
		Relic.Type.END_OF_TURN:
			player.status_handler.apply_statuses_by_type(Status.Type.END_OF_TURN)
