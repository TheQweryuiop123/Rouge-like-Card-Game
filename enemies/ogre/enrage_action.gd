extends EnemyAction

const MUSCLE_STATUS = preload("res://status_effects/muscle.tres")

@export var stacks := 10

var hp_threshold := 35
var usages := 0


func is_performable() -> bool:
	var hp_under_threshold := enemy.stats.health <= hp_threshold
	
	if (usages == 0 and hp_under_threshold):
		usages += 1
		return true
	
	return false

func perform_action() -> void:
	if not enemy or not target: 
		return
	
	var status_effect := StatusEffect.new()
	var muscle := MUSCLE_STATUS.duplicate()
	muscle.stacks = stacks
	status_effect.status = muscle
	status_effect.execute([enemy])
	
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
