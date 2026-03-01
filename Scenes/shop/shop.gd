class_name Shop
extends Control

const SHOP_CARD = preload("res://Scenes/shop/shop_card.tscn")
const SHOP_RELIC = preload("res://Scenes/shop/shop_relic.tscn")

#@export var shop_relics: Array[Relic] # kept in case the draftable relics doesn't work
@export var char_stats: CharacterStats
@export var run_stats: RunStats
@export var relic_handler: RelicHandler

@onready var cards: HBoxContainer = %Cards
@onready var relics: HBoxContainer = %Relics
@onready var card_tool_tip_popup: CardTooltipPopup = %CardToolTipPopup

#var draftable_relics = char_stats.draftable_relics.filter(func(relic): return relic == Relic.LocationType.GENERAL or Relic.LocationType.SHOP)

func _ready() -> void:
	for shop_card: ShopCard in cards.get_children():
		shop_card.queue_free()
	
	for shop_relic: ShopRelic in relics.get_children():
		shop_relic.queue_free()
	
	
	Events.shop_card_bought.connect(_on_shop_card_bought)
	Events.shop_relic_bought.connect(_on_shop_relic_bought)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and card_tool_tip_popup.visible:
		card_tool_tip_popup.hide_tooltip()

func populate_shop() -> void:
	_generate_shop_cards()
	_generate_shop_relics()

func _on_back_button_pressed() -> void:
	Events.shop_exited.emit()

func _generate_shop_cards() -> void:
	var shop_card_array: Array[Card] = []
	var available_cards := char_stats.draftable_cards.cards.duplicate(true)
	available_cards.shuffle()
	shop_card_array = available_cards.slice(0,3)
	
	for card: Card in shop_card_array:
		var new_shop_card := SHOP_CARD.instantiate() as ShopCard
		cards.add_child(new_shop_card)
		new_shop_card.card = card
		new_shop_card.current_card_ui.tooltip_requested.connect(card_tool_tip_popup.show_tooltip)
		new_shop_card.update(run_stats)

func _generate_shop_relics() -> void:
	var shop_relic_array: Array[Relic] = []
	var available_relics = char_stats.draftable_relics.duplicate(true).relics.filter(
		func(relic: Relic):
			var can_appear := relic.can_appear_in_shop(char_stats)
			var already_have_it := relic_handler.has_relic(relic.id)
			return can_appear and not already_have_it #for the time being, this allows the same relic to be offered more than once, will need to change if that is not desired later
	)
	
	available_relics.shuffle()
	while available_relics.size() < 3: #if there aren't enough relics, add circlets until it is full
		available_relics.append(char_stats.draftable_relics.circlet)
	shop_relic_array = available_relics.slice(0,3)
	
	for relic: Relic in shop_relic_array:
		var new_shop_relic := SHOP_RELIC.instantiate() as ShopRelic
		relics.add_child(new_shop_relic)
		new_shop_relic.relic = relic
		new_shop_relic.update(run_stats)

func _update_items() -> void:
	for shop_card: ShopCard in cards.get_children():
		shop_card.update(run_stats)
		
	for shop_relic: ShopRelic in relics.get_children():
		shop_relic.update(run_stats)

func _on_shop_card_bought(card: Card, gold_cost: int) -> void:
	char_stats.deck.add_card(card)
	run_stats.gold -= gold_cost
	_update_items()

func _on_shop_relic_bought(relic: Relic, gold_cost: int) -> void:
	relic_handler.add_relic(relic)
	run_stats.gold -= gold_cost
	_update_items()
