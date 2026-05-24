extends EnemyAction

@export var damage := 6

var exposed_duration := 2

const EXPOSED_STATUS = preload("res://status_effects/exposed.tres")

func perform_action() -> void:
	if not enemy or not target: 
		return
	
	var player := target as Player
	if not player:
		return
	
	var tween := create_tween().set_trans(Tween.TRANS_QUINT)
	var start := enemy.global_position
	var end := target.global_position + Vector2.RIGHT*32
	var damage_effect := DamageEffect.new()
	var target_array: Array[Node] = [target]
	var modified_damage := enemy.modifier_handler.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	var re_modified_damage := player.modifier_handler.get_modified_values(modified_damage, Modifier.Type.DMG_TAKEN)
	damage_effect.amount = re_modified_damage
	damage_effect.sound = sound
	
	var status_effect := StatusEffect.new()
	var exposed := EXPOSED_STATUS.duplicate()
	exposed.duration = exposed_duration
	status_effect.status = exposed
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(damage_effect.execute.bind(target_array))
	tween.tween_callback(status_effect.execute.bind(target_array))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	
	tween.finished.connect(
		func():
			Events.enemy_action_completed.emit(enemy)
	)
#If the enemy has dynamic intnt text ('magic numbers') override the base behaviour
#as in for attack actions, increased damage on the player should modify the displayed damage

func update_intent_text() -> void:
	var player := target as Player
	if not player:
		return
	
	var modified_damage := enemy.modifier_handler.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	var re_modified_damage := player.modifier_handler.get_modified_values(modified_damage, Modifier.Type.DMG_TAKEN)
	intent.current_text = intent.base_text % re_modified_damage
