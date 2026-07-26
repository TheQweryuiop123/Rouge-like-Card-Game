class_name Run
extends Node

const BATTLE_SCENE := preload("res://Scenes/Battle/Battle.tscn")
const BATTLE_REWARD_SCENE := preload("res://Scenes/battlereward/battlereward.tscn")
const CAMPFIRE_SCENE := preload("res://Scenes/campfire/campfire.tscn")
const SHOP_SCENE := preload("res://Scenes/shop/shop.tscn")
const TREASURE_SCENE := preload("res://Scenes/treasureroom/treasureroom.tscn")
const WIN_SCREEN_SCENE := preload("res://Scenes/win_screen/win_screen.tscn")

@export var run_startup: RunStartup

@onready var current_view: Node = $CurrentView
@onready var gold_ui: GoldUI = %GoldUI
@onready var capacity_ui: CapacityUI = %CapacityUI
@onready var deck_button: TextureButton = %DeckButton
@onready var deck_view: CardPileView = %DeckView
@onready var health_ui: HealthUI = %HealthUI
@onready var relic_handler: RelicHandler = %RelicHandler
@onready var relic_tooltip: RelicTooltip = %RelicTooltip


@onready var battle_button: Button = %BattleButton
@onready var campfire_button: Button = %CampfireButton
@onready var map_button: Button = %MapButton
@onready var rewards_button: Button = %RewardsButton
@onready var shop_button: Button = %ShopButton
@onready var treasure_button: Button = %TreasureButton
@onready var map: Map = $Map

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
	Events.close_deck_view.connect(_close_deck_view)

func _start_run() -> void:
	stats = RunStats.new()
	#these lines are to hopefuly force a reset on the characters deck, might need a better solve later
	character.deck = character.starting_deck.duplicate(true)
	character.draw_pile = CardPile.new()
	character.discard = CardPile.new()
	
	_setup_event_connections()
	_setup_top_bar()
	
	map.generate_new_map()
	map.unlock_floor(0)


func _change_view(scene: PackedScene) -> Node:
	if current_view.get_child_count() > 0:
		current_view.get_child(0).queue_free()
	
	
	get_tree().paused = false
	var new_view := scene.instantiate()
	current_view.add_child(new_view)
	map.hide_map()

	return new_view

func _show_map() -> void:
	if current_view.get_child_count() > 0:
		current_view.get_child(0).queue_free()
	
	map.show_map()
	map.unlock_next_rooms()

func _setup_event_connections() -> void:
	Events.battle_won.connect(_on_battle_won)
	Events.battle_reward_exited.connect(_show_map)
	Events.campfire_exited.connect(_show_map)
	Events.map_exited.connect(_on_map_exited)
	Events.shop_exited.connect(_show_map)
	Events.treasure_room_exited.connect(_on_treasure_room_exited)
	
	battle_button.pressed.connect(_change_view.bind(BATTLE_SCENE))
	campfire_button.pressed.connect(_change_view.bind(CAMPFIRE_SCENE))
	map_button.pressed.connect(_show_map)
	rewards_button.pressed.connect(_change_view.bind(BATTLE_REWARD_SCENE))
	shop_button.pressed.connect(_change_view.bind(SHOP_SCENE))
	treasure_button.pressed.connect(_change_view.bind(TREASURE_SCENE))


func _setup_top_bar():
	character.stats_changed.connect(health_ui.update_stats.bind(character))
	health_ui.update_stats(character)
	gold_ui.run_stats = stats
	deck_button.card_pile = character.deck
	deck_view.card_pile = character.deck
	capacity_ui.run_stats = stats
	deck_button.pressed.connect(_open_deck)
	
	relic_handler.add_relic(character.starting_relic)
	Events.relic_tooltip_requested.connect(relic_tooltip.show_tooltip)
	
	
func _show_regular_battle_rewards() -> void:
	var reward_scene := _change_view(BATTLE_REWARD_SCENE) as BattleReward
	reward_scene.run_stats = stats
	reward_scene.character_stats = character
	reward_scene.relic_handler = relic_handler

	reward_scene.add_gold_reward(map.last_room.battle_stats.roll_gold_reward())
	if map.last_room.battle_stats.battle_tier == 2:
		reward_scene.add_relic_reward(_get_relic())
	reward_scene.add_card_reward()

func _get_relic() -> Relic:
	if not character:
		return
	
	var relic_to_add
	
	var relics = character.draftable_relics.relics.duplicate(true).filter(
		func(relic: Relic):
			var can_appear := relic.can_appear_in_chests(character)
			var already_have_it := relic_handler.has_relic(relic.id)
			return can_appear and not already_have_it #for the time being, this allows the same relic to be offered more than once, will need to change if that is not desired later
	)
	if relics.is_empty():
		relics.append(character.draftable_relics.circlet)
	
	relic_to_add = relics.pick_random()
	print(relic_to_add)
	return relic_to_add

func _show_boss_battle_rewards() -> void:
	pass


func _open_deck() -> void:
	deck_view.show_current_view("Deck")
	GlobalVars.deck_is_open = true

func _on_battle_room_entered(room: Room) -> void:
	var battle_scene: Battle = _change_view(BATTLE_SCENE) as Battle
	battle_scene.char_stats = character
	battle_scene.battle_stats = room.battle_stats
	battle_scene.relics = relic_handler
	battle_scene.start_battle()


func _on_treasure_room_entered() -> void:
	var treasure_scene := _change_view(TREASURE_SCENE) as Treasure
	treasure_scene.relic_handler = relic_handler
	treasure_scene.char_stats = character
	treasure_scene._get_relics()

func _on_treasure_room_exited(relic: Relic) -> void:
	var reward_scene := _change_view(BATTLE_REWARD_SCENE) as BattleReward
	reward_scene.run_stats = stats
	reward_scene.character_stats = character
	reward_scene.relic_handler = relic_handler
	reward_scene.add_relic_reward(relic)

func _on_campfire_entered() -> void:
	var campfire := _change_view(CAMPFIRE_SCENE) as Campfire
	campfire.char_stats = character

func _on_shop_entered() -> void:
	var shop := _change_view(SHOP_SCENE) as Shop
	shop.char_stats = character
	shop.run_stats = stats
	shop.relic_handler = relic_handler
	Events.shop_entered.emit(shop)
	shop.populate_shop()


func _on_battle_won() -> void:
	if map.current_height == MapGenerator.FLOORS:
		var win_screen := _change_view(WIN_SCREEN_SCENE) as WinScreen
		win_screen.character = character
	else:
		_show_regular_battle_rewards()


func _on_map_exited(room: Room) -> void:
	match room.type:
		Room.Type.MONSTER:
			_on_battle_room_entered(room)
		Room.Type.TREASURE:
			_on_treasure_room_entered()
		Room.Type.CAMPFIRE:
			_on_campfire_entered()
		Room.Type.SHOP:
			_on_shop_entered()
		Room.Type.BOSS:
			_on_battle_room_entered(room)
		Room.Type.ELITE:
			_on_battle_room_entered(room)
		_:
			print("uh-oh")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("D") and not GlobalVars.deck_is_open and not GlobalVars.discard_is_open and not GlobalVars.draw_is_open and not GlobalVars.relic_is_open:
		GlobalVars.deck_is_open = true
		deck_view.show_current_view("Deck")
	elif event.is_action_pressed("D") and GlobalVars.deck_is_open:
		GlobalVars.deck_is_open = false
		deck_view.hide()
	else: return
	#TODO make 'm' open and close the map

func _close_deck_view() -> void:
	deck_view.hide()
