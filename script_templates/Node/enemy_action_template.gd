# meta-name: EnemyAction
# meta-description: An action that can be performed by an enemt during its turn
extends EnemyAction


func perform_action() -> void:
	if not enemy or not target: 
		return
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT*32
	
	SFXPlayer.play(sound)
	
	Events.enemy_action_completed.emit(enemy)

#If the enemy has dynamic intnt text ('magic numbers') override the base behaviour
#as in for attack actions, increased damage on the player should modify the displayed damage

func update_intent_text() -> void:
	var player := target as Player
	if not player:
		return
	
	var modified_damage := player.modifier_handler.get_modified_values(6, Modifier.Type.DMG_TAKEN)
	intent.current_text = intent.base_text % modified_damage
