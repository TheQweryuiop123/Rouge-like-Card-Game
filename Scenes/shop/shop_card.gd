class_name ShopCard
extends VBoxContainer

const CARD_MENU_UI = preload("res://Scenes/ui/card_menu_ui.tscn")

@export var card: Card : set = set_card
@export var gold_cost: int : set = set_cost

@onready var card_container: CenterContainer = %CardContainer
@onready var price: HBoxContainer = %Price
@onready var buy_button: Button = %BuyButton
@onready var price_label: Label = %PriceLabel


var current_card_ui: CardMenuUI

func _on_buy_button_pressed() -> void:
	Events.shop_card_bought.emit(card, gold_cost)
	card_container.queue_free()
	price.queue_free()
	buy_button.queue_free()

func update(run_stats: RunStats) -> void:
	if not card_container or not price or not buy_button:
		return
		
	price_label.text = str(gold_cost)
	
	if run_stats.gold >= gold_cost:
		price_label.remove_theme_color_override("font_color")
		buy_button.disabled = false
	else:
		price_label.add_theme_color_override("font_color", Color.RED)
		buy_button.disabled = true

func set_card(new_card: Card) -> void:
	if not is_node_ready():
		await ready
	
	card = new_card
	
	for card_menu_ui: CardMenuUI in card_container.get_children():
		card_menu_ui.queue_free()
	
	var new_card_menu_ui := CARD_MENU_UI.instantiate() as CardMenuUI
	card_container.add_child(new_card_menu_ui)
	new_card_menu_ui.card = card
	current_card_ui = new_card_menu_ui

func set_cost(new_price: int) -> void: #this needs to be called BEFORE update()
	if not is_node_ready():
		await ready
	
	new_price = randi_range((card.price*0.9), (card.price*1.1))
	gold_cost = new_price
	#price_label.text = str(gold_cost) #a checker line to see if the price updates
