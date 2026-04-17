extends EnemyAction

const MUSCLE_STATUS =  preload("res://status_effects/muscle.tres")

@export var stacks_per_action := 2
@export var damage := 8

var current_turn := 0

func _ready() -> void:
	Events.turn_started.connect(_on_turn_started)

func is_performable() -> bool:
	if not enemy:
		return false
	
	var is_performable = false
	if (current_turn%2 == 0):
		is_performable = true
	if (current_turn == 0):
		is_performable = false
	
	return is_performable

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
	var target_array : Array[Node] = [target]
	var modified_dmg := enemy.modifier_handler.get_modified_values(damage, Modifier.Type.DMG_DEALT)
	
	damage_effect.amount = modified_dmg
	damage_effect.sound = sound
	
	tween.tween_property(enemy, "global_position", end, 0.4)
	tween.tween_callback(damage_effect.execute.bind(target_array))
	tween.tween_interval(0.25)
	tween.tween_property(enemy, "global_position", start, 0.4)
	var status_effect := StatusEffect.new()
	var muscle := MUSCLE_STATUS.duplicate()
	muscle.stacks = stacks_per_action
	status_effect.status = muscle
	status_effect.execute([enemy])
	tween.finished.connect(
		func():
			Events.enemy_action_completed.emit(enemy)
	)


func update_intent_text() -> void:
	var player := target as Player
	if not player:
		return
	
	var modified_damage := player.modifier_handler.get_modified_values(damage, Modifier.Type.DMG_TAKEN)
	var final_dmg := enemy.modifier_handler.get_modified_values(modified_damage, Modifier.Type.DMG_DEALT)
	intent.current_text = intent.base_text % final_dmg


func _on_turn_started() -> void:
	current_turn += 1
