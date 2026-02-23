class_name BattleUI
extends CanvasLayer

@export var char_stats: CharacterStats : set = _set_char_stats

@onready var hand: Hand = $Hand
@onready var mana_ui : ManaUI = $ManaUI as ManaUI
@onready var end_turn_button: Button = $EndTurnButton
@onready var draw_pile_button: CardPileOpener = %DrawPileButton
@onready var discard_pile_button: CardPileOpener = %DiscardPileButton
@onready var draw_pile_view: CardPileView = %DrawPileView
@onready var disard_pile_view: CardPileView = %DiscardPileView


func _ready() -> void:
	Events.player_hand_drawn.connect(_on_player_hand_drawn)
	end_turn_button.pressed.connect(_on_end_turn_button_pressed)
	end_turn_button.disabled = true
	draw_pile_button.pressed.connect(_draw_button)
	discard_pile_button.pressed.connect(_discard_button)


func intialize_card_pile_ui() -> void:
	draw_pile_button.card_pile = char_stats.draw_pile
	draw_pile_view.card_pile = char_stats.draw_pile
	discard_pile_button.card_pile = char_stats.discard
	disard_pile_view.card_pile = char_stats.discard

func _set_char_stats(value: CharacterStats) -> void:
	char_stats = value
	mana_ui.char_stats = char_stats
	hand.char_stats = char_stats


func _on_player_hand_drawn() -> void:
	end_turn_button.disabled = false


func _on_end_turn_button_pressed() -> void:
	end_turn_button.disabled = true
	Events.player_turn_ended.emit()
	
	
func _discard_button() -> void:
	disard_pile_view.show_current_view("Discard Pile")
	GlobalVars.discard_is_open = true

func _draw_button() -> void:
	draw_pile_view.show_current_view("Draw Pile", true)
	GlobalVars.draw_is_open = true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("A") and not GlobalVars.deck_is_open and not GlobalVars.discard_is_open and not GlobalVars.draw_is_open and not GlobalVars.relic_is_open:
		GlobalVars.draw_is_open = true
		draw_pile_view.show_current_view("Draw Pile", true)
	elif event.is_action_pressed("A") and GlobalVars.draw_is_open:
		GlobalVars.draw_is_open = false
		draw_pile_view.hide()
	elif event.is_action_pressed("S") and not GlobalVars.deck_is_open and not GlobalVars.discard_is_open and not GlobalVars.draw_is_open and not GlobalVars.relic_is_open:
		GlobalVars.discard_is_open = true
		disard_pile_view.show_current_view("Discard Pile")
	elif event.is_action_pressed("S") and GlobalVars.discard_is_open:
		GlobalVars.discard_is_open = false
		disard_pile_view.hide()
	else: return
