class_name CardRewards
extends ColorRect

signal card_reward_selected(card: Card)

const CARD_MENU_UI = preload("res://Scenes/ui/card_menu_ui.tscn")

@export var rewards: Array[Card] : set = set_rewards
@export var run_stats: RunStats

@onready var cards: HBoxContainer = %Cards
@onready var skip_card_reward: Button = %SkipCardReward
@onready var card_tool_tip_popup: CardTooltipPopup = $CardToolTipPopup
@onready var take_button: Button = %TakeButton
@onready var hide_card_reward: Button = %HideCardReward

var selected_card: Card


func _ready() -> void:
	take_button.pressed.connect(
		func():
			card_reward_selected.emit(selected_card)
			#print(selected_card)
			_clear_rewards()
			queue_free()
	)
	
	skip_card_reward.pressed.connect(
		func():
			card_reward_selected.emit(null)
			_clear_rewards()
			queue_free()
	)
	hide_card_reward.pressed.connect(
		func():
			hide()
	)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		card_tool_tip_popup.hide_tooltip()


func _clear_rewards() -> void:
	for card: Node in cards.get_children():
		card.queue_free()
	
	card_tool_tip_popup.hide_tooltip()
	
	selected_card = null


func _show_tooltip(card: Card) -> void:
	selected_card = card
	#print("selected card's capacity cost is: %s" % card.capacity)
	card_tool_tip_popup.show_tooltip(card)
	if card.capacity > run_stats.capacity:
		take_button.disabled = true
		take_button.text = "Not Enough Capacity"
	else:
		take_button.disabled = false
		take_button.text = "Take"


func set_rewards(new_cards: Array[Card]) -> void:
	rewards = new_cards
	
	if not is_node_ready():
		await ready
	
	_clear_rewards()
	for card: Card in rewards:
		var new_card := CARD_MENU_UI.instantiate() as CardMenuUI
		cards.add_child(new_card)
		new_card.card = card
		new_card.tooltip_requested.connect(_show_tooltip)
