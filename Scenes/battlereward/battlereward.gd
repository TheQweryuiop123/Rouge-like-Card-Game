class_name BattleReward
extends Control

enum Type {GOLD,NEW_CARD,RELIC}

const CARD_REWARDS = preload("res://Scenes/ui/card_rewards.tscn")
const REWARD_BUTTON = preload("res://Scenes/ui/reward_button.tscn")
const GOLD_ICON := preload("res://art/gold.png")
const GOLD_TEXT := "%s gold"
const CARD_ICON := preload("res://art/rarity.png")
const CARD_TEXT := "Add New Card"

@export var run_stats: RunStats
@export var character_stats: CharacterStats
@export var relic_handler: RelicHandler

@onready var rewards: VBoxContainer = %Rewards

var card_reward_total_weight := 0.0
var card_rarity_weights :={
	Card.Rarity.COMMON: 0.0,
	Card.Rarity.UNCOMMON: 0.0,
	Card.Rarity.RARE: 0.0
}

var card_rewards_to_generate = 0

func _ready() -> void:
	for node: Node in rewards.get_children():
		node.queue_free()


func add_gold_reward(amount: int) -> void:
	var gold_reward := REWARD_BUTTON.instantiate() as RewardButton
	gold_reward.reward_icon = GOLD_ICON
	gold_reward.reward_text = GOLD_TEXT % amount
	gold_reward.pressed.connect(_on_gold_reward_taken.bind(amount, gold_reward))
	rewards.add_child.call_deferred(gold_reward)


func add_card_reward(to_generate: int = 1) -> void:
	card_rewards_to_generate = to_generate
	var reward
	for i in range(card_rewards_to_generate):
		var card_reward := REWARD_BUTTON.instantiate() as RewardButton
		card_reward.reward_icon = CARD_ICON
		card_reward.reward_text = CARD_TEXT
		reward = _show_card_rewards(card_reward)
		reward.hide()
		card_reward.pressed.connect(func(): reward.show())
		rewards.add_child.call_deferred(card_reward)

func add_relic_reward(relic: Relic) -> void:
	var relic_reward := REWARD_BUTTON.instantiate() as RewardButton
	relic_reward.reward_icon = relic.icon
	relic_reward.reward_text = relic.relic_name
	relic_reward.pressed.connect(_on_relic_reward_taken.bind(relic, relic_reward))
	rewards.add_child.call_deferred(relic_reward)


func _show_card_rewards(button: RewardButton) -> CardRewards:
	if not run_stats or not character_stats:
		return
	
	var card_rewards := CARD_REWARDS.instantiate() as CardRewards
	card_rewards.run_stats = run_stats
	add_child(card_rewards)
	card_rewards.card_reward_selected.connect(_on_card_reward_taken.bind(button))
	
	var card_reward_array : Array[Card] = []
	var available_cards: Array[Card] = character_stats.draftable_cards.cards.duplicate(true) #might need to change duplication if bugs
	
	for i in run_stats.card_rewards:
		_setup_card_chances()
		var roll := randf_range(0.0, card_reward_total_weight)
		
		for rarity: Card.Rarity in card_rarity_weights:
			if card_rarity_weights[rarity] > roll:
				_modify_weights(rarity)
				var picked_card := _get_random_available_card(available_cards, rarity)
				card_reward_array.append(picked_card)
				available_cards.erase(picked_card)
				break
	
	card_rewards.rewards = card_reward_array
	#card_rewards.show()
	card_rewards_to_generate -= 1
	return card_rewards


func _setup_card_chances() -> void:
	card_reward_total_weight = run_stats.common_weight+run_stats.uncommon_weight+run_stats.rare_weight
	card_rarity_weights[Card.Rarity.COMMON] = run_stats.common_weight
	card_rarity_weights[Card.Rarity.UNCOMMON] = run_stats.common_weight+run_stats.uncommon_weight
	card_rarity_weights[Card.Rarity.RARE] = card_reward_total_weight


func _modify_weights(rarity_rolled: Card.Rarity) -> void:
	if rarity_rolled == Card.Rarity.RARE:
		run_stats.rare_weight = RunStats.BASE_RARE_WEIGHT
	else:
		run_stats.rare_weight = clampf(run_stats.rare_weight+0.3, run_stats.BASE_RARE_WEIGHT, 5.0)
	

func _get_random_available_card(available_cards: Array[Card], with_rarity: Card.Rarity) -> Card:
	var all_possible_cards :=  available_cards.filter(
		func(card: Card):
			return card.rarity == with_rarity
	)
	return all_possible_cards.pick_random()
	
func _on_gold_reward_taken(amount: int, button: RewardButton) -> void:
	if not run_stats:
		return
	var current_gold = run_stats.gold
	run_stats.set_gold(current_gold + amount)
	button.queue_free()



func _on_card_reward_taken(card: Card, button: RewardButton) -> void:
	if not character_stats:
		return
	if not card:
		var current_capacity = run_stats.capacity
		run_stats.set_capacity(current_capacity+1)
		button.queue_free()
		return

	character_stats.deck.add_card(card)
	#print("added card:  " + card.id)
	var current_capacity = run_stats.capacity
	run_stats.set_capacity(current_capacity-card.capacity)
	button.queue_free()


func _on_relic_reward_taken(relic: Relic, button: RewardButton) -> void:
	if not relic or not relic_handler:
		return
	
	relic_handler.add_relic(relic)
	button.queue_free()


func _on_back_button_pressed() -> void:
	Events.battle_reward_exited.emit()
	MusicPlayer.stop()
