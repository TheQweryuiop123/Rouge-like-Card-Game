class_name Run
extends Node

const BATTLE_SCENE := preload("res://Scenes/Battle/Battle.tscn")
const BATTLE_REWARD_SCENE := preload("res://Scenes/battlereward/battlereward.tscn")
const CAMPFIRE_SCENE := preload("res://Scenes/campfire/campfire.tscn")
const MAP_SCENE := preload("res://Scenes/map/map.tscn")
const SHOP_SCENE := preload("res://Scenes/shop/shop.tscn")
const TREASURE_SCENE := preload("res://Scenes/treasureroom/treasureroom.tscn")

@export var run_startup: RunStartup

@onready var current_view: Node = $CurrentView
@onready var gold_ui: GoldUI = %GoldUI
@onready var capacity_ui: CapacityUI = %CapacityUI
@onready var deck_button: TextureButton = %DeckButton
@onready var deck_view: CardPileView = %DeckView

@onready var battle_button: Button = %BattleButton
@onready var campfire_button: Button = %CampfireButton
@onready var map_button: Button = %MapButton
@onready var rewards_button: Button = %RewardsButton
@onready var shop_button: Button = %ShopButton
@onready var treasure_button: Button = %TreasureButton

var stats: RunStats
var character: CharacterStats


func _ready() -> void:
	if not run_startup:
		return
	
	match run_startup.type:
		RunStartup.Type.NEW_RUN:
			character = run_startup.picked_character.create_instance()
			_start_run()
		RunStartup.Type.CONTINUED_RUN:
			print("TODO: load the run")

func _start_run() -> void:
	stats = RunStats.new()
	
	_setup_event_connections()
	_setup_top_bar()
	print("todo: make the map")


func _change_view(scene: PackedScene) -> Node:
	if current_view.get_child_count() > 0:
		current_view.get_child(0).queue_free()
	
	
	get_tree().paused = false
	var new_view := scene.instantiate()
	current_view.add_child(new_view)

	return new_view


func _setup_event_connections() -> void:
	Events.battle_won.connect(_on_battle_won)
	Events.battle_reward_exited.connect(_change_view.bind(MAP_SCENE))
	Events.campfire_exited.connect(_change_view.bind(MAP_SCENE))
	Events.map_exited.connect(_on_map_exited)
	Events.shop_exited.connect(_change_view.bind(MAP_SCENE))
	Events.treasure_room_exited.connect(_change_view.bind(MAP_SCENE))
	
	battle_button.pressed.connect(_change_view.bind(BATTLE_SCENE))
	campfire_button.pressed.connect(_change_view.bind(CAMPFIRE_SCENE))
	map_button.pressed.connect(_change_view.bind(MAP_SCENE))
	rewards_button.pressed.connect(_change_view.bind(BATTLE_REWARD_SCENE))
	shop_button.pressed.connect(_change_view.bind(SHOP_SCENE))
	treasure_button.pressed.connect(_change_view.bind(TREASURE_SCENE))


func _setup_top_bar():
	gold_ui.run_stats = stats
	deck_button.card_pile = character.deck
	deck_view.card_pile = character.deck
	capacity_ui.run_stats = stats
	deck_button.pressed.connect(_open_deck)
	
func _open_deck() -> void:
	deck_view.show_current_view("Deck")
	GlobalVars.deck_is_open = true


func _on_battle_won() -> void:
	var reward_scene := _change_view(BATTLE_REWARD_SCENE) as BattleReward
	reward_scene.run_stats = stats
	reward_scene.character_stats = character
	#testing code:
	reward_scene.add_gold_reward(22)
	reward_scene.add_card_reward()

func _on_map_exited() -> void:
	print("TODO: change view based on node")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("D") and not GlobalVars.deck_is_open and not GlobalVars.discard_is_open and not GlobalVars.draw_is_open:
		GlobalVars.deck_is_open = true
		deck_view.show_current_view("Deck")
	elif event.is_action_pressed("D") and GlobalVars.deck_is_open:
		GlobalVars.deck_is_open = false
		deck_view.hide()
	else: return
