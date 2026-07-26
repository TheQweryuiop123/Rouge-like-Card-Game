extends Node

#Card-Related Events
signal card_drag_started(card_ui: CardUI)
signal card_drag_ended(card_ui: CardUI)
signal card_aim_started(card_ui: CardUI)
signal card_aim_ended(card_ui: CardUI)
signal card_played(card: Card)
signal card_tooltip_requested(card: Card)
signal tooltip_hide_requested
signal card_drawn(card_ui: CardUI)
signal hand_size(int)

#Player-Related Events
signal player_hand_drawn
signal player_turn_ended
signal player_hand_discarded
signal player_died
signal player_hit

#Enemy-related Events
signal enemy_action_completed(enemy: Enemy)
signal enemy_turn_ended
signal enemy_died(enemy: Enemy)

#Battle-Related Events
signal battle_over_screen_requested(text: String, type: BattleOverPanel.Type)
signal battle_won
signal status_tooltip_requested(statuses: Array[Status])
signal turn_started

#Map-related Events
signal map_exited(room: Room)

#Shop-related Events
signal shop_entered(shop: Shop)
signal shop_exited
signal shop_card_bought(card: Card, gold_cost: int, card_capacity: int)
signal shop_relic_bought(relic: Relic, gold_cost: int)

#Fire-related Events
signal campfire_exited

#Battle Reward-related Events
signal battle_reward_exited
signal reward_taken
signal reward_deferred

#Treasure-related Events
signal treasure_room_exited(found_relic: Relic)

#Relic-related Events
signal relic_tooltip_requested(relic: Relic)

#View-related Events
signal close_deck_view
