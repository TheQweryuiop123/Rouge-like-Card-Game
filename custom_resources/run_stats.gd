class_name RunStats
extends Resource

signal gold_changed
signal capacity_changed

const STARTING_CAPACITY := 12
const STARTING_GOLD := 70
#const STARTING_HP := 35
const BASE_CARD_REWARDS := 3
const BASE_COMMON_WEIGHT := 6.0
const BASE_UNCOMMON_WEIGHT := 3.7
const BASE_RARE_WEIGHT := 0.3

@export var gold := STARTING_GOLD : set = set_gold
@export var capacity := STARTING_CAPACITY : set = set_capacity
#@export var health := STARTING_HP : set = set_health
@export var card_rewards := BASE_CARD_REWARDS
@export_range(0.0, 10.0) var common_weight := BASE_COMMON_WEIGHT
@export_range(0.0, 10.0) var uncommon_weight := BASE_UNCOMMON_WEIGHT
@export_range(0.0, 10.0) var rare_weight := BASE_RARE_WEIGHT



func set_gold(new_amount: int) -> void:
	gold = new_amount
	gold_changed.emit()

func set_capacity(new_amount: int) -> void:
	capacity = new_amount
	capacity_changed.emit()

func reset_weight() -> void:
	common_weight = BASE_COMMON_WEIGHT
	uncommon_weight = BASE_UNCOMMON_WEIGHT
	rare_weight = BASE_RARE_WEIGHT
